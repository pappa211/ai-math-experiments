# What TUZA-29 inherited

The [published synthesis](../../papers/tuza-1-26-synthesis/main.md) covers TUZA-1–26. This edition does not distribute TUZA-27 or TUZA-28. The following statements explain how those projects informed the new work. Their proofs and computations are outside the present reproduction.

* TUZA-27 distinguished a minimum for a strengthened classification from a separately minimized defective residual. Selecting the parent and a double deletion does not make that residual minimal for a new property.
* TUZA-28 reported the ordinary inequality through packing number eight using an external degree theorem, and for graphs where removing at most two vertices leaves every edge in at most two triangles. See the [paper’s comparison](../../papers/tuza-overlap-three/COMPARISON.md) for the distinct role of published degree and density bounds. These earlier bounds are background. Neither is an input to the checked proofs of A and B.
* In an ordinary edge-minimal strict failure, deleting one edge preserves packing rank and lowers cover cost by one. Deleting the edges of a triangle lowers rank by one and leaves a tight graph. See the [reconstruction](B/overlap.md) and [two-tip analysis](A/02_two_tips.md). Earlier simultaneous page configurations did not settle simultaneous costs.
* The [boundary draft](D/literal.md) invokes an earlier five-clique input. For a five-clique in an ordinary edge-minimal strict failure, each split into two and three vertices has at least three exterior vertices adjacent to both parts. Sides of the clique with no exterior triangle form a matching. The draft’s exact assumptions and the need for the boundary input should be kept separate from the later paper.

## Comparisons at the start

The initial comparisons concerned [triangle localization and exchanges](https://gist.github.com/Magicalliuning/f1ba2afda72f22b8a3ea6f6648bc20a3), [Gao’s tight core](https://github.com/Leo66Gao/solved-conjectures/blob/f4be4d3ad39326829a9529ac4cf95e6390627079/17-tuza-line-graphs/tight-core.tex), [Xu’s deletion profiles](https://github.com/lucasxx16/tuza-research-notes/blob/abc7b4ed25b73d0ffe419b204931fe1d73a5e7d7/mad8/round5/D/equality_boundary_profiles.txt) and the [generalized triple-family question](https://arxiv.org/abs/1611.07497). These references document influences and comparisons. They are not certificates for the work here.

The original [definitions](Tuza/Basic.lean) and [graph bridge](Tuza/Graph.lean) reuse earlier project sources. The [formal overview](Research.lean) prints types and axiom reports. The earlier Aharoni and HNS interfaces in the foundations are statements, and their presence does not supply a proof of those statements.
