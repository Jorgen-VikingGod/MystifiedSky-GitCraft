"""Make a benchmark repository.

    python3 scripts/benchmark-repo.py <folder> <commits>
    python3 scripts/benchmark-repo.py <folder> --profile <name> [options]

With only a number of commits it makes the repository it always has: commits on main and short
feature branches merged back now and then, written with git fast-import, with one uncommitted
change. 120 and 50000 commits are the usual sizes.

A profile makes one of the shapes below, and any option changes that part of it. The same profile,
options and seed always give the same history (the same commit ids with the same Git version).

    small           120 commits, 60 files
    medium          5,000 commits, 2,000 files, 8 branches, 20 tags
    large           50,000 commits, 20,000 files 4 folders deep, 20 branches, 200 tags
    huge            200,000 commits, 100,000 files 5 folders deep, 40 branches, 1,000 tags
    history-stress  500,000 commits on few files, 60 branches merged often, 1% clock skew
    wide-tree       2,000 commits over 250,000 files 6 folders deep
    many-refs       5,000 commits with 10,000 branches and 10,000 tags
    binary          2,000 commits with 50 binary files of 1 MiB
    dirty           5,000 files with 2,000 modified and 2,000 untracked

Options (each overrides the profile):

    --commits N        commits in all
    --files N          files in the first commit; later commits change some of them
    --depth N          folders above each file
    --changes N        files each commit changes (at most)
    --branches N       feature branches worked on at once
    --merge-every N    merge a feature branch into main every N commits (0: never)
    --tags N           tags, spread over main's history; every other one annotated
    --refs N           extra branches left at old commits (as in a repository with many remotes)
    --authors N        different authors
    --skew F           fraction of commits dated before their parent (Git's plain order then
                       lists a parent before its child, and GitCraft switches to --date-order);
                       skewed dates stay after September 2001, so a long run of them can't
                       reach invalid timestamps
    --binary-files N   binary files, changed now and then
    --binary-size B    size of each binary file in bytes
    --file-size B      size of each text file in bytes
    --dirty N          tracked files left modified
    --untracked N      new files left untracked
    --seed N           seed for the random choices
    --max-size GIB     the most the files written may add up to (default 20); the generator
                       also stops before starting when they would take more than half the free
                       space on the folder's drive

The folder must be new or empty, inside the current folder or the system's temporary folder.
"""
import argparse
import os
import random
import shutil
import subprocess
import sys
import tempfile

MAX_COMMITS = 1_000_000
MAX_FILES = 2_000_000
MAX_REFS = 1_000_000
MAX_BYTES = 256 * 1024 * 1024
# The earliest date a skewed commit gets (September 2001): skew accumulates along a chain of
# skewed commits, and must not reach the negative timestamps git fsck rejects.
SKEW_FLOOR = 1_000_000_000

PROFILES = {
    "small": dict(commits=120, files=60, depth=1, branches=2, tags=2),
    "medium": dict(commits=5_000, files=2_000, depth=2, branches=8, tags=20, authors=40),
    "large": dict(commits=50_000, files=20_000, depth=4, branches=20, tags=200, authors=200),
    "huge": dict(commits=200_000, files=100_000, depth=5, branches=40, tags=1_000, authors=1_000),
    "history-stress": dict(commits=500_000, files=200, depth=1, branches=60, merge_every=10, tags=500, authors=2_000, skew=0.01),
    "wide-tree": dict(commits=2_000, files=250_000, depth=6, changes=20, branches=4, tags=10),
    "many-refs": dict(commits=5_000, files=1_000, depth=2, branches=10, tags=10_000, refs=10_000),
    "binary": dict(commits=2_000, files=500, depth=2, binary_files=50, binary_size=1024 * 1024),
    "dirty": dict(commits=500, files=5_000, depth=3, dirty=2_000, untracked=2_000),
}

DEFAULTS = dict(commits=120, files=60, depth=1, changes=3, branches=4, merge_every=50, tags=0, refs=0, authors=13,
                skew=0.0, binary_files=0, binary_size=64 * 1024, file_size=200, dirty=1, untracked=0, seed=1)


