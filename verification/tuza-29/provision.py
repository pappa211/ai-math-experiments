"""Provision only the locked public dependencies. Run in a new writable copy."""
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
SRC = HERE.parents[1] / "problems/TUZA-29"
MANIFEST = "14f74d212534629c4fb863dd30215409dc98447d6a91b453fb4e33f077addb78"
ROOTS = [
    "Mathlib.Algebra.BigOperators.Field",
    "Mathlib.Algebra.BigOperators.Pi",
    "Mathlib.Algebra.Module.LinearMap.Defs",
    "Mathlib.Algebra.Module.Pi",
    "Mathlib.Analysis.Convex.Combination",
    "Mathlib.Combinatorics.SimpleGraph.Clique",
    "Mathlib.Data.Finset.Max",
    "Mathlib.Data.Finset.Powerset",
    "Mathlib.Data.Fintype.Pi",
    "Mathlib.Data.Real.Basic",
    "Mathlib.Order.Lattice.Nat",
    "Mathlib.Tactic.Choose",
    "Mathlib.Tactic.FieldSimp",
    "Mathlib.Tactic.FinCases",
    "Mathlib.Tactic.Linarith",
    "Mathlib.Tactic.NormNum",
    "Mathlib.Tactic.Positivity",
    "Mathlib.Tactic.Ring"
]


def run(*cmd, cwd=SRC, capture=False):
    print("$", *cmd, flush=True)
    result = subprocess.run(cmd, cwd=cwd, check=True, text=True,
                            stdout=subprocess.PIPE if capture else None)
    if capture:
        return result.stdout.strip()


def main():
    os.umask(0o077)
    for key in ("LEAN_PATH", "LEAN_SRC_PATH", "LEAN_SYSROOT", "ELAN_TOOLCHAIN",
                "LAKE_PACKAGES_DIR", "MATHLIB_CACHE_GET_URL", "MATHLIB_CACHE_FROM",
                "MATHLIB_CACHE_REPO_SCOPE"):
        os.environ.pop(key, None)
    os.environ.update(LEAN_NUM_THREADS="1", OMP_NUM_THREADS="1",
                      GIT_TERMINAL_PROMPT="0", GIT_OPTIONAL_LOCKS="0",
                      GIT_CEILING_DIRECTORIES=str(SRC.parent))
    lock = SRC / "lake-manifest.json"
    data = lock.read_bytes()
    if hashlib.sha256(data).hexdigest() != MANIFEST:
        raise SystemExit("Unexpected dependency manifest")
    if (SRC / "lean-toolchain").read_text().strip() != "leanprover/lean4:v4.33.1":
        raise SystemExit("Unexpected toolchain")
    if "819816b2e0a3bf405af45ae5c7af2491d8f5bee6" not in run("lean", "--version", capture=True):
        raise SystemExit("Wrong compiler. Install the pinned toolchain first.")
    packages = SRC / ".lake/packages"
    if packages.is_symlink() or packages.parent.is_symlink():
        raise SystemExit("Use a new copy with a real, local .lake directory")
    packages.mkdir(exist_ok=True, parents=True)
    for pin in json.loads(data)["packages"]:
        d = packages / pin["name"]
        if d.is_symlink():
            raise SystemExit(f"Refusing linked checkout {d}")
        if not d.exists():
            # Keep failed downloads out of the final checkout names.
            with tempfile.TemporaryDirectory(dir=packages) as t:
                repo = Path(t) / "source"
                run("git", "init", "--quiet", repo)
                run("git", "remote", "add", "origin", pin["url"], cwd=repo)
                run("git", "fetch", "--no-tags", "--depth=1", "origin", pin["rev"], cwd=repo)
                run("git", "checkout", "--quiet", "--detach", pin["rev"], cwd=repo)
                repo.rename(d)
        if not (d / ".git").is_dir() or run("git", "rev-parse", "HEAD", cwd=d, capture=True) != pin["rev"]:
            raise SystemExit(f"Wrong revision at {d}")
        if run("git", "remote", "get-url", "origin", cwd=d, capture=True) != pin["url"]:
            raise SystemExit(f"Unexpected source for {d}")
        if run("git", "status", "--porcelain", "-uno", cwd=d, capture=True):
            raise SystemExit(f"Tracked local changes in {d}")
        print("PIN", pin["name"], pin["rev"], flush=True)
    run("lake", "exe", "cache", "get", "--repo=leanprover-community/mathlib4",
        "--cache-from=master", *ROOTS)
    if lock.read_bytes() != data:
        raise SystemExit("Dependency manifest changed")
    for name in ROOTS:
        obj = packages / "mathlib/.lake/build/lib/lean" / Path(*name.split(".")).with_suffix(".olean")
        if not obj.is_file():
            raise SystemExit(f"Official cache missing {name}")
    print("PASS locked dependencies and direct imports")


if __name__ == "__main__":
    main()
