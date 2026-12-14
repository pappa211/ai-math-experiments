"""Portable verification in a fresh project, with pre-provisioned dependencies."""
from collections import Counter
from pathlib import Path
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time

HERE = Path(__file__).resolve().parent
SRC = HERE.parents[1] / "problems/TUZA-29A/lean"
KERNEL = "819816b2e0a3bf405af45ae5c7af2491d8f5bee6"
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
TOOLS = ["Audit.lean", "Replay.lean", "Trace.lean"]
CHECKS = ["CheckA", "CheckB", "CheckHeavy"]
EXTRA = ["Heavy", *CHECKS]


def require(ok, message):
    if not ok:
        raise SystemExit("FAIL " + str(message))


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def run(*args, quiet=False):
    print("$", *args, flush=True)
    start = time.monotonic()
    proc = subprocess.run(args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                          encoding="utf-8", errors="strict")
    out = proc.stdout
    if not quiet or proc.returncode:
        print(out, end="", flush=True)
    print("exit", proc.returncode, "seconds", round(time.monotonic() - start, 2),
          "sha256", hashlib.sha256(out.encode()).hexdigest(), flush=True)
    require(proc.returncode == 0, args)
    require(not re.search(r"(?im)(warning:|error:|sorryAx|admitAx)", out), "diagnostics")
    return out


def check_reports(out, names, exact=False):
    reports = {}
    for line in out.splitlines():
        m = re.search(r"'(\S+)' (?:depends on axioms: \[(.*?)\]|does not depend on any axioms)", line)
        if m:
            name = m[1]
            require(name not in reports, name)
            used = set(m[2].split(", ")) if m[2] else set()
            require(used == ALLOWED if exact else used <= ALLOWED, line)
            reports[name] = used
    require(set(reports) == set(names) and len(names) == len(reports) > 0,
            ("missing or unexpected reports", set(names) ^ set(reports)))
    print("PASS axiom reports", len(reports))


def check_fresh(output, module):
    require(output.splitlines() == ["replaying " + module + " with --fresh"],
            "fresh replay " + module)


def check_replay(output, modules, local_count, total_count):
    lines = output.splitlines()
    reads = re.findall(r"^Read (\S+): (\d+) constants$", output, re.M)
    require([m for m, n in reads] == modules and sum(int(n) for m, n in reads) == local_count,
            "replay inventory")
    require(lines.count(f"Kernel accepted {local_count} local constants") == 1,
            "kernel count")
    require(lines.count(f"Checked closure of {local_count} local constants over "
                        f"{total_count} constants") == 1, "replay traversal")
    results = re.findall(r"^Transitive axiom union: \[(.*)\]$", output, re.M)
    require(len(results) == 1 and set(results[0].split(", ")) == ALLOWED, "replay axioms")
    require(lines[-1:] == ["PASS combined replay and dependency audit"], "replay completion")


def trace_rows(output):
    nodes = {}
    for row in output.splitlines():
        if row.startswith("NODE\t"):
            _, mod, name, used, *deps = row.split("\t")
            require(name not in nodes and used in ("-", "A", "B", "AB"), name)
            nodes[name] = (mod, used, sorted(set(deps)))
    require(f"PASS root traces for {len(nodes)} local declarations" in output, "trace completion")
    return nodes


def reachable(nodes, root):
    todo, seen = [root], set()
    while todo:
        name = todo.pop()
        if name not in seen:
            seen.add(name)
            todo.extend(nodes[name][2])
    return seen


