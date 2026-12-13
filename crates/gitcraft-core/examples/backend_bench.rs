//! Headless benchmark of GitCraft's Git back end (see TESTING.md, "Back-end benchmarks").
//!
//! ```text
//! cargo run --release --locked -p gitcraft-core --example backend_bench -- <repository> [options]
//!   --workloads open,status,...   which workflows to time (default: all; see WORKLOADS)
//!   --runs N                      measured iterations per workflow (default 20)
//!   --warmup N                    untimed iterations first (default 3)
//!   --commits N                   commits in the first history page (default 2000, as the window)
//!   --label NAME                  the build's name in the JSON (default "build")
//!   --json FILE                   append one JSON line per workflow to FILE instead of printing it
//! ```
//!
//! Each workflow makes the same `gitcraft-core` calls the window makes for it, so the numbers
//! include process starts, waiting for the read limit, Git's own work and the parsing after it.
//! The Git processes a workflow starts are counted from outside GitCraft's code, so builds
//! without this file's helpers can be compared with the same harness:
//!
//! - every workflow runs once more with `GIT_TRACE2_EVENT` pointing at an empty folder, and the
//!   trace files Git writes there are the Git processes it started (with their commands);
//! - on Windows the benchmark puts itself in a job object, whose accounting gives every process
//!   started (Git, and anything Git starts such as hooks or `sh`), the CPU time of all of them
//!   and the highest memory any one of them committed;
//! - on Linux `/proc/self/stat` gives the CPU time of this process and the Git processes it
//!   waited for, and `/proc/self/status` its peak resident memory.
//!
//! After each iteration the benchmark waits until the processes it started have exited before it
//! reads the counters, so work a workflow leaves running in the background still counts to it.
//!
//! Before any workflow runs, the benchmark opens the repository once to choose its commits and
//! files. That open is the first one in a new process (nothing is remembered yet), and its time
//! is printed and recorded as `first_open_ms`: run the benchmark several times to compare cold
//! opens. Every later `open` is a refresh of a repository already read.

// Built in an older checkout with `--cfg backend_bench_old_core` (see TESTING.md).
#![allow(unexpected_cfgs)]

use gitcraft_core::{actions::Engine, files, git, graph, session};
use std::path::{Path, PathBuf};
use std::time::{Duration, Instant};

const WORKLOADS: &[&str] = &[
    "open", "status", "page", "select", "details", "stats", "diff-commit", "diff-unstaged", "blame", "file-history", "layout", "parse",
];

struct Options {
    repo: String,
    workloads: Vec<String>,
    runs: usize,
    warmup: usize,
    commits: usize,
    label: String,
    json: Option<PathBuf>,
}

fn options() -> Options {
    let mut args = std::env::args().skip(1);
    let mut o = Options { repo: String::new(), workloads: WORKLOADS.iter().map(|w| w.to_string()).collect(), runs: 20, warmup: 3, commits: 2000, label: "build".into(), json: None };
    let usage = || -> ! {
        eprintln!("usage: backend_bench <repository> [--workloads {}] [--runs N] [--warmup N] [--commits N] [--label NAME] [--json FILE]", WORKLOADS.join(","));
        std::process::exit(2)
    };
    while let Some(arg) = args.next() {
        let mut value = || args.next().unwrap_or_else(|| usage());
        match arg.as_str() {
            "--workloads" => o.workloads = value().split(',').map(str::trim).filter(|w| !w.is_empty()).map(str::to_owned).collect(),
            "--runs" => o.runs = value().parse().unwrap_or_else(|_| usage()),
            "--warmup" => o.warmup = value().parse().unwrap_or_else(|_| usage()),
            "--commits" => o.commits = value().parse().unwrap_or_else(|_| usage()),
            "--label" => o.label = value(),
            "--json" => o.json = Some(value().into()),
            _ if arg.starts_with("--") => usage(),
            _ if o.repo.is_empty() => o.repo = arg,
            _ => usage(),
        }
    }
    if o.repo.is_empty() || o.runs == 0 { usage() }
    if let Some(unknown) = o.workloads.iter().find(|w| !WORKLOADS.contains(&w.as_str())) {
        eprintln!("unknown workload {unknown}");
        usage()
    }
    o
}

