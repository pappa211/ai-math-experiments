# Reproducing TUZA-29 and the verified paper

[Campaign index](../../TUZA_29_ARCHIVE.md) · [Research record](../../problems/TUZA-29/) · [Paper PDF](../../papers/tuza-overlap-three/main.pdf) · [Standalone ZIP](distribution/tuza-overlap-three-v1.zip?raw=1) · [ZIP checksum](distribution/tuza-overlap-three-v1.zip.sha256)

The original project and the paper have different statements, outputs and evidence. Use separate directories and fresh project objects. Some module names and all nine dependency pins coincide. Keep their import paths separate.

## Check the public files first

From a clean checkout, before provisioning either project, run with Python 3.10 or later and assertions enabled.

```sh
python3 -B verification/tuza-29/check.py
python3 -B verification/tuza-overlap-three/examples/check.py
```

[check.py](check.py) checks exact directory membership, so generated artifacts in the delivered trees are unexpected. It verifies the [source dispositions](../../problems/TUZA-29-SOURCE_MANIFEST.json), mapped files, local checksum lists, ZIP safety, CRCs, all 139 entries of the internal manifest, the PDF and all 137 shared files byte for byte. It checks the edition [SHA256SUMS](SHA256SUMS) from the repository root. Require exit status zero. These local integrity checks must be anchored in a trusted commit or digest.

| Artifact | SHA-256 |
|---|---|
| [Standalone ZIP](distribution/tuza-overlap-three-v1.zip) | `97949e829f177bd142a941aa6fc1ae4c0e8fbd0b2364012581d3c709dae2fdc7` |
| [PDF](../../papers/tuza-overlap-three/main.pdf) | `b9588b838358c3d192482db0cca5f80bd6247b813f9cdf41b07dcd67c19850ff` |
| [Canonical Markdown](../../papers/tuza-overlap-three/main.md) | `550e8f396632b74f30c49895726431a2e2aa19955519d7b02da4f0dfcd18b23f` |
| [TeX](../../papers/tuza-overlap-three/main.tex) | `57dda87a513590dd2399a78d2d24333e097ad5b9fe8149038ae17a6eeeead628` |

## Paper reproduction

Read the [installation and verification guide](../tuza-overlap-three/README.md) first. In a fresh checkout with the stated tools installed, start at the repository root. Use an absent output directory outside the repository.

```sh
python3 -m zipfile -e verification/tuza-29/distribution/tuza-overlap-three-v1.zip ../paper-copy
cd ../paper-copy/tuza-overlap-three
python3 -B verification/tuza-overlap-three/reproduce.py --manifest-only
python3 -B verification/tuza-overlap-three/reproduce.py --provision
```

For matching, pre-provisioned packages omit `--provision`. Use `--only-cached` for a warm Tectonic cache. The driver must print `PASS complete reproduction`. In the monorepo, follow the **component commands** in the [paper guide](../tuza-overlap-three/README.md). The standalone manifest includes its own README and license. Only the nine [paper files](../../papers/tuza-overlap-three/), 117 [project files](../../problems/TUZA-29A/) and eleven [verification files](../tuza-overlap-three/) also appear at their original paths in the repository.

**Fresh publication run.** The [selected output](results/paper.txt) comes from a new extraction, using `reproduce.py --only-cached --paper-output ../rebuilt` with a trusted copy of the pinned dependency cache. The default Lake targets, explicit principal targets, three separate official `LeanChecker --fresh` replays, twelve statement and axiom reports, 916 further named axiom checks, examples and paper build passed. The baseline and extended audits covered 1,991 and 2,009 local constants respectively. The dependency tables matched. The generated TeX and 21-page PDF matched the shipped files byte for byte. No cold download was required.

**Provenance.** The two principal proofs came from TUZA-29A. The 111 common Lean files were compared byte for byte with the proof sources. TUZA-29B supplies the checked deletion result and the sealed distribution. The [proof map](../../papers/tuza-overlap-three/PROOF_MAP.md) specifies what is formal. The earlier ordinary argument used a different optimization order for A. The proof in this package uses the combined optimum. The [notices](../tuza-overlap-three/NOTICES.md) and [comparison](../../papers/tuza-overlap-three/COMPARISON.md) give credits and external context.

