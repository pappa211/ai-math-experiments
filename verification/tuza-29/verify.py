"""Fresh project build and exact replay of the historical TUZA-29 Lean unit."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
SRC = HERE.parents[1] / "problems/TUZA-29"
MODULES = """Tuza.Basic Tuza.Graph Research.Base Research.Pair Research.Descent
Research.Family Research.Threshold Research.Integrate Research.Cut Research.Select
Research.Price Research.Separation Research.Convex Research.Representative
Research.Layers Research""".split()
PIN = "819816b2e0a3bf405af45ae5c7af2491d8f5bee6"
LOCK = "14f74d212534629c4fb863dd30215409dc98447d6a91b453fb4e33f077addb78"
DRIVER = "1f84049c8080a38f75e1cdc837a082958172fd03023fdb00d6d15498e4977fe9"
AXIOMS = {"propext", "Classical.choice", "Quot.sound"}


def require(ok, label):
    if not ok:
        raise SystemExit(f"Check failed for {label}")


def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def run(*cmd, cwd, env):
    p = subprocess.run(cmd, cwd=cwd, env=env, capture_output=True,
                       encoding="utf-8", timeout=240)
    if p.returncode or p.stderr or re.search(r"(?im)warning:|error:|sorryAx|admitAx", p.stdout):
        raise SystemExit(f"Command failed or emitted diagnostics {cmd}\n{p.stdout}\n{p.stderr}")
    return p.stdout


def verify(dest, packages):
    env = {k: v for k, v in os.environ.items()
           if not k.startswith(("LEAN", "LAKE", "GIT_")) and k != "ELAN_TOOLCHAIN"}
    env.update(LEAN_NUM_THREADS="1", OMP_NUM_THREADS="1", GIT_OPTIONAL_LOCKS="0")
    require(digest(SRC / "lake-manifest.json") == LOCK, "dependency lock")
    require(digest(HERE / "ReplayExact.lean") == DRIVER, "exact replay adapter")
    for name in ("lake-manifest.json", "lakefile.toml", "lean-toolchain"):
        shutil.copyfile(SRC / name, dest / name)
    shutil.copyfile(HERE / "ReplayExact.lean", dest / "ReplayExact.lean")
    version = run("lean", "--version", cwd=dest, env=env)
    require("4.33.1" in version and PIN in version, "compiler")
    prefix = Path(run("lean", "--print-prefix", cwd=dest, env=env).strip())
    require(digest(prefix / "src/lean/LeanChecker.lean") ==
            "eb5dee411837629f09c5c18d63cc833d30335a46048bc586642742e90aa65d5f", "checker")
    lib = dest / "objects"
    lib.mkdir()
    libs = [lib]
    files = [Path(m.replace(".", "/") + ".lean") for m in MODULES]
    for package in json.loads((dest / "lake-manifest.json").read_text())["packages"]:
        pkg = packages / package["name"]
        require((pkg / ".git").exists(), package["name"])
        require(run("git", "rev-parse", "HEAD", cwd=pkg, env=env).strip() == package["rev"],
                package["name"])
        require(not run("git", "status", "--porcelain", "-uno", cwd=pkg, env=env),
                "dirty package")
        newlib = pkg / ".lake/build/lib/lean"
        require(not any((newlib / f.with_suffix(".olean")).exists() for f in files), "shadow module")
        libs.append(newlib)
        print("PIN", package["name"], package["rev"])
    env["LEAN_PATH"] = os.pathsep.join(map(str, libs))
    lean = [prefix / "bin/lean", "-j1", "-M2200"]
    historical = (SRC / "checks/replay-9467023.log").read_text(encoding="utf-8")
    for f in files:
        (dest / f).parent.mkdir(exist_ok=True)
        shutil.copyfile(SRC / f, dest / f)
        obj = lib / f.with_suffix(".olean")
        obj.parent.mkdir(exist_ok=True)
        require(not obj.exists(), "pre-existing output")
        require(f"{digest(dest / f)}  {f.as_posix()}" in historical.splitlines(), f)
        out = run(*lean, "-DautoImplicit=false", "-o", obj, f, cwd=dest, env=env)
        require(obj.is_file(), f)
        print("BUILT", f, digest(dest / f), flush=True)
        if f == Path("Research.lean"):
            print(out, end="")
            targets = re.findall(r"^#print axioms (\S+)", (dest / f).read_text(), re.M)
            reports = re.findall(r"^'([^']+)' depends on axioms: \[([^\]]+)\]$", out, re.M)
            require(len(targets) == len(reports) == len(set(targets)) == 32, "report count")
            for requested, (full, axioms) in zip(targets, reports):
                require(full.rsplit(".", 1)[-1] == requested and set(axioms.split(", ")) == AXIOMS,
                        requested)
            require("Tuza.Label.weighted_representation" in dict(reports), "weighted theorem")
            print("PASS 32 named transitive axiom reports")
    for name in MODULES:
        result = run(*lean, "ReplayExact.lean", cwd=dest, env=dict(env, TUZA06_REPLAY_MODULE=name))
        require(result.splitlines() == [
            f"replaying exactly {name} through installed replayFromImports",
            f"PASS exact replay {name}"], name)
        print(result.splitlines()[-1], flush=True)
    print("PASS TUZA-29 build and exact replay of 16 modules")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--packages", type=Path, default=SRC / ".lake/packages",
                        help="Directory of the nine locked, built dependencies")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="tuza29-") as tmp:
        verify(Path(tmp).resolve(), args.packages.resolve(strict=True))
