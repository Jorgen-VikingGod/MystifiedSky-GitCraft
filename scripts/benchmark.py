"""Launch, memory and scrolling benchmark for GitCraft builds (Linux and Windows; see TESTING.md).

    python3 scripts/benchmark.py <name> <runs> <repo> -- <gitcraft command...>
    python3 scripts/benchmark.py scroll <name> <frames> <repo> -- <gitcraft command...>

Every launch gets an empty HOME and a clean desktop environment. The build writes
`ready <unix ms>` to $GITCRAFT_BENCH once the first populated graph is drawn (the probe in
crates/gitcraft/src/app/bench.rs); the launch time is from starting the process to that line,
and memory (RSS, PSS and private, in MB) is summed over the process tree 3 s later, so a web
view's helper processes count too. The first launch is a warm-up; medians are printed as JSON.
`scroll` measures the CPU time of the whole process tree per frame while the build scrolls the
graph itself between its `mark scroll-start` and `mark scroll-end` lines.
$GCBENCH_SETTINGS (JSON) seeds the native build's preferences, e.g. '{"showAllCommits": true}'.

On Windows each launch also gets empty LOCALAPPDATA and APPDATA folders (where GitCraft keeps its
preferences and window places) and runs in a job object, which gives the process tree: memory is
the working set (RSS) and private bytes (PSS is not available), and each launch also reports the
processes the build started (Git and its helpers included) and their CPU time until ready. The
build's scroll marks carry no CPU time there, so `scroll` reads the job's CPU time when it sees
each mark, which is less exact than on Linux.
"""
import json, os, shutil, signal, subprocess, sys, tempfile, time

WINDOWS = os.name == "nt"

if WINDOWS:
    import ctypes
    from ctypes import wintypes

    kernel32 = ctypes.WinDLL("kernel32", use_last_error=True)
    psapi = ctypes.WinDLL("psapi", use_last_error=True)
    ntdll = ctypes.WinDLL("ntdll")
    kernel32.CreateJobObjectW.restype = wintypes.HANDLE
    kernel32.CreateJobObjectW.argtypes = [ctypes.c_void_p, wintypes.LPCWSTR]
    kernel32.AssignProcessToJobObject.argtypes = [wintypes.HANDLE, wintypes.HANDLE]
    kernel32.TerminateJobObject.argtypes = [wintypes.HANDLE, wintypes.UINT]
    kernel32.QueryInformationJobObject.argtypes = [wintypes.HANDLE, ctypes.c_int, ctypes.c_void_p, wintypes.DWORD, ctypes.c_void_p]
    kernel32.OpenProcess.restype = wintypes.HANDLE
    kernel32.OpenProcess.argtypes = [wintypes.DWORD, wintypes.BOOL, wintypes.DWORD]
    kernel32.CloseHandle.argtypes = [wintypes.HANDLE]
    ntdll.NtResumeProcess.argtypes = [wintypes.HANDLE]

    CREATE_SUSPENDED = 0x00000004
    CREATE_NEW_PROCESS_GROUP = 0x00000200
    PROCESS_QUERY_LIMITED_INFORMATION = 0x1000
    PROCESS_VM_READ = 0x0010
    JOB_BASIC_ACCOUNTING = 1
    JOB_PROCESS_IDS = 3

    class Accounting(ctypes.Structure):
        _fields_ = [("TotalUserTime", ctypes.c_int64), ("TotalKernelTime", ctypes.c_int64),
                    ("ThisPeriodTotalUserTime", ctypes.c_int64), ("ThisPeriodTotalKernelTime", ctypes.c_int64),
                    ("TotalPageFaultCount", wintypes.DWORD), ("TotalProcesses", wintypes.DWORD),
                    ("ActiveProcesses", wintypes.DWORD), ("TotalTerminatedProcesses", wintypes.DWORD)]

    class MemoryCounters(ctypes.Structure):
        _fields_ = [("cb", wintypes.DWORD), ("PageFaultCount", wintypes.DWORD),
                    ("PeakWorkingSetSize", ctypes.c_size_t), ("WorkingSetSize", ctypes.c_size_t),
                    ("QuotaPeakPagedPoolUsage", ctypes.c_size_t), ("QuotaPagedPoolUsage", ctypes.c_size_t),
                    ("QuotaPeakNonPagedPoolUsage", ctypes.c_size_t), ("QuotaNonPagedPoolUsage", ctypes.c_size_t),
                    ("PagefileUsage", ctypes.c_size_t), ("PeakPagefileUsage", ctypes.c_size_t),
                    ("PrivateUsage", ctypes.c_size_t)]

    psapi.GetProcessMemoryInfo.argtypes = [wintypes.HANDLE, ctypes.POINTER(MemoryCounters), wintypes.DWORD]

    def accounting(job):
        info = Accounting()
        if not kernel32.QueryInformationJobObject(job, JOB_BASIC_ACCOUNTING, ctypes.byref(info), ctypes.sizeof(info), None):
            raise ctypes.WinError(ctypes.get_last_error())
        return info

    class ProcessIds(ctypes.Structure):
        # JOBOBJECT_BASIC_PROCESS_ID_LIST, with room for 4096 ids.
        _fields_ = [("NumberOfAssignedProcesses", wintypes.DWORD), ("NumberOfProcessIdsInList", wintypes.DWORD),
                    ("ProcessIdList", ctypes.c_size_t * 4096)]

    def job_pids(job):
        ids = ProcessIds()
        if not kernel32.QueryInformationJobObject(job, JOB_PROCESS_IDS, ctypes.byref(ids), ctypes.sizeof(ids), None):
            return []
        return list(ids.ProcessIdList[:ids.NumberOfProcessIdsInList])