## Original campaign reproduction

Start again at the repository root. Use a full native Lean 4.33.1 installation with commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`, Git and the [unchanged lock](../../problems/TUZA-29/lake-manifest.json). Mathlib is pinned at `0df444a360eaa60ab8c11dca51a86af692955474`. Use a new, disposable writable copy for provisioning. The [provisioner](provision.py) adapts the paper’s dependency helper to the original root and its 18 direct Mathlib imports.

```sh
# Only when matching packages are absent
python3 -B verification/tuza-29/provision.py
python3 -B verification/tuza-29/verify.py
```

Alternatively, supply `verify.py --packages PATH` with a trusted directory of the nine pinned Git checkouts, including built libraries under each package’s `.lake/build/lib/lean`. This was the route tested for the archive. The cold provisioning path was not exercised for the original project. No project objects are imported from the cache. The [portable driver](verify.py) compiles the 16 files of the [Research target](../../problems/TUZA-29/Research.lean) into an empty temporary directory in dependency order, with `-j1 -M2200 -DautoImplicit=false`. It checks each source against the historical replay. It calls [ReplayExact](ReplayExact.lean) once per exact local module, through the installed checker’s `replayFromImports` API.

**Fresh original run.** [Types, hashes and results](results/original.txt) show all 16 exact replays and 32 named transitive reports using only `propext`, `Classical.choice` and `Quot.sound`. This includes [weighted representation](../../problems/TUZA-29/Research/Representative.lean#L72) with expected loads and [conditional implications](../../problems/TUZA-29/Research/Layers.lean). It also includes [marked descent](../../problems/TUZA-29/Research/Descent.lean) and [conditional family reductions](../../problems/TUZA-29/Research/Threshold.lean). The source unit at the pause matches the [historical 16-module run](../../problems/TUZA-29/checks/replay-9467023.log) at `946702329cc7e4ab80fb0e755b4e2327b840839c`. The earlier [six](../../problems/TUZA-29/checks/replay-55b99e5.log) and [eight](../../problems/TUZA-29/checks/replay-4f74838.log) module records are historical only.

Both projects trust the compiler, kernel, platform and cached dependency objects. These replays use the same Lean kernel implementation. No claim is made of an independent kernel or an empty-cache Mathlib rebuild. The original replay adapter and the paper’s official whole-target replays are different procedures.

### Bounded finite checks

Run the [finite driver](finite.py) from the repository root. It needs Python and a C++17 compiler named `c++` supporting unsigned 128-bit integers. The separate boundary test needs Node.js. Neither command launches the exploratory generators.

```sh
python3 -B verification/tuza-29/finite.py
node problems/TUZA-29/review/Boundary/checks.js
```

| Evidence | Fresh check and limits |
|---|---|
| [Four-clique blocks](../../problems/TUZA-29/review/AllThree/local_checks.py) | All 64 occupancies of each of two block types, local ranks, purchases and five-clique controls. The separate [four-path check](../../problems/TUZA-29/proof/ClosedExtension/fourpaths.py) reported zero bad cases. |
| [Paley witnesses](../../problems/TUZA-29/proof/Free/verify.py) | 30 base and eight doubled witnesses, [author data](../../problems/TUZA-29/review/Paley/check_author.py), [2,958 normalized pair shapes](../../problems/TUZA-29/review/Paley/check_preproof.py) and [eight mixed witnesses](../../problems/TUZA-29/review/Unique/verify_mixed.py). |
| [Plane example](../../problems/TUZA-29/proof/Topology/check_plane.py) | Finite cap, prices, matching and packing checks for the stated construction. Its gluing and general interpretation use the [ordinary argument](../../problems/TUZA-29/proof/Topology/plane.md). |
| [66-triple claim](../../problems/TUZA-29/proof/JumpControl/README.md) | [10725.cert](../../problems/TUZA-29/proof/JumpControl/10725.cert) supplies 3,183 packings and 288,362 covers. The [checker](../../problems/TUZA-29/proof/JumpControl/rotate.cpp) visited 65,386,430 branches and rejected a deliberately truncated input. The [second implementation](../../problems/TUZA-29/review/JumpControl/independent.cpp) passed independently. The [sharpness check](../../problems/TUZA-29/proof/JumpControl/sharp.py) verifies the 55-triple witness and deletion criticality. |
| [Earlier 73 triples](../../problems/TUZA-29/B/critical/check_ten.py) | The [57-triple witness](../../problems/TUZA-29/proof/JumpControl/check_subfamily.py) admits rank loss one at cost loss two. The saved assignment satisfies all 257,222 supplied CNF clauses. This last test checks that encoding only. |
| [Boundary cases](../../problems/TUZA-29/review/Boundary/checks.js) | 5,208 exterior pairs, 26,174 mark graphs, 7,584 four-owner cases and the three indicated long examples. |

See the [finite output](results/finite.txt) and [boundary output](results/boundary.txt). The “Invalid data” message immediately after the negative-control label is the required rejection. These computations trust native arithmetic and the supplied implementations. They confer no general theorem beyond the enumerated claims. Other historical searches were not restarted.

### Working code and inputs

A historical command normally starts in [problems/TUZA-29](../../problems/TUZA-29/). The [JumpControl instructions](../../problems/TUZA-29/proof/JumpControl/README.md) start in that subdirectory. For Python imports of `B.*` start at the campaign root with module syntax, for example `python3 -B -m B.doublehom.separate`. Read the source for required arguments before running exploratory programs. Some use NetworkX, NumPy or the CaDiCaL executable in the Lean installation. The [atlas input](../../problems/TUZA-29/proof/DensityCritic/ATLAS.md) and [pivot input](../../problems/TUZA-29/proof/PivotPriceTest/transfer.md) are generated by their documented commands. Use disposable copies with resource limits. Some scripts overwrite historical inputs or generate new files.

For programs that invoke a native helper, compile the indicated C++ source to its expected relative destination using `c++ -O3 -std=c++17 SOURCE -o DESTINATION`. Run the FactorView scripts from their own folder. The table documents legacy paths for inspection. Only the bounded checks above are part of this reproduction.

| Source under the campaign root | Destination |
|---|---|
| `B/forest/{both,bought,label,plus}.cpp` | Corresponding name in `scratch/` |
| `scratch/{one,star,cluster}.cpp` | Same path without `.cpp` |
| `B/directed/dir.cpp` | `scratch/directed` |
| `B/red/{red,nored}.cpp` | `scratch/red` or `scratch/nored` |
| `proof/PureTransfer/cut.cpp`, `proof/FactorView/cutscan.cpp`, `review/Selection/search.cpp` | Same path without `.cpp` |

## Inventory rules

The [public map](../../problems/TUZA-29-SOURCE_MANIFEST.json) has one row per tracked pause item. Opaque IDs protect administrative names. The original selection matched 312 of 811 tracked paths. Its other four entries were a presentation of the pause report and three delivery records. The remaining **499 tracked paths** include 447 retained or adapted items, among them 167 Markdown targets, 130 Python targets, 52 C++ sources, 72 records of calculations and additional data, tests and certificates. The manifest separates prior versions and untracked material. [Corrections](../../problems/TUZA-29/history/REVISIONS.md), [additional fragments](../../problems/TUZA-29/DIAGNOSTICS.md) and [interrupted work](../../problems/TUZA-29/INTERRUPTED.md) preserve research beyond the selected package.

The 63 exclusions comprise 36 compiled programs with sources available, 13 empty files, four ignore files, four review time markers, five administrative items and an earlier report outside the edition. Two original build and replay wrappers map to one portable driver. Public digests identify distributed bytes. The source map covers every campaign file through its primary, additional, supplementary and editorial entries. It omits its own digest.

The edition SHA256SUMS covers the three root navigation and notice files, the archive index, source map, both problem subtrees, the paper folder and the two verification folders except itself. [RELEASE_FILES.sha256](../../RELEASE_FILES.sha256) covers the publication changes except the two root checksum lists. It includes the edition sums and [release metadata](../../RELEASE_MANIFEST.json). [FILES.sha256](../../FILES.sha256) covers the whole tracked repository except itself, using the target file bytes for historical internal symlinks. Paths in these inventories start at the repository root. The ZIP sidecar uses its own directory. The [previous inventories](release-at-08626af/README.md) describe only their original revision.
