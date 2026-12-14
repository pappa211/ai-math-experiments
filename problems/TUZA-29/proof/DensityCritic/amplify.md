# Reducing the physical density test to a single seed

TUZA-29 • 14 December 2026 • ordinary argument, pending review

The target of this reduction is the proposed implication involving density and private alternatives. It gives no seed by itself and no disproof of the triangle covering inequality.

Call two edge-disjoint triangles compatible. Use the following packing requirements.

* Every pair of compatible triangles extends to a maximum packing.
* Every two edges can be avoided simultaneously by a maximum packing.
* Each triangle extends individually to a maximum.

Say an edge e is suitable if, whenever T is a triangle not containing e, some maximum contains T and avoids e. For a maximum packing P let b(P) count owners with no qualifying private alternative and r(P) those with at least two such alternatives. An alternative to owner T is qualifying when it is a triangle outside P with exactly one packed edge in total, on T, and the two vertices opposite that edge are nonadjacent in the graph.

**Proposition.** Suppose a finite simple graph J, with connected triangles under edge sharing and every edge in at least two triangles, satisfies the three packing requirements. Assume each triangle can be bought in its entirety in some minimum cover, and J has one suitable edge. Suppose

    d = |E(J)| − 4ν(J) ≥ 2,
    b(P) ≥ r(P) for every maximum P of J.

Then there are arbitrarily large finite simple graphs with these connectedness, multiplicity, packing and purchase properties satisfying

    |E(G)| > 4ν(G) + μ(G),       b(P) > r(P) for every maximum P of G,

where μ denotes the ordinary matching number. They can be chosen of arbitrarily high minimum degree. If J satisfies the covering inequality, all of these examples do as well.

## A connector

The ten-clique has packing number 13. The upper bound follows because unused edges have odd degrees at all ten vertices, hence number at least five. The following 13 triangles, taken from the first packing of B/critical/ten.cert, leave precisely 01,28,38,49,56,78.

    026 034 058 079 127 136 148 159 239 245 357 467 689

Permutations show that all three packing requirements hold and every edge is suitable. Indeed the packing contains both types of compatible pairs (disjoint and meeting at one vertex), its leave has both incident and disjoint pairs, and both types of compatible prescribed triangle and omitted edge occur, for instance triangle 026 and either 01 or 49.

Form a chain of L ten-cliques by identifying one edge between each two successive blocks. Use disjoint gluing edges at each interior block and no other identifications. There are 44L+1 edges. Each triangle belongs to a single block, since adding one block creates no edge from a fresh vertex to an old one outside the gluing edge's endpoints. The connector has packing number 13L, all three packing properties, and every edge is suitable.

Here is the gluing justification. For two graphs joined on one edge only, having those four properties, the packing numbers add by avoiding the shared edge on one side. Any two compatible commands, each prescribing a triangle or forbidding an edge, can be met simultaneously. If both commands concern one graph, perform both there and avoid the shared edge on the other side. A forbidden shared edge must of course be avoided in both graphs, using the second command where applicable. Otherwise there is one command on each side. At most one of these can prescribe use of the shared edge. On the other side, choose a maximum meeting its command and avoiding the shared edge. The result applies successively to the chain. All connector triangles belong to ten-cliques, but a private alternative could in principle come from a neighboring block. This possibility is addressed below.

## Seeds, costs and private alternatives

At each connector edge attach one copy of J on its suitable edge, all other vertices fresh. Every triangle is either in a seed or wholly in a connector block. The triangles of the resulting graph are connected under edge sharing, since every gluing edge is supported on both sides. The multiplicity condition also holds. The packing number is

    (44L+1)ν(J) + 13L.

Indeed a maximum on the connector extends using seed maxima avoiding their shared edges. No packing can exceed this sum. The two-edge avoidance and compatible pair properties hold as well. If both commands concern the connector, meet them there and avoid all shared edges on the seeds. If one or two seeds are involved, normally require the connector to avoid each affected attachment edge, then make the requested choices in those seeds. This uses at most two commands in the connector, counting also any connector command. A shared-edge avoidance command is imposed on both sides of that edge. The only possible conflict is when a prescribed connector triangle uses the affected attachment edge and the other command is in that seed. Suitability in the seed gives the required compatible triangle prescription, or the two-edge avoidance property gives an edge omission there. All unaffected seeds avoid their attachment edge. Individual triangle extension follows as well.

The purchase number is exactly (44L+1)τ(J), since the copies are edge-disjoint and exhaust all edges, and each may buy its attachment edge in an optimum. This buys every connector edge. Any connector triangle can consequently be purchased in its entirety. To buy any given seed triangle change just its seed cover, which loses at most one connector purchase. All connector triangles remain covered. This proves the purchase statements and the conditional assertion on the triangle covering inequality.

In every whole-graph maximum each block and each seed separately attains its own maximum. No private alternative crosses between two pieces. An alternative in another piece would be disjoint from the maximum within its own piece, because its only packed edge belonged to the original owner's piece. This contradicts maximality there. Adding a neighboring piece can disqualify alternatives but cannot create any new ones, and each owner's contribution to b−r is nonincreasing as the number of alternatives increases. Every connector owner contributes one since all opposite vertices within its own ten-clique are adjacent. Thus the global b−r is at least 13L.

## Matching and degree

The edge excess is

    |E| − 4ν = (44L+1)d − 52L ≥ 36L+2.

Before further identifications there are O(L) vertices, with maximum degree bounded by a constant D depending on J only. Delete any isolated vertices from J at the start. Now merge sufficiently distant vertices using the argument of proof/WeightedShift/density.md. For completeness, for fixed k merge two vertex classes of size below k whenever their current distance is at least four. Each merge preserves individual edges and triangles bijectively, since the merged classes have neither a common neighbor nor adjacent neighbors across the two classes. In particular any old qualifying alternative remains subject to the same adjacency test, or can only be lost by an added adjacency. No nonqualifying alternative becomes qualifying. At the end all remaining small classes lie within a ball of radius three, hence are bounded in number by 1+2kD+(2kD)^2+(2kD)^3. Merge each such class with a different distant class of size at least k. This is possible for large L, since at all times the class size is at most 3k, the maximum degree at most 3kD, and the number of classes grows linearly with L. Each vertex now has degree at least k and the number of remaining vertices is bounded by the initial vertex count divided by k. Fix k large enough to make half that bound below 36L for large L. This forces the required strict inequality with μ. Increasing k first permits any desired minimum degree.

No seed satisfying the premises is supplied.