def target_folder(arg):
    """The folder to create the repository in, resolved and checked: inside the current folder or
    the temporary folder (no way out through `..` or links), and new or empty."""
    folder = os.path.realpath(arg)
    bases = [os.path.realpath(os.getcwd()), os.path.realpath(tempfile.gettempdir())]
    if not any(folder != base and folder.startswith(base + os.sep) for base in bases):
        sys.exit(f"The folder must be inside {bases[0]} or {bases[1]}.")
    if os.path.exists(folder) and (not os.path.isdir(folder) or os.listdir(folder)):
        sys.exit(f"{folder} must be a new or empty folder.")
    return folder


def commit_count(arg):
    try:
        n = int(arg)
    except ValueError:
        n = 0
    if not 1 <= n <= MAX_COMMITS:
        sys.exit(f"The number of commits must be between 1 and {MAX_COMMITS}.")
    return n


def history(n):
    """A fast-import stream of n commits: the repository made with only a number of commits."""
    lines = []
    t = 1600000000
    mark = 0
    heads = {"main": None}
    for i in range(n):
        branch = "main" if i == 0 or i % 7 else f"feature/{i % 40}"
        mark += 1
        parent = heads.get(branch) or heads["main"]
        lines.append(f"commit refs/heads/{branch}")
        lines.append(f"mark :{mark}")
        lines.append(f"author Dev{i%13} <dev{i%13}@example.invalid> {t+i*60} +0000")
        lines.append(f"committer Dev{i%13} <dev{i%13}@example.invalid> {t+i*60} +0000")
        msg = f"Change {i}: update module {i%97}"
        lines.append(f"data {len(msg.encode())}")
        lines.append(msg)
        if parent:
            lines.append(f"from {parent}")
        if branch == "main" and i % 50 == 0:
            for b, h in list(heads.items()):
                if b != "main" and h:
                    lines.append(f"merge {h}")
                    del heads[b]
                    break
        content = f"line {i}\n"
        lines.append(f"M 100644 inline src/mod{i%97}.txt")
        lines.append(f"data {len(content)}")
        lines.append(content)
        heads[branch] = f":{mark}"
    lines.append("done")
    return ("\n".join(lines) + "\n").encode()


def file_path(i, depth):
    """The i-th text file, `depth` folders deep, about 16 entries a folder."""
    parts = []
    rest = i
    for level in range(depth):
        parts.append(f"d{level}_{rest % 16:x}")
        rest //= 16
    return "/".join(parts + [f"file{i}.txt"])