/// What the window has loaded once the repository is open: the inputs each workflow reads from.
struct Fixture {
    root: String,
    first: session::RepoView,
    /// Commits with a parent and at least one changed file, with that file.
    commit_files: Vec<(git::Commit, String)>,
    unstaged: Option<git::FileChange>,
    /// The file changed most often among the sampled commits that still exists (for file history).
    busy_file: Option<String>,
    /// The most changed existing file that blame can show (not too large or binary).
    blame_file: Option<String>,
    /// How long the fixture's own first open took: a cold open, before anything else is read.
    first_open_ms: f64,
}

fn fixture(engine: &Engine, repo: &str, commits: usize) -> Fixture {
    let opened = Instant::now();
    let first = session::read(None, || session::open_repo(engine, repo, Some(commits), None)).unwrap_or_else(|error| {
        eprintln!("could not open {repo}: {error}");
        std::process::exit(1)
    });
    let first_open_ms = opened.elapsed().as_secs_f64() * 1000.0;
    let root = first.path.clone();
    let mut commit_files = Vec::new();
    let mut counts = std::collections::HashMap::<String, usize>::new();
    // Up to 60 ordinary commits, spread over the first page.
    let candidates: Vec<&git::Commit> = first.data.commits.iter().filter(|c| c.parents.len() == 1 && !first.data.stashes.iter().any(|s| s.sha == c.sha)).collect();
    let step = (candidates.len() / 60).max(1);
    for commit in candidates.iter().step_by(step).take(60) {
        let files = session::commit_files(&root, &commit.sha);
        for file in &files {
            *counts.entry(file.change.path.clone()).or_default() += 1;
        }
        if let Some(file) = files.iter().find(|f| f.change.status == 'M').or(files.first()) {
            commit_files.push(((*commit).clone(), file.change.path.clone()));
        }
    }
    // The most changed files that still exist; blame also needs one it can show.
    let mut busiest: Vec<(String, usize)> = counts.into_iter().collect();
    busiest.sort_by(|a, b| b.1.cmp(&a.1).then(a.0.cmp(&b.0)));
    let existing: Vec<String> = busiest.into_iter().map(|(path, _)| path).filter(|path| Path::new(&root).join(path).is_file()).collect();
    let busy_file = existing.first().cloned();
    let blame_file = existing.into_iter().find(|path| files::blame(Path::new(&root), path, None, false).is_ok());
    let unstaged = first.data.status.unstaged.iter().find(|f| f.status == 'M').cloned();
    Fixture { root, first, commit_files, unstaged, busy_file, blame_file, first_open_ms }
}

/// One timed workflow: `prepare` gives the iteration's input (untimed), `run` is timed.
type Step<'a> = Box<dyn FnMut(usize) + 'a>;

