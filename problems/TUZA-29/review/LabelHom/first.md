# Independent statement-first assessment

14 December 2026. Before consulting B/labelhom/proof.md I read the claim and the permitted B/colorcomplex/facet.md. The claim looks true. Here is an independent construction, including the argument for every minimum cover. I use the incidence lift, triangle classification and auxiliary graph from the permitted input.

The earlier facet alone need not yield a cycle. To get one I arrange a red partition with two chosen labels on every part. The all-X facet is maximal because certain helper blocks must consume every available helper P side, even when their X assignments move.

Choose small fixed δ with 5δ<ε and δ<1/10. Use n large and r=ceil(δn). Take the same high-girth incidence cover with mn regular blocks, no terminal blocks, sharing a common set of n block indices around every center via projection. Name the red sides X=ab, P=ac, Q=bc. Partition some indices into disjoint H,V,Z,W of sizes r,2r,r,r.

Recall the input graph D with relation J on N points and at most ceil(δN) donor indices. On active spokes put D, and join active spokes to donor spokes by J. In this local graph all active spokes form the unique minimum vertex cover. Indeed omitting a nonempty independent set I forces strictly more than |I| donors. Padding with unused donors is harmless.

Prescribe these separate graphs on spokes.

* At A use all X active and P_H donors.
* At B join each Q_H to two separate Q_V donors by disjoint two-leaf stars. Also use Q outside H,V,Z active with Q_Z donors.
* At C use P outside H,W active with P_W donors.

At A one needs to choose the index h_j of each donor P in H to avoid collisions, then choose the remaining index sets. In the probabilistic input we can require maximum degree ≤n^(1/2) in D and at most n^(1/4) active neighbors per donor. Both hold with high probability already before deleting edges by binomial tails and a union bound (four choices per active index, edge probability n^(-3/4)). Greedily choose distinct h_j avoiding the active neighbors S_j of donor j and their D-neighbors. Also exclude S_k whenever k was assigned earlier and h_k belongs to S_j. Besides used positions this excludes at most n^(1/4)(1+n^(1/2))+n^(1/2)=o(n) positions. This prevents a same-block pair, a duplicate D pair and reciprocal uses of a block pair. At B,C distinct donor and active sets already ensure this. All prescribed graphs are triangle-free, so the permitted triangle classification applies. In particular there is no four-clique.

All spoke resources in these local graphs are disjoint between graphs. The union of their active sides (including the star centers) covers every red triangle, since all X are active. It is the unique minimum cover even allowing chords. Indeed one may replace each chosen chord by an endpoint spoke, and if any particular active side were missing one could choose the replacements avoiding that side, contradicting the local lower bounds and uniqueness for red covers. Thus the cost is m(3n−5r). Every block has X and at least one of P,Q purchased. Sections of a d-fold blow-up show the unique minimum lifts to its full fibers and has cost d²m(3n−5r).

Put p=d²mn. All X labels are realizable using the red triangles with indices summing to zero mod d. In any realization of them a chord page on two X cannot be used. Each assignment to an X_H must use exactly one P_H, whether on a red or a chord page. The counts agree, so every P_H is occupied. Hence every X outside H must use a red triangle. This saturates all other red sides except possibly Q_H. These free sides cannot support an extra triangle since their only nonred pages involve Q_V, already saturated. Thus all X form a facet.

In each triangle of the red partition take its X and one other purchased side. The join of these p pairs is contained in the complex, using this fixed partition to realize any transversal. Expand the product of ordered differences of the two vertices in each pair as an oriented (p−1)-chain. Its boundary cancels in pairs and its all-X coefficient is 1. A boundary cannot have such a coefficient because all X form a facet. This works over every field, including characteristic two. The ratio is 3−5r/n>3−ε for sufficiently large n.

Finally each local minimum vertex cover has a system of distinct later neighbors by the Hall argument in the permitted input. Its paths give a forest of representative pages whose edges lift by matchings in the d-fold graph. Bipartition gives the requested two-coloring for the unique optimum.

Scope is negative for the proposed unrestricted homology lower bound. Even a unique minimum cover in these examples admits a two-coloring. This argument gives neither a Tuza counterexample nor a general proof. Restricting a proof strategy to a narrower class, for example critical graphs, would require a separate obstruction.