def tables(nodes, modules):
    require(len(nodes) == 1991 and {m for m, _, _ in nodes.values()} == set(modules), "node set")
    for name, (_, _, deps) in nodes.items():
        require(set(deps) <= nodes.keys(), name)
    for letter, size in zip("AB", [1263, 688]):
        seen = reachable(nodes, "Tuza.Overlap.theorem" + letter)
        require(seen == {k for k, (_, u, _) in nodes.items() if letter in u} and
                len(seen) == size, "transitive reachability " + letter)
        require("Tuza.Overlap.theorem" + ("A" if letter == "B" else "B") not in seen, "other root")
        print(letter, len(seen), "reachable in", len({nodes[n][0] for n in seen}), "modules")
    for n in ("Tuza.AharoniInput", "Tuza.HNSInput", "Tuza.Overlap.AllocationConstruction"):
        require(nodes[n][1] == "-", n)
    rows = [("module", "constant", "root_reach", "direct_local_dependencies (space separated)")]
    for name, (m, used, deps) in sorted(nodes.items(), key=lambda it: (it[1][0], it[0])):
        rows.append((m, name, used, " ".join(deps)))
    compare("declarations.tsv", rows)
    rows = [("module", "source", "A_only", "B_only", "both", "outside_both", "imports",
             "direct_local_dependencies")]
    for mod in sorted(modules):
        p = source(mod)
        imports = re.findall(r"^import (\S+)", p.read_text(), re.M)
        counts = Counter(u for m, u, d in nodes.values() if m == mod)
        actual = {nodes[n][0] for m, u, deps in nodes.values() if m == mod for n in deps} - {mod}
        rows.append((mod, "lean/" + p.as_posix(), *(counts[k] for k in ["A", "B", "AB", "-"]),
                     " ".join(imports), " ".join(sorted(actual))))
    compare("modules.tsv", rows)
    print("Partition", sorted(Counter(u for _, u, _ in nodes.values()).items()))


def compare(name, rows):
    body = "".join("\t".join(map(str, row)) + "\n" for row in rows)
    require(body.encode() == (HERE / name).read_bytes(), "changed table " + name)
    print("PASS", name, sha(HERE / name))


def source(m):
    return Path(*m.split(".")).with_suffix(".lean")