fn workload<'a>(name: &str, engine: &'a Engine, fx: &'a Fixture, commits: usize) -> Option<Step<'a>> {
    let root = fx.root.as_str();
    let dir = Path::new(root);
    let pick = |i: usize| &fx.commit_files[i % fx.commit_files.len()];
    Some(match name {
        // A full refresh: what the window reads when it opens a tab or a branch moves.
        "open" => Box::new(move |_| {
            let view = session::read(Some(format!("bench-open-{}", unique())), || session::open_repo(engine, root, Some(commits), None));
            std::hint::black_box(view.expect("open_repo"));
        }),
        // A status-only refresh: what the window reads after an edit in the working folder.
        "status" => Box::new(move |_| { std::hint::black_box(git::try_status(dir).expect("status")); }),
        // The second page of history.
        "page" => {
            let cursor = fx.first.history_cursor.clone()?;
            Box::new(move |_| {
                let page = session::read(None, || session::history_page(root, cursor.clone(), Some(commits)));
                std::hint::black_box(page.expect("history page"));
            })
        }
        // Clicking a commit: its files and signature state (App::want_commit_files).
        "select" if !fx.commit_files.is_empty() => Box::new(move |i| {
            let sha = &pick(i).0.sha;
            std::hint::black_box(session::commit_files(root, sha));
            std::hint::black_box(session::commit_signature(root, sha).ok());
        }),
        "details" if !fx.commit_files.is_empty() => Box::new(move |i| { std::hint::black_box(session::commit_details(root, &pick(i).0.sha).ok()); }),
        // The CHANGES column for a screen of rows (40 commits).
        "stats" => {
            let shas: Vec<String> = fx.first.data.commits.iter().map(|c| c.sha.clone()).collect();
            Box::new(move |i| {
                let start = (i * 40) % shas.len().max(1);
                let rows: Vec<String> = shas.iter().cycle().skip(start).take(40.min(shas.len())).cloned().collect();
                std::hint::black_box(files::stats(dir, &rows).ok());
            })
        }
        // Opening a file of a commit in the diff view (App::want_diff).
        "diff-commit" if !fx.commit_files.is_empty() => Box::new(move |i| {
            let (commit, file) = pick(i);
            let source = git::DiffSource::Commit(commit.sha.clone());
            let parent = commit.parents.first().map(String::as_str);
            let versions = files::versions_with_limit(dir, &source, file, parent, false, false);
            let lines = (!versions.too_large && !versions.binary).then(|| git::file_diff_opts(dir, &source, file, false, parent, false));
            std::hint::black_box((versions, lines));
        }),
        "diff-unstaged" => {
            let file = fx.unstaged.clone()?;
            Box::new(move |_| {
                let versions = files::versions_with_limit(dir, &git::DiffSource::Unstaged, &file.path, None, false, false);
                let lines = (!versions.too_large && !versions.binary).then(|| git::file_diff_opts(dir, &git::DiffSource::Unstaged, &file.path, false, None, false));
                std::hint::black_box((versions, lines));
            })
        }
        "blame" => {
            let file = fx.blame_file.clone()?;
            Box::new(move |_| { std::hint::black_box(files::blame(dir, &file, None, false).ok()); })
        }
        "file-history" => {
            let file = fx.busy_file.clone()?;
            Box::new(move |_| { std::hint::black_box(files::file_history_page(dir, &file, None, gitcraft_core::metrics::FILE_HISTORY_MAX).ok()); })
        }
        // Rust only: laying out the graph of the loaded commits.
        "layout" => Box::new(move |_| {
            let mut cursor = graph::LayoutCursor::new(None);
            std::hint::black_box(cursor.append(&fx.first.data.commits));
        }),
        // Rust only: parsing the first page's `git log` output.
        "parse" => {
            let format = "--format=%H%x00%P%x00%aN%x00%aE%x00%at%x00%s%x00%b%x00";
            let limit = format!("-n{}", commits + 1);
            let text = git::run(dir, &["log", "--branches", "--remotes", "--tags", "HEAD", "--date-order", &limit, format, "--"]).stdout;
            Box::new(move |_| { std::hint::black_box(git::parse_commits(&text)); })
        }
        _ => return None,
    })
}

fn unique() -> u64 {
    static NEXT: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);
    NEXT.fetch_add(1, std::sync::atomic::Ordering::Relaxed)
}

/// Process accounting from outside GitCraft's code.
#[derive(Clone, Copy, Default)]
struct Sample {
    /// Processes started so far (Windows job accounting), not counting this one.
    processes: Option<u64>,
    /// CPU time of this process and every process it started, in ms.
    cpu_ms: Option<f64>,
    /// CPU time of this process alone, in ms.
    own_cpu_ms: Option<f64>,
}

