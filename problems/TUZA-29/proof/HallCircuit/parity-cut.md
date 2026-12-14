# Two triangle-free choices using the same partial selection

Draft, 2026-12-14. This direction is independent of the Hall argument. The hypotheses are verifiable for a specified packing. They have not been established universally.

## A quantitative result

Let P be a packing of k≥1 triangles in a graph G. Write B for its 3k edges and F for the graph edges outside B. Assume every triangle uses **at least two** sides of B. On the vertex set B draw an ordinary graph L, joining two sides when together with an edge in F they form a triangle.

Suppose L is bipartite and admits a choice of one color class per component whose union A contains no graph triangle in G. Isolated vertices are allowed. Then

    τ(G) ≤ 2k − ceil((sqrt(1+9k)−1)/9).

In particular the result holds if F is bipartite. For a vertex bipartition across which every edge in F crosses, use as A all crossing edges of B. A triangle containing just one F side has precisely one crossing B side, so the required assignment exists. More generally a binary assignment on the edges of G which is even on every graph triangle and equal to one on F suffices, using the B edges assigned one. The statement about L relaxes the parity condition on the triangles wholly inside B.

The bound is in terms of the given packing, with no maximum assumption. Both covers in the proof are supported on B.

## Two choices

For the moment let A be as in the result and a=|A|. The graph with edges F∪A is triangle-free. A second triangle-free choice is F together with the edges of a largest cut on B∖A. The cut excludes triangles wholly in B∖A, and the condition on L excludes a triangle with one edge in F. Thus for ρ=2k−τ(G),

    ρ ≥ a−k,        2ρ ≥ k−a+E,

where E is twice the size of the latter cut minus the number m=3k−a of edges on which the cut was taken.

For completeness any simple graph with m edges has

    E ≥ (sqrt(8m+1)−1)/4,     or equivalently     m ≤ 2E²+E.

If m>0, let χ be its chromatic number. A vertex-minimal induced subgraph requiring χ colors has minimum degree at least χ−1 and at least χ vertices, whence χ(χ−1)≤2m. Randomly split the χ color classes into groups as equal as possible. Every edge crosses with probability at least 1/2+1/(2χ), giving E≥m/χ and the stated bound. The zero case is immediate.

Adding the two inequalities for ρ gives 3ρ≥E≥0. Also m≥2k−ρ. Hence

    2k−ρ ≤ 2E²+E ≤ 18ρ²+3ρ,     k ≤ 9ρ²+2ρ.

This proves the result, including the integer rounding.

## Defects in the choices

Drop all assumptions except the given packing. Take any A⊆B and D⊆F with A∪D triangle-free. Set a=|A| and u=|F∖D|. Suppose Z⊆E(G)∖(A∪D), of size z, hits every triangle touching D but avoiding A. A second triangle-free choice consists of D plus a largest cut in the graph with edges outside A∪D∪Z. As above, writing m=3k−a+u−z and E for its cut excess,

    ρ ≥ a−k−u,        2ρ ≥ k−a−u−z+E,
    3ρ+2u+z ≥ E,      2k−ρ−z ≤ m ≤ 2E²+E.

In particular if τ(G)>2k, then necessarily

    a ≤ k+u−1,        2u+z ≥ 3,
    2k+1−z ≤ 2(2u+z−3)²+(2u+z−3).

These tests hold for every choice. In the special case of an even binary assignment on every triangle of G, use A and D consisting of the ones on B and F respectively. One may take Z to be the set of third sides of triangles with two sides in D, since a triangle through D and avoiding A has to have two sides in D. If every triangle uses at least two sides of B then z=0. Hence a strict failure with such a packing requires

    u ≥ ceil((11+sqrt(16k+9))/8)

for **every** even assignment. In particular that many F edges must be removed to make F bipartite. This lower bound follows by solving 2k+1≤2(2u−3)²+(2u−3) on the range 2u−3≥0.

## Why the hypothesis about the projected graph is extra

For n≥5 odd, take a cycle on n vertices, attach a distinct leaf to each cycle vertex and add an apex adjacent to all 2n vertices. Every triangle contains the apex, so the n triangles over the leaf edges give a maximum packing. The free edges are exactly the odd cycle. All triangles meet the packing on at least two sides, but L contains the odd cycle on the spokes from the apex to its cycle vertices. This is a limitation of the bipartite condition. The example satisfies the inequality, as the n spokes to the cycle vertices cover everything. The small-defect version also applies, deleting a single F edge for a bipartition.
