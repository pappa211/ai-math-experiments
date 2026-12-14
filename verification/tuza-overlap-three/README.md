# Reproducing the two local multiplicity theorems

[Paper](../../papers/tuza-overlap-three/main.pdf) · [Proof map](../../papers/tuza-overlap-three/PROOF_MAP.md) · [Lean sources](../../problems/TUZA-29A/README.md) · [Examples](examples/README.md) · [Notices](NOTICES.md)

Use a fresh, writable extraction on a Unix-like system with directory symlinks. Commands here start at the root containing `papers`, `problems`, `verification` and `SHA256SUMS`. Extract without adding unrelated files. Keep logs and output directories outside that root.

## One command

Install Python 3.10 or later, Git, curl and a native C toolchain with a linker. No third-party Python packages are required. For the paper, install [Pandoc](https://github.com/jgm/pandoc/releases/tag/3.13) **3.13** and [Tectonic](https://github.com/tectonic-typesetting/tectonic/releases/tag/tectonic%400.17.0) **0.17.0** on PATH. Install the full official [Lean 4.33.1](https://github.com/leanprover/lean4/releases/tag/v4.33.1) distribution, including the matching checker source. With [elan](https://github.com/leanprover/elan) on PATH, the toolchain installation command is

```sh
elan toolchain install leanprover/lean4:v4.33.1
```

Run the following in the extracted archive.

```sh
python3 -B verification/tuza-overlap-three/reproduce.py --provision
```

The [driver](reproduce.py) checks the source manifest, provisions dependencies, runs the examples, generates and compiles the paper in a temporary directory, uses a **new project output tree** for Lean, and checks the manifest again. Look for exit status zero **and** `PASS complete reproduction`. The driver propagates child failures directly. Do not infer success from a partial log or the exit code of a logging pipeline.

* To check just the archive contents with Python, use `--manifest-only`. Every payload file except `SHA256SUMS` is listed. The project's generated `.lake` directory is outside the manifest. Compare the ZIP digest separately with a trusted copy if available.
* To repeat with packages already provisioned, omit `--provision`. Add `--only-cached` when the Tectonic resource cache is populated. The flag concerns TeX resources only. Add `--paper-output ../rebuilt-paper` to retain both generated files in a new or empty directory.
* In a larger repository with its own root files, use the component commands below. The archive-wide manifest check is specific to the stand-alone distribution.

## Provisioning in detail

[provision.py](provision.py) checks the exact lock and compiler. It creates shallow Git checkouts at the nine locked revisions inside `problems/TUZA-29A/lean/.lake/packages` and checks their HEADs and tracked files. It invokes the pinned Mathlib cache command for these eight direct imports and their dependencies. It uses the official Mathlib master cache. The command from the Lean project directory is

```sh
lake exe cache get --repo=leanprover-community/mathlib4 --cache-from=master \
  Mathlib.Algebra.BigOperators.Ring.Finset \
  Mathlib.Algebra.Order.BigOperators.Group.Finset \
  Mathlib.Combinatorics.Hall.Finite \
  Mathlib.Combinatorics.SimpleGraph.Clique \
  Mathlib.Data.Finset.Powerset Mathlib.Order.Lattice.Nat \
  Mathlib.Tactic.FinCases Mathlib.Tactic.NormNum
```

The script already runs this command. No upload or project-specific cache is needed. Start with a clean environment without repository URL rewrites, custom Git directories or replacement compilers. The [lock](../../problems/TUZA-29A/lean/lake-manifest.json) pins Mathlib to `0df444a360eaa60ab8c11dca51a86af692955474`. Its SHA-256 is `14f74d212534629c4fb863dd30215409dc98447d6a91b453fb4e33f077addb78`. Keep every transitive revision. Do not run `lake update`. If a public download is unavailable, retry with the same pins or supply a trusted, platform-compatible writable copy of the exact package checkouts with Git metadata and native library outputs. No prebuilt project objects are needed.

Cold dependency setup was tested on Apple silicon from empty package and Mathlib cache directories with the compiler already installed. It fetched nine revisions and 1,053 cache files. The test environment used Python 3.12.12, Lean 4.33.1 at `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`, Lake 5.0.0-src+819816b, Pandoc 3.13 and Tectonic 0.17.0 with cached TeX resources. Compiler installation, cold TeX downloads and other platforms were not independently tested. Cache availability may change.

## Component commands

```sh
# Run the first command once if the dependencies are absent.
python3 -B verification/tuza-overlap-three/provision.py
python3 -B verification/tuza-overlap-three/examples/check.py
python3 -B papers/tuza-overlap-three/build.py --check
python3 -B verification/tuza-overlap-three/verify.py
```

The [paper instructions](../../papers/tuza-overlap-three/README.md) explain the TeX comparison and optional retention of rebuilt files. The [example guide](examples/README.md) gives the extremal certificates and the limits of the two reductions. These computations are separate from the formal proof.

For the ordinary build only, after provisioning, run

```sh
cd problems/TUZA-29A/lean
export LEAN_NUM_THREADS=1
lake build
lake build CheckA CheckB
```

The [Lake configuration](../../problems/TUZA-29A/lean/lakefile.toml) registers the libraries including `Overlap`, sets `autoImplicit = false`, and defaults to `CheckA`, `CheckB` and `CheckHeavy`. The separate explicit command checks the principal targets. In disposable copies, a hard type error in each principal check in turn caused the default build to fail at the intended line. The distributed files contain the clean checks.

## What the verifier checks

[verify.py](verify.py) discards inherited Lean search and toolchain overrides. It copies only sources and project configuration into a fresh directory and links the supplied package directory there. It verifies the compiler commit, all package revisions, the absence of shadowing project objects in package libraries, the statement file and the official checker digest. It runs with one Lean thread, `-j1` and `-M2200`. The project library output must be absent initially. The verifier requires evidence of all three default targets being built, the local objects, and a successful explicit build. It compiles the root checks directly as well.

Each of `CheckA` and `CheckB` checks the frozen declaration, its definitional expansion and the concrete graph-edge version. [CheckHeavy](../../problems/TUZA-29A/lean/CheckHeavy.lean) checks the added definitions and six named results. Reports must be present, unique and use exactly `propext`, `Classical.choice` and `Quot.sound` for these twelve named results. The additional [Audit](../../problems/TUZA-29A/lean/Audit.lean) lists 916 named axiom checks, each allowing a subset of those three.

For each target the verifier runs the official checker separately in the public Lake environment. To repeat by hand after building, use this from the Lean directory.

```sh
set -e
export LEAN_NUM_THREADS=1
prefix=$(lean --print-prefix)
for target in CheckA CheckB CheckHeavy
do
  lake env "$prefix/bin/lean" -j1 -M2200 -DautoImplicit=false \
    --run "$prefix/src/lean/LeanChecker.lean" -v --fresh "$target"
done
```

The checksum of `LeanChecker.lean` is `eb5dee411837629f09c5c18d63cc833d30335a46048bc586642742e90aa65d5f`. Each invocation must report the named target with `--fresh`. This replays from an empty environment. An imports-only run or a missing replay message fails the check.

## Interpreting the dependency tables

[Replay](../../problems/TUZA-29A/lean/Replay.lean) separately collects **all** local constants and replays them over only the external imports. It rejects local axioms, duplicates, partial and unsafe proof declarations, and checks the transitive axiom union. [Trace](../../problems/TUZA-29A/lean/Trace.lean) reads types and values from compiled declarations, checks that the two root theorem types are the exact universe-polymorphic targets, and follows their dependencies. These IO utilities use Lean environment APIs outside the mathematical modules.

The verifier traverses the local dependency graph again in Python and reconstructs [modules.tsv](modules.tsv) and [declarations.tsv](declarations.tsv) byte for byte. Source paths in the module table are relative to `problems/TUZA-29A`. The `imports` column records source imports. A declaration edge records actual use in a type or value. The `root_reach` column gives `A`, `B`, `AB` or `-`.

| Original inventory | Count |
|---|---:|
| Mathematical modules | 106 |
| Local constants, including generated declarations | 1,991 |
| Reached by A, in 92 modules | 1,263 |
| Reached by B, in 48 modules | 688 |
| A only / B only / both / neither | 851 / 276 / 412 / 452 |
| All constants visited from the full local inventory, including external constants | 9,502 |

Neither proof reaches the other. `Tuza.AharoniInput`, `Tuza.HNSInput` and `Tuza.Overlap.AllocationConstruction` are defined propositions outside both closures. The conditional route via `theoremA_of_allocation` is unused. The 452 entries outside both closures remain available and are included in the all-local audit.

The extended replay adds `Heavy` (14 constants), `CheckA` and `CheckB` (two each), and `CheckHeavy` (reports only). It checks 2,009 local constants over a closure of 9,520. The original 1,991 entries must remain identical. `light_witness` uses neither principal result. `zero_drop` uses B alone, `heavy_bound` uses A alone, and `heavy_necessary` and `at_most_two_heavy` use both.

The compiler, Lean kernel, platform, external package sources and cached objects are trusted inputs to this procedure. Fresh replay uses the same kernel implementation. These checks do not certify all sentences of the paper, priority or the computations in the examples.