#[cfg(windows)]
mod accounting {
    use super::Sample;
    use windows_sys::Win32::Foundation::{FILETIME, HANDLE};
    use windows_sys::Win32::System::JobObjects::*;
    use windows_sys::Win32::System::Threading::{GetCurrentProcess, GetProcessTimes};

    pub struct Usage(HANDLE);

    impl Usage {
        pub fn start() -> Option<Usage> {
            // SAFETY: plain Win32 calls on handles this function owns or the pseudo-handle of this process.
            unsafe {
                let job = CreateJobObjectW(std::ptr::null(), std::ptr::null());
                if job.is_null() || AssignProcessToJobObject(job, GetCurrentProcess()) == 0 { return None; }
                Some(Usage(job))
            }
        }

        fn basic(&self) -> JOBOBJECT_BASIC_ACCOUNTING_INFORMATION {
            // SAFETY: the buffer is the size of the structure the class asks for.
            unsafe {
                let mut info: JOBOBJECT_BASIC_ACCOUNTING_INFORMATION = std::mem::zeroed();
                QueryInformationJobObject(self.0, JobObjectBasicAccountingInformation, &mut info as *mut _ as _, std::mem::size_of_val(&info) as u32, std::ptr::null_mut());
                info
            }
        }

        pub fn sample(&self) -> Sample {
            let info = self.basic();
            let ticks = |t: i64| t as f64 / 10_000.0;
            // SAFETY: FILETIME out-parameters for this process's pseudo-handle.
            let own = unsafe {
                let mut times: [FILETIME; 4] = std::mem::zeroed();
                let [created, exited, kernel, user] = &mut times;
                (GetProcessTimes(GetCurrentProcess(), created, exited, kernel, user) != 0).then(|| {
                    let value = |t: &FILETIME| ((t.dwHighDateTime as u64) << 32 | t.dwLowDateTime as u64) as f64 / 10_000.0;
                    value(kernel) + value(user)
                })
            };
            Sample { processes: Some(info.TotalProcesses.saturating_sub(1) as u64), cpu_ms: Some(ticks(info.TotalUserTime) + ticks(info.TotalKernelTime)), own_cpu_ms: own }
        }

        /// Processes of the job still running, this one included.
        pub fn active(&self) -> u32 { self.basic().ActiveProcesses }

        /// The most memory any one process of the job has committed, in MB.
        pub fn peak_mb(&self) -> Option<f64> {
            // SAFETY: the buffer is the size of the structure the class asks for.
            unsafe {
                let mut info: JOBOBJECT_EXTENDED_LIMIT_INFORMATION = std::mem::zeroed();
                (QueryInformationJobObject(self.0, JobObjectExtendedLimitInformation, &mut info as *mut _ as _, std::mem::size_of_val(&info) as u32, std::ptr::null_mut()) != 0)
                    .then(|| info.PeakProcessMemoryUsed as f64 / 1_048_576.0)
            }
        }
    }
}

#[cfg(not(windows))]
mod accounting {
    use super::Sample;

    pub struct Usage;

    impl Usage {
        pub fn start() -> Option<Usage> { Some(Usage) }

        /// utime, stime, cutime and cstime from /proc/self/stat, in ms (Linux's 100 ticks a second).
        pub fn sample(&self) -> Sample {
            let fields: Option<Vec<f64>> = std::fs::read_to_string("/proc/self/stat").ok().and_then(|stat| {
                let rest = stat.rsplit_once(')')?.1.to_owned();
                rest.split_whitespace().skip(11).take(4).map(|f| f.parse::<f64>().ok().map(|t| t * 10.0)).collect()
            });
            match fields.as_deref() {
                Some([utime, stime, cutime, cstime]) => Sample { processes: None, cpu_ms: Some(utime + stime + cutime + cstime), own_cpu_ms: Some(utime + stime) },
                _ => Sample::default(),
            }
        }

