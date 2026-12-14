"""Bounded checks of specific archived evidence. No generators or random searches."""
from pathlib import Path
import hashlib
import os
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[2] / "problems/TUZA-29"
CERT = ROOT / "proof/JumpControl/10725.cert"


def run(cmd, marker, *, data=None, reference=None, expect_failure=False):
    env = dict(os.environ, PYTHONDONTWRITEBYTECODE="1", PYTHONHASHSEED="0")
    env.pop("PYTHONOPTIMIZE", None)
    env.pop("PYTHONPATH", None)
    result = subprocess.run(cmd, cwd=ROOT, env=env, timeout=360, input=data,
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    output = result.stdout.decode("utf-8")
    print(output, end="", flush=True)
    if (cmd[-1] == "proof/ClosedExtension/fourpaths.py" and output != "0\n") or result.returncode != (1 if expect_failure else 0) or marker not in output:
        raise SystemExit(f"Unexpected result from {cmd[-1]}")
    if reference and (ROOT / reference).read_bytes() != result.stdout:
        raise SystemExit(f"Output differs from {reference}")


def cnf_witness():
    # A satisfying assignment for this encoding makes no claim of completeness.
    rows = (ROOT / "scratch/crit.out").read_text().splitlines()
    if rows[0] != "s SATISFIABLE" or any(not line.startswith("v ") for line in rows[1:]):
        raise SystemExit("Expected SAT witness")
    witness = [int(x) for line in rows[1:] for x in line.split()[1:]]
    if witness.pop() != 0 or sorted(map(abs, witness)) != list(range(1, 74)):
        raise SystemExit("Incomplete SAT assignment")
    model = set(witness)
    with (ROOT / "scratch/crit.cnf").open() as f:
        if next(f).strip() != "p cnf 73 257222":
            raise SystemExit("Unexpected CNF")
        count = 0
        for row in f:
            terms = list(map(int, row.split()))
            if terms.pop() != 0 or not all(1 <= abs(t) <= 73 for t in terms) or not model.intersection(terms):
                raise SystemExit("Invalid clause or unsatisfied clause")
            count += 1
        if count != 257222:
            raise SystemExit("Incomplete CNF")
    print("PASS assignment satisfies exactly the supplied 257222 clauses", flush=True)


def main():
    if not __debug__:
        raise SystemExit("Do not disable assertions")
    data = CERT.read_bytes()
    if hashlib.sha256(data).hexdigest() != "ca7ac408667c8a649bde3a0fe1036c82f7cb06a7c4df1fbeb908ae4edab6bd9f":
        raise SystemExit("Certificate digest mismatch")
    py = [sys.executable, "-B"]
    run(py + ["review/AllThree/local_checks.py"], "All local assertions passed.",
        reference="checks/overlap3-local.log")
    run(py + ["proof/ClosedExtension/fourpaths.py"], "0\n")
    run(py + ["proof/Free/verify.py"], "doubled witnesses cover all split-endpoint cases")
    run(py + ["review/Paley/check_author.py"], "Passed icosahedral graph")
    run(py + ["review/Paley/check_preproof.py"], "2958 pair shapes")
    run(py + ["review/Unique/verify_mixed.py"], "step 16 packing 1",
        reference="review/Unique/verify_mixed.log")
    run(py + ["proof/Topology/check_plane.py"], "all gaps 3",
        reference="proof/Topology/check_plane.log")
    cnf_witness()
    with tempfile.TemporaryDirectory() as tmp:
        for name, source, marker, log in [
            ("orbit-check", "proof/JumpControl/rotate.cpp", "PASS branches 65386430",
             "proof/JumpControl/verify.log"),
            ("second-check", "review/JumpControl/independent.cpp", "PASS\n",
             "review/JumpControl/audit.log")
        ]:
            app = Path(tmp) / name
            run(["c++", "-O3", "-std=c++17", source, "-o", app], "")
            run([app], marker, data=data, reference=log)
            if name == "orbit-check":
                print("Negative control with a truncated certificate", flush=True)
                run([app], "Invalid data or incomplete certificate",
                    data=data[:100], expect_failure=True)
    run(py + ["proof/JumpControl/sharp.py"], "PASS  A 55-triple subfamily has rank 12 and cost 17.")
    run(py + ["proof/JumpControl/check_subfamily.py"], "J has rank 12 and cost 18.")
    run(py + ["B/critical/check_ten.py"], "19 excluded 820747 calls")
    print("PASS selected TUZA-29 finite checks")


if __name__ == "__main__":
    main()