def verify(work):
    os.chdir(work)
    audit = (SRC / "Audit.lean").read_text()
    modules = re.findall(r"^import (\S+)$", audit, re.M)
    require(len(set(modules)) == len(modules) == 106, "module list")
    paths = [source(m) for m in modules + EXTRA]
    require(set(paths) == {p.relative_to(SRC) for d in ("Overlap", "Tuza", "Research")
                           for p in (SRC/d).rglob("*.lean")} | {source(m) for m in EXTRA}, "sources")
    for p in paths + list(map(Path, TOOLS + ["lean-toolchain", "lake-manifest.json", "lakefile.toml"])):
        require((SRC/p).is_file() and not (SRC/p).is_symlink(), p)
        p.parent.mkdir(exist_ok=True, parents=True)
        shutil.copyfile(SRC/p, p)
        require(sha(p) == sha(SRC/p), p)
        if p in paths:
            require(not re.search(r"\b(sorry|admit|axiom|native_decide|unsafe|partial|run_tac|elab|sorryAx|implemented_by)\b",
                                  p.read_text()), p)
        print("SOURCE", sha(p), p)
    require(sha(Path("lake-manifest.json")) ==
            "14f74d212534629c4fb863dd30215409dc98447d6a91b453fb4e33f077addb78", "lockfile")
    require(sha(Path("Overlap/Statements.lean")) ==
            "b898b58f93933e40ffe27f26a00d1f5735c5caf337941d0e830aa80a01637e9c", "targets")
    require(Path("lean-toolchain").read_text().strip() == "leanprover/lean4:v4.33.1",
            "toolchain file")
    require((SRC / ".lake/packages").is_dir(), "first run provision.py or supply the pinned packages")
    packages = (SRC / ".lake/packages").resolve(strict=True)
    Path(".lake").mkdir()
    Path(".lake/packages").symlink_to(packages, target_is_directory=True)
    for pin in json.loads(Path("lake-manifest.json").read_text())["packages"]:
        pkg = packages / pin["name"]
        require((pkg / ".git").exists(), "no git metadata at " + str(pkg))
        require(run("git", "-C", pkg, "rev-parse", "HEAD").strip() == pin["rev"], pin["name"])
        require(not run("git", "-C", pkg, "status", "--porcelain", "-uno").strip(), pin["name"])
        lib = pkg / ".lake/build/lib/lean"
        require(not any((lib/p.with_suffix(".olean")).exists() for p in paths), "shadowing")
    version = run("lean", "--version")
    require("4.33.1" in version and KERNEL in version, "compiler")
    run("lake", "--version")
    prefix = Path(run("lean", "--print-prefix").strip())
    checker = prefix / "src/lean/LeanChecker.lean"
    print("Official LeanChecker", sha(checker))
    require(sha(checker) == "eb5dee411837629f09c5c18d63cc833d30335a46048bc586642742e90aa65d5f",
            "toolchain checker")
    lean = ["lake", "env", prefix/"bin/lean", "-j1", "-M2200", "-DautoImplicit=false"]
    require(not Path(".lake/build").exists(), "existing project build")
    print("Empty project outputs", flush=True)
    build = run("lake", "build")
    for m in CHECKS:
        require(f"Built {m} " in build, "default missed " + m)
    for p in paths:
        obj = Path(".lake/build/lib/lean") / p.with_suffix(".olean")
        require(obj.is_file(), obj)
        print("OBJECT", sha(obj), obj)
    run("lake", "build", "CheckA", "CheckB")
    for m in CHECKS:
        p = source(m)
        results = run(*lean, p)
        names = re.findall(r"^#print axioms (\S+)$", p.read_text(), re.M)
        if m != "CheckHeavy":
            x = m[-1]
            require(names == ["Tuza.Overlap.theorem"+x, "exact"+x, "concrete"+x], m)
            for key in ("Theorem"+x, "theorem"+x, "exact"+x, "concrete"+x):
                require(key+".{u}" in results, "statement " + key)
        else:
            names = ["Tuza.Overlap."+n for n in names]
            expected = ["Tuza.Overlap." + k for k in (
                "mem_heavy", "light_witness", "zero_drop", "heavy_bound", "heavy_necessary",
                "at_most_two_heavy")]
            require(names == expected, "corollary list")
            for key in ["Tuza.Overlap." + k for k in ("heavy", "lightGraph", "dropRank")] + names:
                require(key + ".{u}" in results, "corollary statement " + key)
        check_reports(results, names, exact=True)
        fresh = run(*lean, "--run", checker, "-v", "--fresh", m)
        check_fresh(fresh, m)
        print("PASS LeanChecker --fresh", m, flush=True)
    replay = run(*lean, "--run", "Replay.lean", *modules)
    check_replay(replay, modules, 1991, 9502)
    trace = run(*lean, "--run", "Trace.lean", *modules, quiet=True)
    for x in "AB":
        key = f"ROOT Tuza.Overlap.theorem{x} exact target Tuza.Overlap.Theorem{x}"
        require(key in trace, key)
        print(next(l for l in trace.splitlines() if l.startswith(key)))
    original = trace_rows(trace)
    tables(original, modules)
    requests = re.findall(r"^#print axioms (\S+)$", audit, re.M)
    require(len(requests) == 916, "named audit scope")
    check_reports(run(*lean, "Audit.lean", quiet=True), requests)
    # The added result and the two expanded check modules are outside the baseline.
    all_modules = modules + EXTRA
    extended = run(*lean, "--run", "Replay.lean", *all_modules)
    rows = trace_rows(run(*lean, "--run", "Trace.lean", *all_modules, quiet=True))
    check_replay(extended, all_modules, 2009, 9520)
    require(len(rows) == 2009, "extended trace")
    require(all(rows[n] == row for n, row in original.items()), "changed dependencies")
    for n, (mod, used, deps) in rows.items():
        if n not in original:
            require(used == "-" and mod in EXTRA, n)
            print("EXTRA", mod, n, " ".join(deps))
    for name, expect in [("light_witness", ""), ("zero_drop", "B"), ("heavy_bound", "A"),
                         ("heavy_necessary", "AB"), ("at_most_two_heavy", "AB")]:
        reached = reachable(rows, "Tuza.Overlap." + name)
        got = "".join(x for x in "AB" if "Tuza.Overlap.theorem"+x in reached)
        require(got == expect, name)
        print("COROLLARY", name, len(reached), "principal theorems", got or "none")
    require(sha(Path("lake-manifest.json")) == sha(SRC / "lake-manifest.json"), "pin drift")
    print("PASS fresh project, three official replays, baseline and extended audits", flush=True)


if __name__ == "__main__":
    os.umask(0o077)
    for key in ("LEAN_PATH", "LEAN_SRC_PATH", "LEAN_SYSROOT", "ELAN_TOOLCHAIN", "LAKE_PACKAGES_DIR",
                "LAKE_HOME", "LEAN_GITHASH", "LEAN_OPTS", "LEAN", "LAKE", "LEAN_CC"):
        os.environ.pop(key, None)
    os.environ.update(LEAN_NUM_THREADS="1", OMP_NUM_THREADS="1", GIT_OPTIONAL_LOCKS="0")
    old = Path.cwd()
    with tempfile.TemporaryDirectory(prefix="tuza-") as loc:
        try:
            verify(Path(loc).resolve())
        finally:
            os.chdir(old)