        /// This process and its direct children (from /proc/self/task/*/children; without it, or
        /// on macOS, only this process). Grandchildren whose parent already exited are not seen.
        pub fn active(&self) -> u32 {
            let children: usize = std::fs::read_dir("/proc/self/task").into_iter().flatten().flatten()
                .filter_map(|task| std::fs::read_to_string(task.path().join("children")).ok())
                .map(|text| text.split_whitespace().count()).sum();
            1 + children as u32
        }

        /// Peak resident memory of this process (VmHWM), in MB.
        pub fn peak_mb(&self) -> Option<f64> {
            let status = std::fs::read_to_string("/proc/self/status").ok()?;
            let kb: f64 = status.lines().find_map(|l| l.strip_prefix("VmHWM:"))?.split_whitespace().next()?.parse().ok()?;
            Some(kb / 1024.0)
        }
    }
}

/// Housekeeping threads `open` started that are still running. An older checkout, built with
/// `--cfg backend_bench_old_core`, can't tell, so there only child processes are waited for.
fn housekeeping_running() -> usize {
    #[cfg(not(backend_bench_old_core))]
    return session::housekeeping_running();
    #[cfg(backend_bench_old_core)]
    0
}

/// Wait until the housekeeping `open` starts has finished and only this process is left in the
/// job (on Linux: until it has no children), so background work is counted. After 5 s the run
/// stops with an error rather than record a sample, or start an iteration, that the background
/// work could still change.
fn settle(usage: &accounting::Usage) {
    let deadline = Instant::now() + Duration::from_secs(5);
    while housekeeping_running() > 0 || usage.active() > 1 {
        if Instant::now() >= deadline {
            eprintln!("background work was still running after 5 s ({} housekeeping threads, {} processes): stopping without recording this sample", housekeeping_running(), usage.active());
            std::process::exit(3);
        }
        std::thread::sleep(Duration::from_millis(2));
    }
}

/// The Git commands one iteration starts, from the trace files Git writes for each process.
fn traced_commands(step: &mut Step, i: usize, usage: &accounting::Usage) -> Vec<String> {
    let folder = tempfile::tempdir().expect("trace folder");
    // SAFETY (edition 2021: safe): nothing else starts processes while the variable is set.
    std::env::set_var("GIT_TRACE2_EVENT", folder.path());
    step(i);
    settle(usage);
    std::thread::sleep(Duration::from_millis(if cfg!(windows) { 0 } else { 300 }));
    std::env::remove_var("GIT_TRACE2_EVENT");
    let mut commands = Vec::new();
    for entry in std::fs::read_dir(folder.path()).into_iter().flatten().flatten() {
        let text = std::fs::read_to_string(entry.path()).unwrap_or_default();
        let argv = text.lines().filter_map(|l| serde_json::from_str::<serde_json::Value>(l).ok())
            .find(|e| e["event"] == "start")
            .and_then(|e| e["argv"].as_array().map(|a| a.iter().skip(1).filter_map(|v| v.as_str()).collect::<Vec<_>>().join(" ")));
        commands.push(argv.unwrap_or_else(|| "?".into()));
    }
    commands.sort();
    commands
}

fn stats(samples: &[f64]) -> serde_json::Value {
    let mut v = samples.to_vec();
    v.sort_by(f64::total_cmp);
    let n = v.len() as f64;
    let mean = v.iter().sum::<f64>() / n;
    let var = if v.len() > 1 { v.iter().map(|x| (x - mean).powi(2)).sum::<f64>() / (n - 1.0) } else { 0.0 };
    let at = |q: f64| v[((v.len() - 1) as f64 * q).round() as usize];
    let mid = v.len() / 2;
    let median = if v.len() % 2 == 1 { v[mid] } else { (v[mid - 1] + v[mid]) / 2.0 };
    let round = |x: f64| (x * 1000.0).round() / 1000.0;
    serde_json::json!({
        "n": v.len(), "min": round(v[0]), "max": round(v[v.len() - 1]), "mean": round(mean), "median": round(median),
        "stdev": round(var.sqrt()), "p95": round(at(0.95)), "p99": if v.len() >= 50 { Some(round(at(0.99))) } else { None },
    })
}