def tree(pid):
    out, todo = [], [pid]
    while todo:
        p = todo.pop()
        out.append(p)
        try:
            for t in os.listdir(f"/proc/{p}/task"):
                with open(f"/proc/{p}/task/{t}/children") as f:
                    todo += [int(c) for c in f.read().split()]
        except OSError:
            pass
    return out

def memory(proc):
    if WINDOWS:
        total = {"rss": 0, "pss": None, "private": 0}
        for p in job_pids(proc.job):
            handle = kernel32.OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION | PROCESS_VM_READ, False, p)
            if not handle:
                continue
            counters = MemoryCounters()
            counters.cb = ctypes.sizeof(counters)
            if psapi.GetProcessMemoryInfo(handle, ctypes.byref(counters), counters.cb):
                total["rss"] += counters.WorkingSetSize
                total["private"] += counters.PrivateUsage
            kernel32.CloseHandle(handle)
        return {k: None if v is None else round(v / 1024 / 1024, 1) for k, v in total.items()}
    total = {"rss": 0, "pss": 0, "private": 0}
    for p in tree(proc.pid):
        try:
            with open(f"/proc/{p}/smaps_rollup") as f:
                for line in f:
                    k, *v = line.split()
                    kb = int(v[0]) if v and v[0].isdigit() else 0
                    if k == "Rss:": total["rss"] += kb
                    elif k == "Pss:": total["pss"] += kb
                    elif k in ("Private_Clean:", "Private_Dirty:"): total["private"] += kb
        except OSError:
            pass
    return {k: round(v / 1024, 1) for k, v in total.items()}

KEEP = ("DISPLAY", "WAYLAND_DISPLAY", "XDG_RUNTIME_DIR", "XDG_SESSION_TYPE", "XDG_CURRENT_DESKTOP", "DBUS_SESSION_BUS_ADDRESS", "LANG", "XAUTHORITY")
# What Windows programs (and Git for Windows) need to start; the user's folders are replaced.
KEEP_WINDOWS = ("SystemRoot", "SystemDrive", "windir", "ComSpec", "PATHEXT", "PATH", "TEMP", "TMP", "OS", "NUMBER_OF_PROCESSORS",
                "PROCESSOR_ARCHITECTURE", "PROCESSOR_IDENTIFIER", "PROCESSOR_LEVEL", "PROCESSOR_REVISION",
                "ProgramFiles", "ProgramFiles(x86)", "ProgramW6432", "CommonProgramFiles", "CommonProgramFiles(x86)",
                "CommonProgramW6432", "ProgramData", "ALLUSERSPROFILE", "PUBLIC", "USERNAME", "USERDOMAIN", "COMPUTERNAME")

