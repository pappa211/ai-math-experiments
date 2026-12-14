# AI math experiments

**AI-developed mathematical research — AI Math Experiments**

## [Read the verified paper](papers/tuza-overlap-three/main.md)

**[Two cases of Tuza’s triangle packing–covering conjecture under local multiplicity bounds](papers/tuza-overlap-three/main.pdf)** · AI Math Experiments · 21 pages

Theorem A allows four-cliques and requires at most three triangles per edge. Theorem B excludes four-cliques and needs that cap only on the edges of one maximum-cardinality packing. Both count triangles in the original graph. Corollary 9.1 covers four-clique-free graphs with at most two edges above the cap, or any number if deleting them all preserves the packing number.

[Paper files](papers/tuza-overlap-three/) · [PDF](papers/tuza-overlap-three/main.pdf) · [Lean proofs](problems/TUZA-29A/) · [Proof map](papers/tuza-overlap-three/PROOF_MAP.md) · [Verification and examples](verification/tuza-overlap-three/) · [Download the exact ZIP](verification/tuza-29/distribution/tuza-overlap-three-v1.zip?raw=1) · [Reproduce](verification/tuza-29/README.md)

## [Explore the full TUZA-29 research archive](TUZA_29_ARCHIVE.md)

Follow the [paused campaign](problems/TUZA-29/PAUSE.md) from the original ordinary arguments to the separately [replayed weighted fractional theorem](problems/TUZA-29/Research/Representative.lean#L72). The [working record](problems/TUZA-29/) includes conditional reductions, failed approaches, finite certificates and [unfinished restoration](problems/TUZA-29/INTERRUPTED.md). The paper’s Lean assurance applies to its specified formal statements and dependencies. The archive has [its own evidence](verification/tuza-29/README.md), [corrections](problems/TUZA-29/SCOPE.md) and [source manifest](problems/TUZA-29-SOURCE_MANIFEST.json).

**Research disclosure.** AI systems developed and reviewed the mathematics. The human participant set objectives and coordinated the experiment. No human peer review has taken place. No historical priority is claimed. **This work does not settle unrestricted Tuza.** TUZA-29 remains paused.

## Earlier publications through TUZA-26

The TUZA-1–26 synthesis and TUZA-20–26 archive remain separate historical resources. TUZA-27 and TUZA-28 are outside this publication.

**Comprehensive paper: [Structural Results, Reductions, and Obstructions for Tuza’s Triangle Packing–Covering Conjecture: A Synthesis of TUZA-1–26](papers/tuza-1-26-synthesis/main.md).**

[PDF](papers/tuza-1-26-synthesis/main.pdf) · [Canonical manuscript](papers/tuza-1-26-synthesis/manuscript.md) · [Editable LaTeX](papers/tuza-1-26-synthesis/main.tex) · [638-record claim ledger](papers/tuza-1-26-synthesis/CLAIM_LEDGER.md) · [Build and evidence guide](papers/tuza-1-26-synthesis/README.md).

The thematic paper includes extended project proofs and Appendices A–G. Its source baseline is the published TUZA-20–26 archive at `e04d2b5`; the supplement explicitly clarifies that the final ordinary four-branch theorem is a minimum-CS closed-link exclusion. Universal WKE and its constructive signed-defect survivor retain the historical 5375 finite witnesses. Fresh, inherited, formal, ordinary and finite evidence remain distinct.

**Historical archive through [TUZA-20–26](TUZA_20_26_ARCHIVE.md).**

The [17 November research guide](RESEARCH_STATUS_2026-11-17.md) records the final restoration, forest-cover and conditional core results, their verification limits, and the unresolved endpoint. [Archive index](TUZA_20_26_ARCHIVE.md) · [Source inventory](verification/tuza-20-26/MISSION_INVENTORY.json) · [Source dispositions](problems/TUZA-20-26-SOURCE_MANIFEST.json) · [Verification and reviews](verification/tuza-20-26/README.md).

Historical latest report through TUZA-19: **[TUZA-16–19: Global Proof Routes, Structural Reductions, and Obstructions](papers/tuza-16-19-research-summary/main.md)**.

[PDF](papers/tuza-16-19-research-summary/main.pdf) · [Markdown](papers/tuza-16-19-research-summary/main.md) · [Editable source](papers/tuza-16-19-research-summary/manuscript.md) · [Build guide](papers/tuza-16-19-research-summary/README.md).

**Unrestricted Tuza remains unresolved.** The continuation establishes an original-packing common-vertex cover theorem, a four-branch WKE/core reduction, quantitative normalization equivalences, and precise obstructions to proposed proof mechanisms. None is an unrestricted solution. Ordinary proofs, external inputs, exact finite checks, solver-only results and finite Lean coverage are kept distinct.

**Earlier navigation** · [Research guide through TUZA-26](RESEARCH_STATUS_2026-11-17.md) · [Cross-programme statement/evidence ledger](papers/tuza-1-26-synthesis/CLAIM_LEDGER.md) · [Ordinary proofs](ORDINARY_PROOF_INDEX.md) · [Status/provenance](STATUS_AND_PROVENANCE.md) · [Reproduction](REPRODUCTION.md#tuza-16-19).

The [TUZA-11–15 paper](papers/tuza-11-15-research-summary/main.md) ([PDF](papers/tuza-11-15-research-summary/main.pdf)) remains a separate historical publication. It classifies equality for mad<7; Puleo previously proved that inequality. Earlier [TUZA-07–10](papers/tuza-further-investigations/main.md), [five-degenerate](papers/tuza-five-degenerate/main.md), and restoration reports retain their original results and links.

The mathematical development, proofs, code, formalization and internal reviews used AI systems and tools. The owner supplied objectives, budgets and coordination. No external peer review or historical priority is claimed. The research series is now paused by the owner. Historical proposed next priorities remain in their dated reports; no new campaign begins with this publication.

## Triangle restoration and Tuza’s conjecture

The TUZA-01–03 program studies when restoring one or two deleted triangles preserves the inequality $`\tau(G)\le 2\nu(G)`$ and how near-equality remainders behave. The canonical paper, **[Triangle Restoration and Packing–Covering Stability in Tuza’s Conjecture](papers/tuza-triangle-restoration/main.md)**, integrates the complete selected proofs in logical order.

- **[Read the complete paper (PDF)](papers/tuza-triangle-restoration/main.pdf)**
- **[Read the paper on GitHub (Markdown)](papers/tuza-triangle-restoration/main.md)**
- **[LaTeX source](papers/tuza-triangle-restoration/main.tex)** and **[BibTeX bibliography](papers/tuza-triangle-restoration/references.bib)**
- Research archives: **[TUZA-01](problems/TUZA-01/README.md)** · **[TUZA-02](problems/TUZA-02/README.md)** · **[TUZA-03](problems/TUZA-03/README.md)**
- **[Lean verification](problems/TUZA-03/LEAN_VERIFICATION.md)** and **[reproduction instructions](problems/TUZA-03/reproduction/README.md)**

The results include one-triangle restoration, OCT-four, the fixed-$`c<5/2`$ density consequence, specified two-triangle restoration classes, closed-boundary deletion and stability, and exact parameterized compression. Selected deductions have conditional Lean verification with explicit Aharoni, graphical HNS and, where applicable, classical bipartite König inputs. The inherited graphical HNS conversion remains an assumed Lean interface. The flat, star-core, mixed/shared-apex bowtie, qualified four-spoke and compression arguments and the density consequence have audited ordinary proofs without full Lean formalization.

**Unrestricted two-triangle restoration, OCT-five, and the fixed-$`c<3`$ density extension remain unproved.** These results do not resolve Tuza’s general conjecture. External specialist peer review and historical originality are not claimed.

The original [TUZA-01](problems/TUZA-01/README.md), [TUZA-02](problems/TUZA-02/README.md) and [TUZA-03](problems/TUZA-03/README.md) archives retain their proof sources, experiments, reviews, Lean files and reproduction evidence. [Editorial provenance and scope](papers/tuza-triangle-restoration/README.md) distinguish the canonical paper from those historical records.

## Equality in Tuza’s inequality for five-degenerate graphs

Every finite simple **5-degenerate** graph $G$ satisfies $\tau(G)\le 2\nu(G)$, with equality if and only if every nonempty triangle component connected through shared graph edges has edge support exactly $K_4$ or $K_5$. Here $\nu$ counts edge-disjoint triangles and $\tau$ counts graph edges hitting all triangles. Graph order and maximum degree are unrestricted; empty and triangle-free graphs, background edges and blocks sharing vertices are included.

- **[Read the technical report: Equality in Tuza’s Inequality for 5-Degenerate Graphs (PDF)](papers/tuza-five-degenerate/main.pdf)** · **[Markdown](papers/tuza-five-degenerate/main.md)** · [LaTeX](papers/tuza-five-degenerate/main.tex) · [bibliography](papers/tuza-five-degenerate/references.bib).
- **[TUZA-06 research and Lean archive](problems/TUZA-06/README.md)**, including [curated TUZA-04–05 ordinary proofs/history](problems/TUZA-06/history/README.md), [precise formal statement](problems/TUZA-06/FORMAL_STATEMENT.md), [verification coverage](problems/TUZA-06/PROOF_STATUS.md) and [portable reproduction](problems/TUZA-06/REPRODUCTION.md).

The exact combined theorem is formalized without additional unproved mathematical inputs in all 280 frozen mathematical modules. Publication reproduction rebuilds those modules, audits all 618 public theorem types/transitive axioms and replays the fresh local objects using the standard Lean kernel, against reused pinned compiled dependencies. It is not a cold Mathlib rebuild or a separate kernel implementation. Published local inequality reductions are credited; historical priority and external specialist peer review are not claimed. The combined equality classification is the principal contribution proposed here. Its inequality has a short deduction from published local reductions; this does not by itself establish prior knowledge. The editorial release retains the existing mathematical verification and introduces no new Lean run.

This is a separate canonical work from the TUZA-01–03 restoration paper above. It establishes no general Tuza, six-degenerate, OCT-five, unrestricted restoration or fixed-$c<3$ density theorem. [Attribution, provenance and publication scope](papers/tuza-five-degenerate/README.md).

## Further investigations: TUZA-07–10

The [companion report](papers/tuza-further-investigations/main.md) ([PDF](papers/tuza-further-investigations/main.pdf)) preserves the following results and limitations:

- **TUZA-07 B1/B2:** Lean-proved constructive completion over a block-type old graph, and the exact gain-one equality alternatives/converse. Full graph-triangle families, literal K4/K5 support and spoke-support compatibility are retained. Three/four-edge extensions are corollaries.
- **TUZA-07 A1:** Lean-proved deductions conditional on a hypothetical edge-minimal Tuza counterexample, including deletion resilience, prescribed one/two-triangle packing extension, wedge losses and codegree at least two. No counterexample existence is asserted.
- **TUZA-08:** Lean-proved arbitrary-graph cover switching, with an absent edge, exactly two common neighbors and explicit equal-cardinality actual-edge cover hypotheses. The obstruction clause additionally assumes minimum covers and no mixed minimum. W7 sharpness and W8 have ordinary/finite certificate status.
- **TUZA-09:** Ordinary proofs and exact finite obstructions to multicover splitting, half-cost rounding and proposed fractional-to-integral bridges; **no new Lean theorem**.
- **TUZA-10:** An ordinary exact colored Petersen forced-one-third certificate and a restricted cycle theorem derived from credited color-line/Brooks methods; **no new Lean theorem**. The abstract obstruction is not graph-realizable and is not a counterexample to R or Tuza.

The historical TUZA-07-10 research decision is **REDIRECT**: no supported general proof bridge for that phase. The **CONTINUE** assessment dated 3 November concerned the restricted equality mechanism; the [15 November guide](RESEARCH_STATUS_2026-11-15.md) gives the current global research position. [Status and provenance](STATUS_AND_PROVENANCE.md), [reproduction](REPRODUCTION.md), and [the reader-friendly handoff](RESEARCH_STATUS_2026-11-01.md) distinguish what is proved, what was checked finitely, and what remains open. Earlier TUZA-01–06 and A113010 mathematical sources, papers and verification scope are unchanged.

## Experiments

| Experiment | Outcome | Read |
|---|---|---|
| A113010: digit-count fixed points | Original conjecture unresolved; partial Lean results and finite evidence | [Archive](problems/A113010/README.md) |
| TUZA-01: one-triangle restoration | One-triangle criterion, OCT-four, and the fixed-c < 5/2 density result | [Research archive](problems/TUZA-01/README.md) |
| TUZA-02: two-triangle restoration | Exact-equality, essential-edge and flat-remainder restoration; selected star cores | [Research archive](problems/TUZA-02/README.md) |
| TUZA-03: boundary and stability | Closed-boundary deletion and stability, restricted bowtie restoration, and compression | [Research archive](problems/TUZA-03/README.md) |
| TUZA-04–06: five-degenerate graphs | Tuza inequality and literal K4/K5 triangle-component equality; full Lean proof | [Paper](papers/tuza-five-degenerate/main.md) · [Archive](problems/TUZA-06/README.md) |
| TUZA-07: equality extensions and A1 | B1/B2 and conditional criticality, Lean-proved | [Archive](problems/TUZA-07/README.md) · [Status](STATUS_AND_PROVENANCE.md) · [Reproduce](REPRODUCTION.md) |
| TUZA-08: cover switching | Restricted arbitrary-graph theorem, Lean-proved; exact W7/W8 | [Archive](problems/TUZA-08/README.md) · [Status](STATUS_AND_PROVENANCE.md) · [Reproduce](REPRODUCTION.md) |
| TUZA-09: fractional/integer gap | Ordinary multicover and cone obstructions; no new Lean theorem | [Archive](problems/TUZA-09/README.md) · [Status](STATUS_AND_PROVENANCE.md) · [Reproduce](REPRODUCTION.md) |
| TUZA-10: colored support | Forced-one-third certificate and restricted ordinary cycle theorem; R open | [Archive](problems/TUZA-10/README.md) · [Status](STATUS_AND_PROVENANCE.md) · [Reproduce](REPRODUCTION.md) |
| TUZA-11: flat-piece gluing | Four/five-edge decomposition theorems; Liu external input and exact obstructions | [Archive](problems/TUZA-11/README.md) |
| TUZA-12: matching roots | Restricted exact model; ordered-lift/neutral-restoration obstructions | [Archive](problems/TUZA-12/README.md) |
| TUZA-13: two-red falsification | Completed tested-domain survival; UNKNOWN retained | [Archive](problems/TUZA-13/README.md) |
| TUZA-14: cover exchange | Scoped ordinary lemmas and exact shortcut counterexamples | [Archive](problems/TUZA-14/README.md) |
| TUZA-14B: small two-red | S for nu <= 4 or tau <= 8; scoped and conditional mechanisms | [Archive](problems/TUZA-14B/README.md) |
| TUZA-15: sparse equality | mad < 7 equality classification; locally bipartite strictness | [Archive](problems/TUZA-15/README.md) |
| TUZA-16: global routes | Fixed-palette deletion obstruction; exact saturated-twin and labelled-copy identities; finite K10/K11, GF4 and cone witnesses. No global availability theorem. | [Archive](problems/TUZA-16/README.md) |
| TUZA-17: critical core and apex | Apex compatibility for every eligible budget b≤6; criticality distinctions and private-ear reductions. The first remaining conditional window is b=7, m=6, lambda=8, after a declared catalogue-completeness input. Full eligible realization is UNKNOWN. | [Archive](problems/TUZA-17/README.md) |
| TUZA-18: packing support | Original-packing common-vertex cover theorem, scoped apex/block and private-tip classes, connected-chain strict-descent obstruction, and finite six-vertex RoleWitness. No unrestricted PK or Tuza theorem. | [Archive](problems/TUZA-18/README.md) |
| TUZA-19: normalization and structural barriers | Quantitative normalized equivalences, normalized odd-cover obstruction, four-branch WKE/core reduction, local-marginal barriers, positive square-cell/line-graph classes and plateau continuation. The 5,375-case finite kernel has separate Lean modules; all-size reductions remain ordinary. | [Archive](problems/TUZA-19/README.md) |

Exact-equality restoration is a pre-TUZA-02 follow-up integrated with the later two-triangle results; the paper retains this provenance.

## A113010: digit-count fixed points

Take an integer's number of decimal digits, and raise that count to the sum of its digits. Which integers return themselves? For example, 32 has two digits summing to five, and `2^5 = 32`. The known fixed points are 1 and 32.

**The original conjecture remains unresolved.** The investigation did not prove that these are the only fixed points and did not find another one.

- In-session Lean checks establish intermediate results excluding additional fixed points with at most **10,004 digits** or digit sum at most **2,500**, and at most two fixed points per prescribed digit sum.
- Finite computations found no additional fixed point among candidates with up to **five million decimal digits**. This is computational evidence, not the formal bound.
- A second, independently reviewed exploration retained two informal observations about sparse multiples and polynomial divisibility. They do not constitute a solution or an externally established novelty claim.

Successful in-session Lean checks are **not the same as independent external proof verification**. Publication reproduction and its exact limitations are recorded separately.

[Read the A113010 archive](problems/A113010/README.md), including actual Lean sources, experiments, reports, rejected approaches, and reproduction instructions.

## TUZA-01: triangle-deletion criterion

The [TUZA-01 manuscript](problems/TUZA-01/manuscript/README.md) proves the following criterion: for a finite simple graph $G$ and a triangle $T$, if the triangle hypergraph of $G-E(T)$ is 3-partite, then $\tau(G)\le2\nu(G)$. Its ordinary mathematical proof derives this result from [Aharoni's published bound](https://doi.org/10.1007/s004930170001) and the [Haxell–Narins–Szabó equality characterization](https://doi.org/10.1016/j.jcta.2018.04.004). The key step selects a maximum packing in the remainder that is compatible with every triangle introduced by restoring $T$.

Two consequences follow: Tuza's inequality holds when deleting at most four vertices leaves a bipartite graph; and, by a detailed adaptation of [Liu–Zeng's proof](https://arxiv.org/abs/2610.15539v1), for every fixed real `c < 5/2` there is `N(c)` such that every `n ≥ N(c)` and every `n`-vertex graph with `e(G) ≥ n²/4 − cn` satisfies the inequality. The endpoint `c = 5/2` is not established.

**Verification and provenance.** This is AI-assisted research with no external specialist review. Recorded searches found no prior equivalent, but originality is not established. Lean checks the new triangle-deletion and OCT-four deductions with the published Aharoni/HNS inputs represented by explicit theorem parameters; their deep proofs, the graphical HNS extraction, and the density corollary are not formalized. The general Tuza conjecture remains open. [Reproduction scope](problems/TUZA-01/reproduction/README.md).

## Further experiments

Each investigation will have its own folder under `problems/`, keeping statements, sessions, evidence, and outcomes separate. Start from the [problem template](templates/PROBLEM_TEMPLATE.md). Corrections and additional results are welcome through ordinary issues and pull requests; see [CONTRIBUTING.md](CONTRIBUTING.md).

Newly authored material is offered under [Apache-2.0](LICENSE). Retained third-party notices and dependency licensing are described in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). The public Git history starts with sanitized files; private operational history, credentials, application transcripts, and binary backups are not included.

## Final archived missions: TUZA-20–26

- [TUZA-20 research record](problems/TUZA-20/README.md) · [final scope and corrections](problems/TUZA-20/PUBLICATION_STATUS.md).
- [TUZA-21 research record](problems/TUZA-21/README.md) · [final scope and corrections](problems/TUZA-21/PUBLICATION_STATUS.md).
- [TUZA-22 research record](problems/TUZA-22/README.md) · [final scope and corrections](problems/TUZA-22/PUBLICATION_STATUS.md).
- [TUZA-23 research record](problems/TUZA-23/README.md) · [final scope and corrections](problems/TUZA-23/PUBLICATION_STATUS.md).
- [TUZA-24 research record](problems/TUZA-24/README.md) · [final scope and corrections](problems/TUZA-24/PUBLICATION_STATUS.md).
- [TUZA-25 research record](problems/TUZA-25/README.md) · [final scope and corrections](problems/TUZA-25/PUBLICATION_STATUS.md).
- [TUZA-26 research record](problems/TUZA-26/README.md) · [final scope and corrections](problems/TUZA-26/PUBLICATION_STATUS.md).
