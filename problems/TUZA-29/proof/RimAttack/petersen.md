# A prescribed apex for which both numerical tests fail

TUZA-29 working note, 2026-12-14. See realization.md for the graph construction.

Use the Petersen graph J. It has 10 vertices, 15 edges and degree three. We prove

    min_Z (|Z|−2vc(Z)+vc(J−Z)) = 1.

Here Z runs over all edge subsets of J and vc is ordinary vertex cover. In particular the expression is always positive, despite every matching M and every linear forest F satisfying

    2|M|−2vc(M) = 0,     |F|−2vc(F) ≤ 0.

The forest bound holds by alternating edges on each path. Thus the profile from realization.md makes both the matching and linear forest inequalities fail at this prescribed apex. Adjoin x adjacent just to V(J) to form G. In fact ν(G)=ν(R), by removing the triangles at x from any packing, which frees their matching M in J and leaves a packing in R−M. Every realization satisfies τ(G)≤2ν(G), for instance by buying all rim edges and a minimum cover of R−J, at total cost H+wm−5. In the alternating K4-free wheel version H=50, m=15, ν(R)=80 and the prescribed numerical test asks for 161 against 160. The displayed ordinary cover costs only 90.

## Elementary Petersen facts

Use the standard two cycles on vertices i and i' respectively, with outer steps ±1, inner steps ±2 modulo 5, and spokes ii'. The girth is five. Indeed a cycle of length at most four would use two spokes with endpoints adjacent in both cycles, which is impossible. The set {0,2,3',4'} is independent, so vc(J)≤6.

Removing a perfect matching leaves a 2-factor, which must be two 5-cycles. A Hamiltonian cycle would use either two or four spokes. With two spokes the endpoints would have to be adjacent in both cycles, since each of the two paths remaining would span its cycle. With four spokes, let 00' be missing. Then the two edges 10 and 04 must be used and so must 2'0',0'3'. Since all other spokes are used, the required outer edge 23 and inner edge 1'4' complete two 5-cycles.

Deleting two vertices leaves a connected graph. Deleting three leaves a connected graph unless those three are the neighbors of an isolated remaining vertex, in which case the other six vertices are connected. To check this, a smallest component in a disconnection has at most four vertices in the first case, at most three in the second. For two through four vertices it is a tree by girth. Its boundary has k+2 edges for k vertices and at least k+1 distinct external neighbors, with a repeated neighbor possible only for the ends of a 4-vertex path. Thus only an isolated vertex is possible. Two isolated vertices after the deletions would have the same three neighbors and produce a 4-cycle.

## Cost inequality

Write c=vc(J−Z) and take a minimum cover C. All edges induced outside C belong to Z, so |Z|≥15−3c. Also

    2vc(Z)−|Z| ≤ number of nontrivial components of Z.

Indeed the edges of any connected graph can be paired at common endpoints with at most one unpaired edge. To see this, assign nontree edges to either endpoint, then work upward along a rooted spanning tree. At a nonroot vertex assign the parent edge to the vertex if needed to make its assignment count even, and to the parent otherwise. Pair assigned edges at every vertex. One endpoint per pair and one for the possible singleton give the bound.

Suppose 2vc(Z)−|Z|≥c. For c≤1 this is impossible by 2vc(Z)−|Z|≤12−(15−3c). For c=2 the connected graph outside C must lie in a single component of Z. Another nontrivial component requires an edge joining the two vertices of C, in which case at least ten edges outside C plus this edge belong to Z. Then 2vc(Z)−|Z|≤1. For c=3, if the graph outside C is connected there can be at most two nontrivial components of Z. Otherwise the six connected vertices lie in one component, and the four remaining vertices induce a star, again giving at most two.

For c≥4 there must be at least four nontrivial components. Five give a perfect matching, which leaves c=6, impossible. Four require each to contribute one, so no component has three vertices (a two-edge path contributes zero). The only possibilities are four independent edges or a 4-vertex path and three independent edges, since a 4-vertex star contributes less than one. In the latter case a perfect matching plus one extra edge leaves a 5-cycle and a 5-vertex path, with total cover number five, again impossible. In the former case c=4. The six vertices outside C must induce a matching with at least three edges by the degree count. Thus they induce exactly three such edges and C is independent, leaving no place for a fourth disjoint edge.

This contradiction proves strict positivity. To attain one, take Z to be the five spokes, leaving two 5-cycles.

## Larger independent example

The coordinator suggested replacing each vertex of a 5-cycle by a group of t independent twins. For any U a uniform independent choice of one vertex from each group gives

    |U|/t − |E(J[U])|/t² ≤ 2,

by taking expectations of the same induced-vertex count minus edge count in the 5-cycle. Taking U to be the complement of a minimum vertex cover of J−Z gives vc(J−Z)≥3t−|Z|/t and vc(J)=3t. For any graph Z on n vertices, a uniform random ordering gives an independent set of expected size ∑ 1/(1+d_v) by taking vertices preceding all neighbors. Since 1/(1+d)≥3/4−d/4 for nonnegative integral d, this implies 2vc(Z)−|Z|≤n/2. Also 2vc(Z)−|Z|≤6t−|Z|. Failure of strict positivity would therefore require simultaneously

    t²/2 ≤ |Z| ≤ 3t²/(t−1).

For t≥8 the interval is empty, and at t=7 the point is nonintegral. This verifies the proposed t≥21 with room to spare.
