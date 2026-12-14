# Graph split criterion, 14 December 2026

Ordinary work, awaiting independent review. No unrestricted Tuza conclusion.

* [cuts.md](cuts.md) gives the sufficient induction and a probabilistic obstruction for general triple families. The obstruction uses cones over complete links with all leaf triangles omitted. It does not work for full graph triangle families.
* [averaging.md](averaging.md) gives a quantified equivalence for the full graph version. Every graph has a useful cut if and only if the expected score is nonpositive on every graph under independent fair vertex signs. A graph with positive expectation would defeat this particular induction by amplification through many pair-disjoint blocks. The converse uses no restriction to connected triangle systems. The expectation question remains open.
* [projection.md](projection.md) isolates the repeated-color geometry, the unshared-color case and a graph obstruction to a prescribed-cut matching remedy.

## Packing with a set of forbidden colors

For one cut, let I be its internal edges, W its crossing edges, and L the graph of split rows on W with colors in I. Let R be any subset of I. Write L[R] for the edges of colors in R, a for ordinary vertex cover number in this graph, and b for maximum rainbow matching size in L[I−R]. Then

    d = min_R ( |I| − |R| + a − 2b ).

Indeed one can buy all internal edges outside R, a crossing vertex cover of L[R], and pack any rainbow matching avoiding R. Conversely any feasible pair of cover and packing paying all selected bases determines R as the internal edges it does not buy. This also handles inactive internal edges. Equivalently the identity is

    d = |I| − |W| + min_R ( |W| − 2b − (|R|−a) ).

Thus a saving from dropping colors pays for unmatched crossing edges only if the packing can be arranged to avoid those colors. This gives a quantitative alternative to merely comparing the number of available crossing and internal edges.

## Independent tips on a triangle-free graph

Let G be an independent set of tips joined to every vertex of a triangle-free graph Q. For any prescribed cut write A,B for the classes of Q and U,V for the tips on the A and B sides respectively. All triangles have a unique tip. For S contained in A let R consist of the |U||S| internal edges from U to S. Their split triangles all use a crossing edge of Q from S to B. Denote this last set of edges by D. Thus a≤|D| for these choices. In particular low crossing degrees at S allow a positive saving |U||S|−|D|.

Here is an exact test for arranging the required packing. For each edge of Q between A and B, choose U or V or leave it unused. Forbid the choice U on D. For each edge of Q inside A choose V or leave it unused, and for each edge inside B choose U or leave it unused. On the edges assigned to U require a proper edge coloring by the tips in U, and likewise for V. Each such edge with its chosen tip forms a split triangle. They pack because the leaf edges are distinct and proper coloring prevents repeating a tip spoke. They avoid R. In reverse a split packing avoiding R specifies exactly this data. Consequently b is the largest total number of edges so assigned and colored. A prescribed orientation alone does not suffice, since the two coloring constraints are essential.

This test pinpoints a limitation of a candidate obstruction. Take Q regular of degree d₀ with d₀ independent tips. A fair cut gives each leaf an expected d₀/2 neighbors across Q. Fluctuations below |U| for vertices on the A side yield exactly the potential saving above, provided crossing Q edges at those vertices can be assigned to V instead. Counting only the shortage of fully matched tips misses this option. No general bound on the matching loss or on the expectation follows here.

## Diagnostics

The C++17 source cutscan.cpp takes lines of the form n mask produced by inputs.py. The mask bit i(i−1)/2+j represents edge ij for i>j with vertices starting at zero. The file atlas.log uses the atlas mode after discarding unsupported edges and filtering for ordinary connectedness. Its third field is the sum over one cut per complementary pair. All recorded sums are nonpositive. This is exploratory evidence with possible repeated reduced graphs, no independent replay and no finite reduction. The larger nine-point trial timed out without results. The scripts clone.py, subgraph.py and cones.py concern possible monotonicities and the private-color projection and are exploratory only.
