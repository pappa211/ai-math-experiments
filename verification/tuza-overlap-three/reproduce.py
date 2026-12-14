"""Check a stand-alone source archive and run all three suites sequentially."""
import argparse
import hashlib
import os
from pathlib import Path, PurePosixPath
import re
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
PAPER = ROOT / "papers/tuza-overlap-three"
LAKE = ROOT / "problems/TUZA-29A/lean/.lake"


def digest(file):
    return hashlib.sha256(file.read_bytes()).hexdigest()


def manifest():
    sha = ROOT / "SHA256SUMS"
    if sha.is_symlink() or not sha.is_file():
        raise ValueError("Use the stand-alone archive with SHA256SUMS at its root")
    listed, folded = set(), set()
    for line in sha.read_text(encoding="utf-8").splitlines():
        m = re.fullmatch(r"([0-9a-f]{64})  ([-_.a-zA-Z0-9/]+)", line)
        if not m:
            raise ValueError(f"Bad manifest line {line!r}")
        name = PurePosixPath(m[2])
        if (name.is_absolute() or ".." in name.parts or str(name) != m[2]
                or m[2].casefold() in folded or m[2] == "SHA256SUMS"):
            raise ValueError(f"Duplicate or unsafe filename {m[2]}")
        f = ROOT.joinpath(*name.parts)
        if f.resolve() != f or not f.is_file() or digest(f) != m[1]:
            raise ValueError(f"Missing, linked or changed file {name}")
        listed.add(m[2])
        folded.add(m[2].casefold())
    found = set()
    for base, dirs, files in os.walk(ROOT):
        b = Path(base)
        # Dependencies and any local builds are outside the source payload.
        if b == LAKE.parent and ".lake" in dirs:
            dirs.remove(".lake")
        if any((b / x).is_symlink() for x in dirs + files):
            raise ValueError(f"Unexpected symbolic link under {b}")
        found.update((b / f).relative_to(ROOT).as_posix() for f in files if b / f != sha)
    if not listed or found != listed:
        raise ValueError(f"Payload differs from the manifest {sorted(found ^ listed)}")
    print(f"PASS manifest {len(listed)} files, SHA256SUMS {digest(sha)}", flush=True)


def run(program, *args):
    print("Running", program.relative_to(ROOT), *args, flush=True)
    subprocess.run([sys.executable, "-B", program, *args], check=True, cwd=ROOT)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--manifest-only", action="store_true", help="verify the source files and stop")
    p.add_argument("--provision", action="store_true", help="fetch the pinned dependencies first")
    p.add_argument("--only-cached", action="store_true", help="use only cached Tectonic resources")
    p.add_argument("--paper-output", type=Path, help="save rebuilt TeX and PDF outside the archive tree")
    args = p.parse_args()
    if args.paper_output:
        args.paper_output = args.paper_output.resolve()
        if args.paper_output.is_relative_to(ROOT) or (args.paper_output.exists()
                                                     and any(args.paper_output.iterdir())):
            p.error("Choose an empty or new paper output directory outside this tree.")
    manifest()
    if args.manifest_only:
        return
    if args.provision:
        run(HERE / "provision.py")
    run(HERE / "examples/check.py")
    options = ["--check"]
    if args.only_cached:
        options.append("--only-cached")
    if args.paper_output:
        options += ["--out", str(args.paper_output)]
    run(PAPER / "build.py", *options)
    run(HERE / "verify.py")
    manifest()
    print("PASS complete reproduction", flush=True)


if __name__ == "__main__":
    main()