fn main() {
    let o = options();
    let usage = accounting::Usage::start().expect("process accounting");
    let engine = Engine::default();
    let started = Instant::now();
    let fx = fixture(&engine, &o.repo, o.commits);
    // The fixture's own open leaves housekeeping running: not part of the first workload.
    settle(&usage);
    eprintln!("prepared {} in {:.1} s (first open {:.1} ms): {} commits loaded, {} sampled commits", fx.root, started.elapsed().as_secs_f64(), fx.first_open_ms, fx.first.data.commits.len(), fx.commit_files.len());
    let git_version = git::run(Path::new(&fx.root), &["--version"]).stdout.trim().to_owned();
    for name in &o.workloads {
        let Some(mut step) = workload(name, &engine, &fx, o.commits) else {
            eprintln!("{name}: skipped (the repository has nothing for it)");
            continue;
        };
        for i in 0..o.warmup { step(i); settle(&usage); }
        let mut wall = Vec::with_capacity(o.runs);
        let (mut processes, mut cpu, mut own) = (Vec::new(), Vec::new(), Vec::new());
        for i in 0..o.runs {
            let before = usage.sample();
            let t = Instant::now();
            step(o.warmup + i);
            wall.push(t.elapsed().as_secs_f64() * 1000.0);
            settle(&usage);
            let after = usage.sample();
            if let (Some(a), Some(b)) = (after.processes, before.processes) { processes.push((a - b) as f64); }
            if let (Some(a), Some(b)) = (after.cpu_ms, before.cpu_ms) { cpu.push(a - b); }
            if let (Some(a), Some(b)) = (after.own_cpu_ms, before.own_cpu_ms) { own.push(a - b); }
        }
        let commands = traced_commands(&mut step, o.warmup + o.runs, &usage);
        let mean = |v: &[f64]| (!v.is_empty()).then(|| (v.iter().sum::<f64>() / v.len() as f64 * 100.0).round() / 100.0);
        let record = serde_json::json!({
            "label": o.label, "workload": name, "repository": fx.root, "git": git_version, "os": std::env::consts::OS,
            "commits_loaded": fx.first.data.commits.len(), "runs": o.runs, "warmup": o.warmup,
            "latency_ms": stats(&wall), "samples_ms": wall.iter().map(|x| (x * 1000.0).round() / 1000.0).collect::<Vec<_>>(),
            "processes_per_run": mean(&processes), "git_processes_traced": commands.len(), "git_commands": commands,
            "cpu_ms_per_run": mean(&cpu), "own_cpu_ms_per_run": mean(&own), "peak_process_mb": usage.peak_mb(), "first_open_ms": fx.first_open_ms,
        });
        match &o.json {
            Some(path) => {
                use std::io::Write;
                let mut file = std::fs::OpenOptions::new().create(true).append(true).open(path).expect("json file");
                writeln!(file, "{record}").expect("write json");
            }
            None => println!("{record}"),
        }
        let l = &record["latency_ms"];
        eprintln!("{name:>13}: median {:>9.3} ms  p95 {:>9.3} ms  git {:>2}  processes {:?}", l["median"].as_f64().unwrap_or_default(), l["p95"].as_f64().unwrap_or_default(), commands.len(), record["processes_per_run"]);
    }
    #[cfg(not(backend_bench_old_core))]
    if !gitcraft_core::read_jobs::flush_git_trace(Duration::from_secs(10)) {
        eprintln!("GITCRAFT_GIT_TRACE: some lines could not be written, or were still queued after 10 s");
        std::process::exit(4);
    }
}
