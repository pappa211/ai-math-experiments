# Edge density after single-unit shifts

TUZA-29. Ordinary argument, 14 Dec 2026.

For finite simple graphs, write h for maximum edge-disjoint triangle packing size, τ for minimum triangle edge cover size, m for edge count and μ for maximum ordinary matching size. Call triangles connected when their graph under edge-sharing is connected.

**Proposition.** For every integer k at least three there are graphs of arbitrarily large order satisfying all the following.

* Triangles are connected. Every vertex has degree at least 4k. Each edge belongs to exactly three or six triangles.
* Every triangle has all three edges in some minimum cover, and belongs to some maximum packing.
* For any two edges, a maximum packing avoids both. Raising the capacity of any edge by one raises the integral packing number by one.
* Nevertheless m > 4h + μ. These examples satisfy Tuza strictly.

Start from a connected simple triangle-free 10-regular graph on N vertices, for example two copies of the cyclic group of order N/2≥10 with edges from left i to right i+j for 0≤j≤9. Put a disjoint core five-clique at each vertex. Assign its ten edges bijectively to the ten incident graph edges. For each edge of the regular graph, take its two assigned core edges as opposite edges of an auxiliary five-clique, completed with a separate new point. These are all graph edges. Distinct auxiliaries share no edge. The auxiliaries partition the edge set, which has m=50N edges.

Every triangle belongs to exactly one core or one auxiliary. A triangle through a new point lies in its own auxiliary. A triangle on three distinct cores would give a triangle of the regular graph. A triangle touching two cores uses only the four endpoints of their two assigned edges since only those pairs have cross-edges. This proves the assertion. It also proves the edge multiplicities. Triangle connectivity follows from connectivity of the regular graph and the shared core edges.

Inside a five-clique there are at most two edge-disjoint triangles. Indeed a packing of three would leave a single edge, in conflict with even degrees. Two are possible, and may be chosen to avoid any two specified edges. Place those edges on a four-cycle and take the two triangles on the diagonals using the fifth vertex. Conversely the maximum packings have this form. At least four edges are needed to cover the ten triangles, by counting three triangles per edge. A triangle plus the opposite edge attains four and such a choice can include any two opposite edges.

It follows that h≤2(N+5N)=12N. A packing of size 12N is obtained by taking two triangles in each core and two in each auxiliary that avoid its assigned core edges. The auxiliary cliques alone force τ≥20N. In each auxiliary buy four edges including both assigned core edges, giving equality by buying every core edge. Thus each core triangle can be purchased in its entirety. To buy any one auxiliary triangle together, change just its own auxiliary cover to include it. Each core loses at most one purchase, so remains covered.

More generally pick a packing of two triangles in each of at most two specified auxiliary cliques. In each core avoid the assigned edges of those specified auxiliaries, at most two. Take two triangles in every remaining auxiliary avoiding both assigned edges. This yields a maximum extending the choices. It permits avoiding any two prescribed edges by first making choices in just their auxiliaries. It also extends any one auxiliary triangle, and the first packing construction extends any one core triangle. To see the capacity increment claim, on any triangle e,f,g choose a maximum avoiding f,g and append that triangle after raising the capacity of e. Removing one triangle using the extra unit gives the reverse bound.

To reduce the matching size, identify vertices at current graph distance at least four (infinite distance allowed). Each identification preserves all edge and triangle incidences, since neither a common neighbor nor an edge between the two neighborhoods exists. Initially there are 10N vertices of degree between 4 and 16. Here is a two-stage prescription for forming the classes.

1. First merge two distant classes of size <k as long as possible.
2. At that point any remaining small classes are all within distance three of one another, hence bounded in number by 1+32k+(32k)²+(32k)³ since the current maximum degree is <32k. Merge each such class with a distant completed class.

In stage 2 allow a completed class to be used only once and use the larger cap 3k, replacing the distance bound by 1+48k+(48k)²+(48k)³. Enough completed classes exist since there are at least 10N/(3k) classes throughout and N may be arbitrarily large given k. Now the minimum degree is at least 4k and μ ≤ 5N/k < 2N = m−4h.

**Limitation.** Two arbitrary edge-disjoint prescribed triangles need not extend together. Take an assigned edge e of an auxiliary clique, a core triangle on e and the auxiliary triangle on the other three points. Completing the latter to a two-packing needs e, which is already used. Thus the combined hypothesis of pair extension remains open under this test.

## What survives after asking for pair extension

Let a contact of an embedded clique be an edge used by a triangle outside that clique.

1. If every triangle can be purchased in its entirety by a minimum cover, then the noncontacts of each four-clique form a matching. Indeed two incident noncontacts lie in a clique triangle. In an optimum buying that whole triangle, replace its three edges by two opposite clique edges including the remaining edge of the triangle. These suffice for all internal triangles and retain every purchase on which an exterior triangle could have relied. This is strictly cheaper.
2. If every two edge-disjoint triangles extend to a common maximum packing, then the contacts of any five-clique are empty or fail to fit in a four-cycle. Suppose instead the contacts are nonempty and fit. Let r be the maximum packing size among triangles other than those wholly in this clique. We can attain r+2 by the diagonal construction above, since its two triangles avoid all contacts. On a contact e choose an exterior triangle using it and prescribe also the clique triangle on the other three points. These are edge-disjoint, but attaining r+2 needs a second clique triangle and this necessarily uses e.
3. Consequently, if the complete list of triangles partitions into the internal lists of several five-cliques, with connected triangles under edge sharing and at least two cliques, then pair extension requires the packing number to be strictly less than twice the number of cliques. Indeed any contact in any of the cliques gives the same conflicting prescription, leaving room for at most one clique triangle there.

None of these observations estimates the true packing number in the nonadditive case.
