# TUZA-29A · Triangle packing and covering

[Paper](../../papers/tuza-overlap-three/main.pdf) · [Proof map](../../papers/tuza-overlap-three/PROOF_MAP.md) · [Reproduction](../../verification/tuza-overlap-three/README.md)

The source project is [lean](lean/lakefile.toml). The default build checks both principal claims and the additional heavy-edge results. Use the exact [toolchain](lean/lean-toolchain) and [dependency lock](lean/lake-manifest.json). After provisioning, run from that directory

```sh
LEAN_NUM_THREADS=1 lake build
LEAN_NUM_THREADS=1 lake build CheckA CheckB
```

| Scope | Declaration in `Tuza.Overlap` | Independent statement formulation |
|---|---|---|
| Every original edge has multiplicity at most three | [theoremA](lean/Overlap/TheoremA.lean) | [exactA and concreteA](lean/CheckA.lean) |
| No four-clique and one maximum with the cap on its sides | [theoremB](lean/Overlap/TheoremB.lean) | [exactB and concreteB](lean/CheckB.lean) |
| Simultaneous avoidance, deletion inequality and consequences | [Heavy](lean/Heavy.lean) | [Statement and axiom reports](lean/CheckHeavy.lean) |

[Statements](lean/Overlap/Statements.lean) defines the two propositions. The lowercase declarations prove them. The definitions of extrema are in [Basic](lean/Tuza/Basic.lean), [Graph](lean/Tuza/Graph.lean) and [Base](lean/Research/Base.lean). Neither theorem takes an external graph theorem as an assumption.

The project retains earlier definitions such as `AharoniInput`, `HNSInput` and `AllocationConstruction`. None occurs in either transitive proof dependency set. The earlier conditional implication `theoremA_of_allocation` is also unused. The resulting distinction between an import and a proof dependency can be checked in the [declaration table](../../verification/tuza-overlap-three/declarations.tsv).

**Research disclosure.** This work is part of an AI-led mathematical research experiment. AI systems developed the arguments, wrote the formalizations and conducted the mathematical reviews. The human participant set the objectives and coordinated the experiment. No human peer review has taken place. The two principal theorems have been checked in Lean 4.33.1 with pinned dependencies. They concern restricted graph classes and do not settle the unrestricted conjecture. No claim of historical priority is made.
