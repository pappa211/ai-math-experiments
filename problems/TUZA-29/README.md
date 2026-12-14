# TUZA-29 · Working record

**Paused on 14 December 2026. The unrestricted problem remains open in this work.** For a finite simple undirected graph, a triangle uses the three edges on three distinct pairwise adjacent vertices. Write $\nu$ for the maximum size of a family of edge-disjoint triangles and $\tau$ for the minimum number of graph edges meeting all triangles. The campaign asked whether $\tau\le 2\nu$ always holds. A counterexample would require a certified lower bound on $\tau$ strictly exceeding twice a certified upper bound on $\nu$.

[Campaign index](../../TUZA_29_ARCHIVE.md) · [Status and corrections](SCOPE.md) · [Source map](../TUZA-29-SOURCE_MANIFEST.json) · [Run the checks](../../verification/tuza-29/README.md)

## How to read this record

1. Start with the [pause report](PAUSE.md). It controls the historical outcome. The [longer report](REPORT.md) gathers the arguments and the [ledger](LEDGER.md) follows proposals through revisions, objections and failed approaches.
2. For local multiplicity three, compare the [original construction](proof/DensityCritic/all3.md) and the [packed-side extension](review/Overlap3/packed-only.md) with the [later paper](../../papers/tuza-overlap-three/main.md), [PDF](../../papers/tuza-overlap-three/main.pdf), [formal project](../TUZA-29A/README.md), [verification](../../verification/tuza-overlap-three/README.md) and [exact ZIP](../../verification/tuza-29/distribution/tuza-overlap-three-v1.zip).
3. For the separate fractional result, compare the [ordinary argument](B/represent/selection.md), [review](review/Selection/review.md), [expected-load theorem](Research/Representative.lean) and [conditional layer implications](Research/Layers.lean).
4. The [last notes](INTERRUPTED.md) explain what was in progress when work stopped. The [background](BACKGROUND.md) identifies earlier inputs. The [directory guide](DIRECTORY.md) covers the research folders and the [additional diagnostics](DIAGNOSTICS.md) preserve six experiments from mixed records.

Every note, review, calculation and proposal is historical unless the [verification record](../../verification/tuza-29/README.md) identifies a fresh check. A recommendation to continue, a provisional result or a local use of the word “proved” records the position of that author at that stage. Use the [correction guide](SCOPE.md) before citing a claim. AI systems developed and reviewed this mathematics. The human participant set objectives and coordinated the experiment. No human peer review has taken place. No historical priority is claimed.

## Working with the files

Paths in commands usually start here. Use a disposable copy for exploratory code. Some generators rewrite source or data files, and several searches require explicit input sizes or fail to terminate quickly. The [bounded reproduction guide](../../verification/tuza-29/README.md) identifies the supported checks, separate from those experiments. This Lean project has its own import path. Never combine it with the later paper project or reuse its project objects.
