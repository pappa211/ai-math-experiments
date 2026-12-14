# Licensing and provenance

Newly authored code and documentation in this archive are made available under Apache License 2.0, to the extent licensable. This does not override retained third-party rights, notices, or licenses, and makes no claim of ownership over mathematical facts.

The original challenge, its copied definition, and upstream configuration come from [Google DeepMind's Formal Conjectures repository](https://github.com/google-deepmind/formal-conjectures/tree/f153efa8fdc078131e214547781d631e2d257daf), revision `f153efa8fdc078131e214547781d631e2d257daf`. The original challenge identifies **Copyright 2026 The Formal Conjectures Authors** and Apache-2.0. Those headers are retained unchanged. Its exact license is included at `problems/A113010/reference/LICENSE` and is also the root license text. The original challenge contains an admitted research proposition and is retained only for comparison, outside the working Lean import graph.

Affected retained upstream material:

- `problems/A113010/reference/113010.lean` and the copied definition in `lean/A113010/Definition.lean`.
- `reference/lake-manifest.upstream.json`, `reference/lakefile.upstream.toml`, and the derived working lockfile whose only root-manifest change is the package name.
- The pinned toolchain identifier and the corresponding provenance records.

Mathlib and the other locked dependencies are **not vendored**. They are fetched from the public URLs and exact revisions in the unchanged Lake manifest. Mathlib's [license at the pinned revision](https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/LICENSE) is Apache-2.0; every dependency retains its own licensing when fetched. The Lean toolchain, installed tools, and downloaded caches are not distributed here.

Research notes cite external mathematical sources. Known results, including the polynomial support/multiplicity lemma attributed to Mattarei, are not claimed as original discoveries. No third-party paper PDFs or external source repositories are bundled. The full source-to-publication mapping identifies the retained files and transformations. No unresolved licensing issue was identified for the included material during this publication audit; no legal determination of AI-generated authorship or independent novelty is asserted.

## TUZA-01

The TUZA-01 Lean theorem modules and pinned package files were authored during this project's private research/validation and are published as sanitized text sources under the existing root license, to the extent licensable. The new manuscript, Markdown rendering, portable verification scripts, reports and source manifests follow the same license. No human authorship or independent novelty is asserted by that licensing statement. Original mathematical inputs are attributed in the manuscript and BibTeX references.

The load-bearing mathematics is Aharoni (2001), Haxell–Narins–Szabó (2018), and, for the derived density corollary, Liu–Zeng arXiv:2610.15539v1 plus published fractional-packing approximation (Haxell–Rödl or Yuster). The small-family lemma and earlier coloring/equality results are attributed separately. Their proofs, copyrights and publication licenses remain with their owners. No third-party paper PDFs, full-text HTML, images, or external source repository are redistributed. The dependency manifest points to public pinned sources; fetched dependencies retain their own notices and are not vendored.

The Lean proof is conditional on named external theorem hypotheses. Neither a standard-only axiom report nor this repository license formalizes or discharges those inputs. See [TUZA-01 provenance](problems/TUZA-01/reproduction/SOURCE_PROVENANCE.json) and [source comparison](problems/TUZA-01/reference/README.md).


## TUZA-04–06 and the five-degenerate paper

The new canonical paper, 280 mathematical Lean modules, portable helpers and curated public research records use the repository's Apache-2.0 license to the extent licensable. This makes no claim of ownership over mathematical facts, human mathematical authorship, external peer review or historical priority.

Puleo's reducible-set framework and relevant local inequality reductions, Botler–Fernandes–Gutiérrez Lemma 3.3, and Cui–Haxell–Ma's planar equality characterization are attributed at their actual points of use in the [paper](papers/tuza-five-degenerate/main.md) and [bibliography](papers/tuza-five-degenerate/references.bib). The combined equality extensions are explicitly distinguished. Third-party full papers, full-text extractions and source archives are not redistributed; [consultation hashes and primary URLs](problems/TUZA-06/provenance/LITERATURE_IDENTITIES.json) identify the consulted sources. Earlier private packaging statements are not adopted as the public inclusion inventory.

Four foundation Lean files are retained byte for byte from the earlier public TUZA-03 development; their provenance and hashes are in [REUSED_LEAN.json](problems/TUZA-06/provenance/REUSED_LEAN.json). Their unrelated conditional interfaces are not assumptions of the main five-degenerate theorem. Existing upstream headers are retained.

The exact-module replay tool adapts Lean 4.33.1's standard LeanChecker. Its unchanged upstream source, precise adapter diff, source/body hashes and boundary are in [reproduction](problems/TUZA-06/reproduction/README.md). The upstream Lean tool license is retained at [LEAN_TOOL_LICENSE.txt](problems/TUZA-06/reproduction/LEAN_TOOL_LICENSE.txt); retained copyright/license headers remain controlling. The unsafe IO/runtime-cap wrapper is a verification tool outside the mathematical closure, not a separate kernel implementation. The Lean toolchain and pinned Mathlib/other package distributions are not bundled; the identified replay source retains its upstream licensing.

The editorial report adds citations to Tuza (1990), Gupta arXiv:2608.06538v1 and Liu–Zeng arXiv:2610.15539v1 after primary-text checks. No full third-party article is redistributed. The original verification evidence and its old paper hash are preserved; current editorial artifacts are identified separately.

## TUZA-07–10 companion and archives

New manuscript, mathematical source copies, curated ordinary notes and portable
scripts follow the root Apache-2.0 license to the extent licensable. Mathematical
facts, human authorship and historical priority are not claimed as property.
The exact native replay driver is reused unchanged from published TUZA-06; its
upstream source and [Lean tool license](problems/TUZA-06/reproduction/LEAN_TOOL_LICENSE.txt)
remain controlling. Dependency caches and binaries are excluded; all pinned
dependencies retain their own licenses. No full third-party article is redistributed.
Primary-source statements and version dates are credited in the new bibliography
and literature recheck. Existing third-party headers in copied Lean source are
unchanged. AI-only internal review is not external human peer review.

## TUZA-11-15 continuation

The new project mathematical notes, code and report use the repository's
Apache-2.0 license. Cited external results remain credited to their authors;
no full third-party articles or certificate ZIPs are included.

Liu v1.0.2, version DOI 10.5281/zenodo.23177679, is an external input accepted
with the documented Table 1 class 9 378-to-389 correction. Its manuscript,
documentation and original certificate data are CC BY 4.0; its original
executable code is Apache-2.0, copyright 2026 Yiming Liu. Exact acquisition
links/hashes are in the [external guide](problems/TUZA-11/external/README.md).
The historical 154,874-step RUP replay is reused, not rerun in this release.

Puleo, HKT, Parker, Munaro, Furedi, Botler-Fernandes-Gutierrez,
Lakshmanan-Bujtas-Tuza and Cui-Haxell-Ma receive source-specific attribution in
the [dependency guide](verification/tuza-11-15/DEPENDENCIES.md) and bibliography.
Optional NetworkX generation uses the separately installed BSD-licensed package;
no dependency or compiled cache is redistributed. Default checkers are Python
standard-library-only. The numeric CSL asset is reused from the established
public report tooling without modification.

## TUZA-16–19 continuation (15 November 2026)

The [primary-source recheck](papers/tuza-16-19-research-summary/LITERATURE_RECHECK.md) and [dependency guide](verification/tuza-16-19/DEPENDENCIES.md) retain mathematical attribution and inspected editions. The existing Apache-2.0 repository license is unchanged and does not extend over third-party publications or dependencies. Downloaded article PDFs, full text, source screenshots, external repositories and compiled dependency caches are excluded.

The small Ramsey graph6 record in TUZA-17 is retained as scientific data with its original McKay source URL and digest; its checker does not certify catalogue completeness. The reused numeric.csl asset retains the prior report's license/notice. Lean and Mathlib dependencies retain their upstream licensing and are not vendored. No independent historical-priority claim is made for project deductions or reconstructions.

## TUZA-20–26 archive (17 November 2026)

Downloaded external papers and full-text extracts are not redistributed. The external verification package associated with DOI [10.5281/zenodo.24047493](https://doi.org/10.5281/zenodo.24047493) permits local verification but requires permission for redistribution of its programs, certificates and data. Those materials are excluded; this archive retains project-authored analysis, factual bibliography, intake hashes and links. Its historical replay is not a fresh public-only replay. The final ordinary four-branch replacement does not depend on redistribution of that package.

Native Lean/Mathlib dependencies and caches are not vendored. Existing third-party notices, mathematical attribution, AI contribution disclosures and the repository license remain in force. No new external author or endorsement is asserted.

## Tuza’s conjecture under local multiplicity bounds

The [licensing notes](verification/tuza-overlap-three/NOTICES.md) identify the graph foundations, the Lean checker authors and license, embedded mathematical fonts, pinned dependencies and external references. The original repository license and all earlier notices remain in effect. The Lean toolchain, package checkouts, external papers and dependency caches are excluded.

## TUZA-29 scientific archive

The [original research project](problems/TUZA-29/) and the [later formalization](problems/TUZA-29A/) share [graph foundations](problems/TUZA-01/lean/Tuza/) and dependency revisions. The [exact-module adapter](verification/tuza-29/ReplayExact.lean) is the [earlier TUZA-06 adapter](problems/TUZA-06/lean/tools/ReplayExact.lean), using Lean’s checker API. The Lean checker credits and [Apache 2.0 notice](verification/tuza-overlap-three/LEAN_TOOL_LICENSE.txt) above apply here as well. See the [research lock](problems/TUZA-29/lake-manifest.json) for external packages.

The [background](problems/TUZA-29/BACKGROUND.md) and individual mathematical notes identify external results used for comparison or as inputs. The [NetworkX graph atlas](https://networkx.org/documentation/stable/reference/generated/networkx.generators.atlas.graph_atlas_g.html) supplies small graphs for exploratory calculations. The [converter and digest](problems/TUZA-29/proof/DensityCritic/ATLAS.md) identify the seven-vertex input. Obtain the atlas through NetworkX. External works, datasets, software and fonts retain their respective rights. This edition includes research code and calculated results, with no dependency checkouts or external article copies.
