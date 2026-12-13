"""Compare GitCraft back-end builds with the backend_bench example (see TESTING.md, "Back-end benchmarks").

    python scripts/benchmark-backend.py --out DIR --repo PATH [--repo PATH ...] \
        --build NAME=PATH/TO/backend_bench[.exe] [--build NAME=PATH ...] \
        [--workloads open,status,...] [--rounds 4] [--runs 5] [--warmup 3] [--seed 1]

Every round runs each build once, in a shuffled order, so a build never always runs first or
last; each run times every workload `--runs` times after `--warmup` untimed iterations. The
samples of all rounds are pooled. The first build named is the baseline the others are compared
with. The folder gets:

- raw.jsonl: every record backend_bench wrote in this run, failed or not;
- summary.csv: one row per repository, workload and build;
- comparison.md: the median, p95, Git processes and CPU of each build, and the change from the
  baseline (negative is faster), and the runs that failed, if any.

The reports from an earlier run in the same folder are removed when a run starts, and written
when it ends, so an interrupted run leaves only its raw.jsonl.

Run nothing else on the machine meanwhile. Standard library only.
"""
import argparse, csv, json, os, random, statistics, subprocess, sys, tempfile


def pooled(records):
    samples = [s for r in records for s in r["samples_ms"]]
    samples.sort()
    at = lambda q: samples[round((len(samples) - 1) * q)]
    mean = lambda key: (lambda v: round(sum(v) / len(v), 2) if v else None)([r[key] for r in records if r.get(key) is not None])
    return {
        "n": len(samples), "median": round(statistics.median(samples), 3), "mean": round(statistics.fmean(samples), 3),
        "stdev": round(statistics.stdev(samples), 3) if len(samples) > 1 else 0.0,
        "min": round(samples[0], 3), "max": round(samples[-1], 3), "p95": round(at(0.95), 3),
        "p99": round(at(0.99), 3) if len(samples) >= 50 else None,
        "processes": mean("processes_per_run"), "git": mean("git_processes_traced"),
        "cpu_ms": mean("cpu_ms_per_run"), "own_cpu_ms": mean("own_cpu_ms_per_run"),
        "peak_mb": max((r["peak_process_mb"] for r in records if r.get("peak_process_mb") is not None), default=None),
        "commands": records[-1].get("git_commands", []),
    }