def text(rng, size, label):
    """Text of about `size` bytes that starts with `label`."""
    line = f"{label} {rng.getrandbits(64):016x}\n"
    filler = "lorem ipsum dolor sit amet consectetur\n"
    body = line + filler * max(0, (size - len(line)) // len(filler))
    return body.encode()


def data(out, payload):
    out.write(f"data {len(payload)}\n".encode())
    out.write(payload)
    out.write(b"\n")


def profiled_history(out, o):
    """Writes a fast-import stream for the options `o` to `out`."""
    rng = random.Random(o.seed)
    t = 1600000000
    mark = 0
    main = None
    # Feature branches being worked on: name -> mark of their last commit.
    open_branches = {}
    branch_names = [f"feature/{b}" for b in range(o.branches)]
    main_marks = []
    # Commit time of each mark, so a skewed commit is dated before its actual parent.
    times = {}
    for i in range(o.commits):
        mark += 1
        # Main gets most commits; the rest go to a feature branch, started from main when new.
        branch = "main"
        if i and o.branches and rng.random() < 0.3:
            branch = rng.choice(branch_names)
        parent = open_branches.get(branch) if branch != "main" else main
        if branch != "main" and parent is None:
            parent = main
        when = t + i * 60
        if o.skew and parent and rng.random() < o.skew:
            # Older than the parent, by up to 30 days but never past the floor; a parent already
            # at the floor leaves this commit at its usual, later time.
            back = min(rng.randint(3600, 30 * 86400), times[parent] - SKEW_FLOOR)
            if back >= 1:
                when = times[parent] - back
        times[f":{mark}"] = when
        author = rng.randrange(o.authors)
        out.write(f"commit refs/heads/{branch}\nmark :{mark}\n".encode())
        out.write(f"author Dev {author} <dev{author}@example.invalid> {when} +0000\n".encode())
        out.write(f"committer Dev {author} <dev{author}@example.invalid> {when} +0000\n".encode())
        message = f"Change {i}: update area {rng.randrange(97)}\n\nCommit {i} of the benchmark history.\n"
        data(out, message.encode())
        if parent:
            out.write(f"from {parent}\n".encode())
        if branch == "main" and o.merge_every and i and i % o.merge_every == 0:
            ready = [b for b in branch_names if open_branches.get(b)]
            if ready:
                merged = rng.choice(ready)
                out.write(f"merge {open_branches.pop(merged)}\n".encode())
        if i == 0:
            for f in range(o.files):
                out.write(f"M 100644 inline {file_path(f, o.depth)}\n".encode())
                data(out, text(rng, o.file_size, f"file {f}"))
        else:
            for _ in range(rng.randint(1, max(1, o.changes))):
                f = rng.randrange(o.files)
                out.write(f"M 100644 inline {file_path(f, o.depth)}\n".encode())
                data(out, text(rng, o.file_size, f"file {f} at {i}"))
        if o.binary_files and (i == 0 or rng.random() < 0.05):
            for b in (range(o.binary_files) if i == 0 else [rng.randrange(o.binary_files)]):
                out.write(f"M 100644 inline assets/blob{b}.bin\n".encode())
                data(out, rng.randbytes(o.binary_size))
        out.write(b"\n")
        if branch == "main":
            main = f":{mark}"
            main_marks.append(mark)
        else:
            open_branches[branch] = f":{mark}"
    # Tags over main's history, every other one annotated; extra branches left at old commits.
    for k in range(o.tags):
        at = main_marks[k * len(main_marks) // o.tags]
        if k % 2:
            out.write(f"tag v{k}\nfrom :{at}\ntagger Release <release@example.invalid> {t + k} +0000\n".encode())
            data(out, f"Release {k}\n".encode())
        else:
            out.write(f"reset refs/tags/v{k}\nfrom :{at}\n\n".encode())
    for k in range(o.refs):
        at = main_marks[rng.randrange(len(main_marks))]
        out.write(f"reset refs/heads/old/{k}\nfrom :{at}\n\n".encode())
    out.write(b"done\n")


def leave_changes(folder, o):
    """Leaves `o.dirty` tracked files modified and `o.untracked` new files."""
    rng = random.Random(o.seed + 1)
    for f in rng.sample(range(o.files), min(o.dirty, o.files)):
        with open(os.path.join(folder, *file_path(f, o.depth).split("/")), "a", encoding="utf-8", newline="\n") as handle:
            handle.write("work in progress\n")
    for u in range(o.untracked):
        path = os.path.join(folder, "new", *file_path(u, o.depth).split("/"))
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "w", encoding="utf-8", newline="\n") as handle:
            handle.write(f"untracked {u}\n")


def estimated_bytes(o):
    """An upper bound on the disk space a profile takes, whatever the random choices: every file
    version Git could store (before compression, which random binary contents don't get), the
    checked-out files, and room for what else Git and the file system add. Every commit after the
    first may change `changes` text files and one binary file, and each text file holds up to its
    label (under 64 bytes) besides `file_size`."""
    later = max(0, o.commits - 1)
    text_file = o.file_size + 64
    versions = o.files + o.changes * later + ((o.binary_files + later) if o.binary_files else 0)
    text = (o.files + o.changes * later) * text_file
    binary = (o.binary_files + later) * o.binary_size if o.binary_files else 0
    checkout = o.files * text_file + o.binary_files * o.binary_size + o.dirty * 32 + o.untracked * 64
    # Git's own objects: a commit, and the trees along each changed path, per commit, and an
    # index entry per checked-out file; the file system's allocation: up to a 4 KiB block per
    # checked-out file. Then a quarter more for anything else.
    git = o.commits * 1024 + versions * (o.depth + 1) * 256 + (o.files + o.binary_files) * 256 + o.refs * 128 + o.tags * 512
    blocks = (o.files + o.binary_files + o.untracked) * 4096
    return int((text + binary + checkout + git + blocks) * 1.25)


def free_bytes(folder):
    """Free space on the drive `folder` is (or will be) on."""
    while not os.path.exists(folder):
        folder = os.path.dirname(folder)
    return shutil.disk_usage(folder).free


def bounded(low, high):
    def parse(arg):
        try:
            n = int(arg)
        except ValueError:
            raise argparse.ArgumentTypeError(f"{arg} is not a whole number")
        if not low <= n <= high:
            raise argparse.ArgumentTypeError(f"must be between {low} and {high}")
        return n
    return parse


def fraction(arg):
    try:
        f = float(arg)
    except ValueError:
        raise argparse.ArgumentTypeError(f"{arg} is not a number")
    if not 0 <= f <= 1:
        raise argparse.ArgumentTypeError("must be between 0 and 1")
    return f


def options(argv):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("folder")
    parser.add_argument("count", nargs="?")
    parser.add_argument("--profile", choices=sorted(PROFILES))
    parser.add_argument("--commits", type=bounded(1, MAX_COMMITS))
    parser.add_argument("--files", type=bounded(1, MAX_FILES))
    parser.add_argument("--depth", type=bounded(0, 12))
    parser.add_argument("--changes", type=bounded(1, 1000))
    parser.add_argument("--branches", type=bounded(0, 10_000))
    parser.add_argument("--merge-every", type=bounded(0, MAX_COMMITS))
    parser.add_argument("--tags", type=bounded(0, MAX_REFS))
    parser.add_argument("--refs", type=bounded(0, MAX_REFS))
    parser.add_argument("--authors", type=bounded(1, 1_000_000))
    parser.add_argument("--skew", type=fraction)
    parser.add_argument("--binary-files", type=bounded(0, 100_000))
    parser.add_argument("--binary-size", type=bounded(1, MAX_BYTES))
    parser.add_argument("--file-size", type=bounded(1, MAX_BYTES))
    parser.add_argument("--dirty", type=bounded(0, MAX_FILES))
    parser.add_argument("--untracked", type=bounded(0, MAX_FILES))
    parser.add_argument("--seed", type=int)
    parser.add_argument("--max-size", type=bounded(1, 4096), default=20)
    args = parser.parse_args(argv)
    knobs = [name for name in DEFAULTS if getattr(args, name) is not None]
    if args.count is not None and (args.profile or knobs):
        parser.error("give either a number of commits or --profile and options")
    if args.count is None and not (args.profile or knobs):
        parser.error("give a number of commits or a --profile")
    if args.count is not None:
        return args, None
    o = dict(DEFAULTS, **PROFILES.get(args.profile, {}))
    o.update({name: getattr(args, name) for name in knobs})
    o = argparse.Namespace(**o)
    size = estimated_bytes(o)
    if size > args.max_size * 1024**3:
        parser.error(f"these options could write about {size / 1024**3:.1f} GiB, more than --max-size {args.max_size}")
    return args, o


def main():
    args, o = options(sys.argv[1:])
    # Check the number before creating anything.
    count = commit_count(args.count) if o is None else None
    folder = target_folder(args.folder)
    if o is not None and estimated_bytes(o) > free_bytes(folder) / 2:
        sys.exit(f"these options could write about {estimated_bytes(o) / 1024**3:.1f} GiB, more than half the free space on the drive")
    os.makedirs(folder, exist_ok=True)
    # Git runs in the folder rather than being given its name, so no name reads as an option.
    git = lambda *a, **kw: subprocess.run(["git", *a], cwd=folder, check=True, **kw)
    git("init", "-q", "-b", "main")
    if o is None:
        git("fast-import", "--quiet", "--done", input=history(count))
        git("checkout", "-q", "-f", "main")
        with open(os.path.join(folder, "src", "mod1.txt"), "a") as f:
            f.write("work in progress\n")
        return
    importer = subprocess.Popen(["git", "fast-import", "--quiet", "--done"], cwd=folder, stdin=subprocess.PIPE)
    try:
        profiled_history(importer.stdin, o)
    finally:
        importer.stdin.close()
    if importer.wait():
        sys.exit("git fast-import failed")
    git("checkout", "-q", "-f", "main")
    leave_changes(folder, o)


if __name__ == "__main__":
    main()
