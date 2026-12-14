# Two integral layers when red representatives are allowed

For the graphs of [DirectFresh7](../../proof/DirectFresh7/obstruction.md), including the [mixed variant](../../proof/DirectFresh7/mixed.md), take k a sufficiently large power of two, with b,d,r fixed. There are two edge-disjoint triangle packings in the sense of two layers, each internally edge-disjoint, with overlaps across layers allowed. Every purchase can be assigned to a distinct slot in these packings so that it is an edge of its assigned triangle. Some assigned triangles are red.

Only the following structural hypotheses are needed. Each shore has at most db missing neighbors per vertex. Each block has all its high edges. The matching purchases form the prescribed bipartite system. Each matching purchase has b≥2 candidate triangles at its source. A high edge is designated at most twice and a low edge occurs in just one triangle.

## Choosing the interblock triangles

Orient the index graph from the source part to the sink part. At each source block, choose a distinct high edge for each outgoing matching purchase from among its b designated high edges there. Hall's condition holds because any t purchases have bt incidences and each high edge occurs at most twice. The resulting matching triangles all go in layer 1. Their low edges are distinct and they use no internal sink edge. In each block and for each x in its X shore write F_x for the set of y in the Y shore for which xy is used this way. Then |F_x|≤r, also at sinks where the sets are empty.

## Reserving colors for red triangles

In either shore of each block label its k vertices by binary vectors. Color the complete graph on the shore by the nonzero sums of endpoint labels. This is proper. Reserve the k/32 colors whose first five bits are 10000. Divide the shore into eight groups by the first three bits, paired by toggling the first bit. Every purchase with reserved color joins the two groups of one pair. There are four group pairs. Fix a cyclic ordering of them and choose one group of each pair as its first group.

For every reserved purchase uv in a given group pair take a red triangle uvw with w in the first group of the next pair. Choose these greedily to form a packing. The candidate set has size k/8. Missing adjacencies to u or v forbid at most 2db vertices. Each endpoint occurs in at most k/32 reserved purchases, so earlier choices for the same pair forbid at most 2k/32 more. This leaves a choice for large k. Across different pairs the supporting edges join different unordered pairs of group pairs, since the cyclic order has length four. No supporting edge is itself reserved. Thus all these red triangles in a shore are edge-disjoint.

Put the X red triangles in layer 2 and the Y red triangles in layer 1. The remaining X purchases will be represented privately in layer 1 with centers in Y. The remaining Y purchases will be represented privately in layer 2 with centers in X. This separates all internal support edges from private representatives using the same purchase in the other layer.

## Coloring the private representatives

A proper coloring of the remaining Y purchases by centers in X gives a packing of their private triangles in layer 2. Just use the sum coloring with an arbitrary injection of its nonreserved colors into X. Nothing else in layer 2 uses high edges.

For the remaining X purchases we need a proper coloring by centers in Y avoiding F_x at each vertex x. Use a uniform random injection of the nonreserved nonzero colors into Y. At each x at most r incident edges have a color in F_x. For a fixed set of t incident edges xz, their original colors are distinct, so the probability that each new color belongs to the corresponding F_z is at most r^t/(k)_t, with (k)_t the falling factorial. The probability of at least t such failures at x is at most r^t/t! by the union bound. Take t=ceil(√k). Then k r^t/t! tends to zero, so some injection has fewer than t failures of this second type at every x.

Uncolor every edge violating an endpoint constraint. The graph of uncolored edges has maximum degree at most r+t. At least k/32 colors in Y were unused by the injection. Greedily recolor the uncolored edges using only those spare colors, avoiding the two forbidden sets and all already used spare colors at either endpoint. At most 2r+2(r+t) options are excluded, fewer than k/32 for large k. This gives the required coloring. Its triangles avoid every chosen matching triangle in layer 1.

Every purchase has now been assigned exactly once. In either layer all triangle edges are distinct, as the red triangles use only intra-shore edges on the shore opposite that layer's private purchases. Replacing each assigned triangle with a cyclic Latin-square packing in the clone blow-up assigns all lifted copies of its label exactly once and preserves both layers.

This restricted positive result concerns these particular examples. It does not prove that such an integral assignment is possible in general. In contrast, the negative result of the original construction rules out even fractional assignments if no assigned triangle may be red.