def env_for(home, out):
    if WINDOWS:
        # Environment names are case-insensitive on Windows; os.environ keeps them in upper case.
        env = {k: os.environ[k.upper()] for k in KEEP_WINDOWS if k.upper() in os.environ}
        local, roaming = os.path.join(home, "Local"), os.path.join(home, "Roaming")
        os.makedirs(local, exist_ok=True)
        os.makedirs(roaming, exist_ok=True)
        env.update(HOME=home, USERPROFILE=home, LOCALAPPDATA=local, APPDATA=roaming, GITCRAFT_BENCH=out, GITCRAFT_NO_WINDOW_RESTORE="1")
        return env
    # A clean desktop session environment (no editor or snap variables), the same for every build.
    env = {k: os.environ[k] for k in KEEP if k in os.environ}
    env.update(HOME=home, PATH="/usr/local/bin:/usr/bin:/bin", GITCRAFT_BENCH=out, GITCRAFT_NO_WINDOW_RESTORE="1")
    return env

def settings_folders(home):
    if WINDOWS:
        return [os.path.join(home, "Local", "GitCraft")]
    # Compared builds may predate XDG support; seed the same preferences for both layouts.
    return [os.path.join(home, ".config", "gitcraft"), os.path.join(home, "GitCraft")]

def start(cmd, env):
    if not WINDOWS:
        return subprocess.Popen(cmd, env=env, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True)
    # Started suspended and put in a job before it runs, so every process it starts is counted
    # and stopped with it.
    job = kernel32.CreateJobObjectW(None, None)
    if not job:
        raise ctypes.WinError(ctypes.get_last_error())
    proc = subprocess.Popen(cmd, env=env, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
                            creationflags=CREATE_SUSPENDED | CREATE_NEW_PROCESS_GROUP)
    if not kernel32.AssignProcessToJobObject(job, int(proc._handle)):
        error = ctypes.WinError(ctypes.get_last_error())
        proc.kill()
        kernel32.CloseHandle(job)
        raise error
    ntdll.NtResumeProcess(int(proc._handle))
    proc.job = job
    return proc

def launch(cmd, repo, extra=None, timeout=60):
    home = tempfile.mkdtemp(prefix="gcbench-")
    out = os.path.join(home, "bench.txt")
    env = env_for(home, out)
    # Preferences for the native build's isolated profile, from $GCBENCH_SETTINGS (JSON).
    if os.environ.get("GCBENCH_SETTINGS"):
        settings = json.dumps({"settings": json.loads(os.environ["GCBENCH_SETTINGS"])})
        for config in settings_folders(home):
            os.makedirs(config, mode=0o700, exist_ok=True)
            with open(os.path.join(config, "settings.json"), "w") as f:
                f.write(settings)
    env.update(extra or {})
    start_ms = time.time() * 1000
    proc = start(cmd + [repo], env)
    return proc, out, start_ms, home

def lines(out):
    try:
        with open(out) as f:
            return f.read().splitlines()
    except OSError:
        return []

def job_cpu_ms(proc):
    """CPU time of every process the launch started (Windows), in ms."""
    info = accounting(proc.job)
    return (info.TotalUserTime + info.TotalKernelTime) / 10_000

def stop(proc, home):
    if WINDOWS:
        kernel32.TerminateJobObject(proc.job, 1)
        proc.wait()
        kernel32.CloseHandle(proc.job)
        # Files can stay locked for a moment after the processes end.
        for _ in range(50):
            shutil.rmtree(home, ignore_errors=True)
            if not os.path.exists(home):
                break
            time.sleep(0.1)
        return
    try:
        os.killpg(proc.pid, signal.SIGKILL)
    except OSError:
        pass
    proc.wait()
    shutil.rmtree(home, ignore_errors=True)