def change(base, value):
    if base in (None, 0) or value is None:
        return ""
    return f"{(value - base) / base * 100:+.1f}%"


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--repo", action="append", required=True)
    p.add_argument("--build", action="append", required=True, help="NAME=PATH")
    p.add_argument("--out", required=True)
    p.add_argument("--workloads")
    p.add_argument("--rounds", type=int, default=4)
    p.add_argument("--runs", type=int, default=5)
    p.add_argument("--warmup", type=int, default=3)
    p.add_argument("--commits", type=int)
    p.add_argument("--seed", type=int, default=1)
    a = p.parse_args()
    builds = [b.split("=", 1) for b in a.build]
    if any(len(b) != 2 or not os.path.isfile(b[1]) for b in builds):
        sys.exit("--build takes NAME=PATH to an existing backend_bench program")
    if len({name for name, _ in builds}) != len(builds):
        sys.exit("each --build needs a different NAME")
    # Absolute paths: Windows does not search a relative path with a folder in it.
    builds = [[name, os.path.abspath(program)] for name, program in builds]
    repos = [os.path.abspath(repo) for repo in a.repo]
    os.makedirs(a.out, exist_ok=True)
    rng = random.Random(a.seed)
    raw_path = os.path.join(a.out, "raw.jsonl")
    # Start a new raw.jsonl and remove the last run's reports: the reports only cover this run.
    # Never write through a link someone left in the folder.
    for report in ("raw.jsonl", "summary.csv", "comparison.md"):
        if os.path.islink(os.path.join(a.out, report)):
            sys.exit(f"{os.path.join(a.out, report)} is a link: choose an output folder of your own")
    open(raw_path, "w", encoding="utf-8").close()
    for report in ("summary.csv", "comparison.md"):
        try:
            os.remove(os.path.join(a.out, report))
        except FileNotFoundError:
            pass
    records = []
    failures = []
    for repo in repos:
        for round_ in range(a.rounds):
            order = builds[:]
            rng.shuffle(order)
            for name, program in order:
                with tempfile.TemporaryDirectory() as scratch:
                    out = os.path.join(scratch, "records.jsonl")
                    cmd = [program, repo, "--label", name, "--runs", str(a.runs), "--warmup", str(a.warmup), "--json", out]
                    if a.workloads:
                        cmd += ["--workloads", a.workloads]
                    if a.commits:
                        cmd += ["--commits", str(a.commits)]
                    print(f"[{os.path.basename(repo)} round {round_ + 1}/{a.rounds}] {name}", file=sys.stderr, flush=True)
                    done = subprocess.run(cmd, stderr=subprocess.PIPE, text=True, encoding="utf-8", errors="replace")
                    if done.returncode != 0:
                        print(done.stderr, file=sys.stderr)
                        failures.append(f"{os.path.basename(repo)} round {round_ + 1} {name}: exit code {done.returncode}")
                    lines = open(out, encoding="utf-8").read().splitlines() if os.path.exists(out) else []
                    with open(raw_path, "a", encoding="utf-8") as raw:
                        for line in lines:
                            record = json.loads(line)
                            record["round"] = round_
                            records.append(record)
                            raw.write(json.dumps(record) + "\n")
    groups = {}
    for r in records:
        groups.setdefault((r["repository"], r["workload"]), {}).setdefault(r["label"], []).append(r)
    names = [b[0] for b in builds]
    rows = []
    md = ["| Repository | Workload | Build | Median ms | p95 ms | Mean +/- sd ms | Change (median) | Speedup | Git processes | All processes | CPU ms | Peak MB |",
          "|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|"]
    for (repo, workload), by_build in groups.items():
        base = pooled(by_build[names[0]]) if names[0] in by_build else None
        for name in names:
            if name not in by_build:
                continue
            s = pooled(by_build[name])
            speedup = f"{base['median'] / s['median']:.2f}x" if base and s["median"] else ""
            rows.append({"repository": repo, "workload": workload, "build": name, **{k: v for k, v in s.items() if k != "commands"},
                         "median_change": change(base and base["median"], s["median"]), "p95_change": change(base and base["p95"], s["p95"])})
            md.append(f"| {os.path.basename(repo)} | {workload} | {name} | {s['median']:.2f} | {s['p95']:.2f} | {s['mean']:.2f} +/- {s['stdev']:.2f} | "
                      f"{change(base and base['median'], s['median']) if name != names[0] else ''} | {speedup if name != names[0] else ''} | "
                      f"{s['git'] if s['git'] is not None else 'n/a'} | {s['processes'] if s['processes'] is not None else 'n/a'} | "
                      f"{s['cpu_ms'] if s['cpu_ms'] is not None else 'n/a'} | {s['peak_mb'] if s['peak_mb'] is not None else 'n/a'} |")
    with open(os.path.join(a.out, "summary.csv"), "w", newline="", encoding="utf-8") as f:
        if rows:
            w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
            w.writeheader()
            w.writerows(rows)
    if failures:
        md += ["", f"**{len(failures)} benchmark run(s) failed**; the rows above leave out their missing samples:", ""]
        md += [f"- {failure}" for failure in failures]
    with open(os.path.join(a.out, "comparison.md"), "w", encoding="utf-8") as f:
        f.write("\n".join(md) + "\n")
    print("\n".join(md))
    if failures:
        print(f"{len(failures)} benchmark run(s) failed; the reports leave out their missing samples:", file=sys.stderr)
        for failure in failures:
            print(f"  {failure}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
