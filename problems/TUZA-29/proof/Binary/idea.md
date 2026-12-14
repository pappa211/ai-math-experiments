# First candidate, 2026-12-14

Try the binary system on graph edges that requires odd parity on every triangle. Any solution is a cover. Does the minimum weight of a solution stay at most twice a maximum packing? The complement space includes ordinary cuts and also nontrivial homology where triangles span fewer cycles. A maximal packing splits the system into disjoint parity blocks and a triangle-free residual graph. Use all degrees of freedom in the residual, then trade blocks when their external equations overconstrain them. Challenge the proposed stronger inequality first, especially when many triangles rely on few graph edges.

## Refutation of first candidate

Take a balanced blowup of the five-cycle with t>5 vertices per class, and add one universal apex o. Every triangle uses two spokes, so twice the packing number is at most 5t. For an odd transversal x, put v_i=x(oi). Each base edge ij must have x(ij)=1+v_i+v_j over the two-element field. Every one of the t⁵ five-cycles taking one point per class has a monochromatic edge, each base edge lies in exactly t³ such cycles, and therefore the candidate costs at least t²>5t. This does not obstruct the usual inequality, since endpoints of a maximal base matching cover all base edges and purchasing their spokes suffices.

## Second direction

Use cycles with real or binary weights on an optimal fractional packing to separate the two costs. An extreme fractional triangle decomposition may be supported on a much smaller family than the original. Compare a packing extracted from that support with a cut cover on all supported pairs. Challenge the case of all pairs saturated before trying to handle pairs with zero dual price.

## Refutation under strict fractional decomposition

In the arbitrary-family setting let n=4ᵈ, d≥2, and take the n points of an affine space over the four-element field. A line has four points and each pair occurs on a unique line. The family consists of all triples on each line and every triple consisting of a new point o and two original points. Every pair now belongs to at least three triples. The apex triples with weights 1/(n−1) and all other triples with weights (n−2)/(2n−2) form a strictly positive fractional decomposition of the pairs. Yet the line triples pack at most one per line and the apex triples pack at most n/2 altogether. Thus

    2ν ≤ n(n−1)/6+n < n²/4.

Any odd cover induces a two-coloring by its spoke purchases as above. Color o with the convention making every purchased spoke monochromatic. The solution must consist of exactly all monochromatic pairs, hence costs at least n²/4 by balancing the two classes. The same bound holds even if no line triple has a parity condition. Consequently full support of an optimal fractional matching is insufficient. This example is not asserted to be the triangle family of a graph. It is not critical and does not refute the target. Its resemblance to earlier K₄-block/apex tests is intentional after checking previous direction records.