def startup(name, runs, repo, cmd):
    results = []
    for i in range(runs + 1):  # the first is a warm-up
        proc, out, start_ms, home = launch(cmd, repo)
        deadline = time.time() + 60
        ready = None
        extra = {}
        while time.time() < deadline and ready is None:
            for l in lines(out):
                if l.startswith("ready "):
                    ready = int(l.split()[1]) - start_ms
            time.sleep(0.005)
        if WINDOWS and ready is not None:
            info = accounting(proc.job)
            extra = {"processes": info.TotalProcesses, "cpu_ms": round((info.TotalUserTime + info.TotalKernelTime) / 10_000, 1)}
        mem = None
        if ready is not None:
            time.sleep(3)
            mem = memory(proc)
        stop(proc, home)
        if i > 0:
            results.append({"launch_ms": round(ready, 1) if ready is not None else None, **(mem or {}), **extra})
    ok = [r for r in results if r["launch_ms"] is not None]
    med = lambda k: sorted(r[k] for r in ok)[len(ok) // 2] if ok and all(r.get(k) is not None for r in ok) else None
    keys = ("launch_ms", "rss", "pss", "private") + (("processes", "cpu_ms") if WINDOWS else ())
    summary = {"name": name, "repo": os.path.basename(repo), "runs": results, "median": {k: med(k) for k in keys}}
    print(json.dumps(summary))

def cpu_ticks(pid):
    """User + system CPU time of the process tree, in clock ticks."""
    total = 0
    for p in tree(pid):
        try:
            with open(f"/proc/{p}/stat") as f:
                fields = f.read().rsplit(")", 1)[1].split()
                total += sum(int(fields[i]) for i in (11, 12, 13, 14))  # utime, stime, cutime, cstime
        except (OSError, IndexError, ValueError):
            pass
    return total

def scroll(name, frames, repo, cmd, runs=3):
    """CPU time of the whole process tree per scrolled frame, between the app's scroll marks."""
    hz = 1000 if WINDOWS else os.sysconf("SC_CLK_TCK")
    results, details = [], []
    for _ in range(runs):
        proc, out, start_ms, home = launch(cmd, repo, {"GITCRAFT_BENCH_SCROLL": str(frames)})
        deadline = time.time() + 300
        end = None
        # Windows: the job's CPU time (ms) when each mark was first seen.
        seen = {}
        while time.time() < deadline and end is None:
            text = lines(out)
            if WINDOWS:
                for step in ("scroll-start", "scroll-end"):
                    if step not in seen and any(l.split()[:2] == ["mark", step] for l in text):
                        seen[step] = round(job_cpu_ms(proc))
            if any(l.startswith("mark scroll-end") for l in text):
                end = True
            time.sleep(0.005 if WINDOWS else 0.05)
        text = lines(out)
        details.append([l for l in text if not l.startswith("mark") and not l.startswith("ready")])
        stop(proc, home)
        # The app writes its own CPU time into each mark, so the phase is bracketed exactly even if the
        # runner was late to see the marks; a run whose marks lack it is dropped (Windows: the job's
        # CPU time when the runner saw the mark).
        def mark_at(step):
            for l in text:
                f = l.split()
                if f[:2] == ["mark", step] and len(f) >= 4 and f[3].startswith("cpu="):
                    return int(f[2]), int(f[3][4:])
                if f[:2] == ["mark", step] and len(f) >= 3 and step in seen:
                    return int(f[2]), seen[step]
            return None
        begin, finish = mark_at("scroll-start"), mark_at("scroll-end")
        if begin and finish:
            results.append({"cpu_ms_per_frame": round((finish[1] - begin[1]) * 1000 / hz / frames, 3), "wall_s": round((finish[0] - begin[0]) / 1000, 2)})
    print(json.dumps({"name": name, "repo": os.path.basename(repo), "frames": frames, "runs": results, "app": details[-1] if details else []}))

if __name__ == "__main__":
    args = sys.argv[1:]
    if "--" not in args or len(args[:args.index("--")]) < 3:
        sys.exit(__doc__)
    cmd = args[args.index("--") + 1:]
    args = args[:args.index("--")]
    if args[0] == "scroll":
        scroll(args[1], int(args[2]), args[3], cmd)
    else:
        startup(args[0], int(args[1]), args[2], cmd)
