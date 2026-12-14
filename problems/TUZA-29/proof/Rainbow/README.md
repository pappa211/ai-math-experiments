# Free colors in a true maximum

Private, ordinary arguments. The original conjecture remains open. In a graph write W for the union of the edges of a maximum triangle packing P of size k, and U for the unused edges. Suppose that there are no private pages, meaning no triangle with one edge in W. Since U contains no triangle, the triangle system then consists of Q, the triangles on W, and H, the triangles projecting to pairs in W with colors in U. Two sides of a triangle determine its third, and each color class is a matching. H is triangle-free as an ordinary graph. Indeed, three pairwise adjacent W sides form a star or a triangle. The first option requires a U triangle, the second a W third side. Every rainbow matching projects to a pseudoforest on P. If some subset has more pairs than owners touched, exchange just those owners. A triangle using two sides of a single owner would have to equal that owner.

## A failed simultaneous price rule

For a rainbow matching M put B = W minus its endpoints. Write Q[B] for the triangles on B. The inequality

    τ(G) ≤ 2|M| + τ(Q[B])

for some M would suffice by induction when H is nonempty. Indeed M plus a packing among Q[B] is legal. When H is empty the ordinary cut on W already gives τ≤3k/2. The price rule holds if M is also a maximal uncolored matching, but can fail even with a single color and no private pages.

Take four points X and three points A. Let W consist of the complete graph on X and all edges between X and A. Partition W into six triangles using the three perfect matchings on X, one matching per point of A, coning its two edges at that point. Add just one edge ab inside A. The resulting G has nineteen edges and therefore true packing number six. The only free color is ab. Mantel on seven vertices gives τ(G)≥7 and τ(W)≥6. Both lower bounds are attained by leaving the twelve edges of the cut A against X. Every nonempty M selects just one tip x in X. The remaining W sides number sixteen and contain all twelve edges of the cut of A together with x against the other three points. Thus τ(Q[B])=4 by Mantel. The proposed right side is six whether or not M is empty. This does not challenge Tuza. The failure is in demanding every use of the projection pay its exact residual cover price.

The short exploratory command `python3 proof/Rainbow/onecolor.py 5 7` finds this witness up to renaming. Its sampling gives suggestions, with the complete calculation above independent of code. The unrelated script eta.py was used to inspect small matching complexes. No claim about connectivity is used.

## A criterion for strict minima, including the mixed W triangles

In any ordinary edge-minimal strict failure, let U be *any* set of edges such that no triangle has two or more of them. Let W be its complement. Form H as above. Every nonempty rainbow matching M has a color used in M with a projected edge both of whose endpoints are outside the endpoints of M.

Otherwise delete the 2|M| endpoints. Every surviving triangle avoids these endpoints and all colors of M. Thus any residual packing appends to M. The claimed failure is impossible by extending a proper-subgraph cover with the deleted endpoints. There is no assumption here about triangles contained in W. Nor does W have to come from a maximum for this criterion. An isolated edge in a hypothetical strict minimum can be discarded as usual.

For two-page colors there is a useful reformulation. Restrict attention to colors occurring exactly twice and let λ exchange their two projected edges. In the directed graph on projected edges put a directed arc from e to f for different colors if λ(e) touches f. Then in a strict minimum the restriction to any rainbow matching is a directed acyclic graph. Indeed a directed cycle there gives a smaller rainbow matching violating the criterion. Conversely, if a nonempty rainbow matching violates the criterion, every edge of its restriction has a successor, hence a directed cycle exists there. An unqualified directed cycle need not be a rainbow matching. The four-clique with both opposite free edges is the familiar obstruction.

If one can choose disjoint pages for all colors in a nonempty palette of two-page colors, some chosen page is isolated among all projected edges of that palette. A source in the directed restriction has no contact with any unchosen page, and none of the other chosen pages touch it. Deleting its color and repeating gives a peeling order. This deduction needs a simultaneous rainbow choice. Its existence cannot simply be taken for granted.

A basic check on that criterion is a star palette at x. For any independent set Y in the link at x, the colors xy for y in Y have pairwise disjoint opposite sides yz at different y. A nonempty subset S of Y with at most |S| link neighbors gives a violation by taking a minimal such S and matching it onto its neighborhood using Hall. This recovers the known link expansion in ../Topology/partial.md. In particular for the colors of degree two in such a star palette at x the pairs of tips on the other link vertices form a forest, counting parallel pairs as cycles.

Exploratory script cycles.py tests abstract projections consisting of one or two ordinary cycles, with each color used twice and distinct pages of a color at distance at least three along each cycle. It recursively pairs the edges of the cycles into colors and rejects partial assignments already admitting a directed cycle on a rainbow matching. No surviving assignment appeared through eighteen vertices in the displayed range. The command `python3 proof/Rainbow/cycles.py` continues to larger orders and may time out. This is neither a finite reduction nor a geometric realization test.

## Limitation

The criterion does not force a nonempty successful matching even in the absence of private pages relative to a true maximum. For X split into three independent sets of size two, let W be the complete tripartite graph and U the three missing pair edges, yielding G equal to K6. Parity on binary indices decomposes W into four triangles. A packing uses only even degree at each point, hence at most twelve total edges, making this a true maximum. H consists of three four-cycles of projected edges, one per pair of parts. Opposite edges have the same color. A rainbow matching takes at most one edge in each four-cycle, and the opposite page always misses its endpoints. G has τ=6 by Mantel and the balanced cut. The price criterion must use more of minimality or actual slack. There is no deduction here of a general cover or of the nonexistence of strict minima.

## A single unfinished color forces a nested chain of equalities

Use the same arbitrary palette in an ordinary edge-minimal strict failure G of rank k. For a rainbow matching M of positive size m let A be its 2m endpoints, and let C be the set of its colors still used by some triangle of R=G−A. The criterion above gives |C|≥1. Write t=k−m. Then

    2t+1 ≤ τ(R) ≤ 2ν(R),     t+1 ≤ ν(R) ≤ t+|C|.

Indeed every packing of R loses at most |C| rows when the colors of M are forbidden and then appends to M. The cover bound follows by restoring A. Every packing of size t+j in R uses at least j members with colors of C.

If C={c}, the pair c is compulsory in R and

    ν(R)=t+1,     τ(R)=2t+1,     ν(R−c)=t,     τ(R−c)=2t.

The final pair of equalities follows by restoring c and using the rank cap after forbidding all colors of M. Restoring c also gives the matching upper bound on τ(R). Whenever a single edge f of R meets all surviving c-pages, the same equalities hold replacing R−c by R−f, since R−f also allows appending M. Thus if c has one surviving page, all three of its sides are compulsory and deleting any one leaves a tight graph. Each optimal cover of R−c combined with A and c is an optimal cover of G. Indeed edge-minimality gives τ(G)=2k+1 by deleting just one edge and restoring it.

For the directed graph on two-page colors, take any rainbow matching M, a sink e₀ in its directed restriction, and a set D of vertices of that restriction all reaching e₀ by paths inside D. Every nonempty subset F of D containing e₀ and still having this path property gives the preceding single-color equality, with the *same* c, the color of e₀. The mate of e₀ survives since it avoids all matching endpoints, while each other mate touches a successor. In particular, along an ordering by distance to e₀ inside D, the graphs obtained by deleting c and all endpoint pairs in successive initial segments are nested tight graphs. Each step drops rank by exactly one and cover cost by exactly two. Any one optimal cover at the end lifts by the successive endpoint pairs through the whole chain. The same statement applies with c replaced throughout by either leg of its unique surviving mate.

This last statement uses genuine strict minimality. It requires no canonical classification in the tight children, and does not implicitly transfer to the combined family minimum. The obstacle is that nested tight graphs can exist, and the directed restrictions can be short or empty for higher color multiplicities. No proof rules out their simultaneous appearance over all choices of rainbow matching.

## No palette required, and a forest for arbitrary packing supports

Here is a stronger deduction for strict minima. Let M be *any* packing in the ordinary edge-minimal strict failure G. Call a physical graph edge low if it lies in precisely two triangles in G. Form a directed bipartite graph on the members of M and the external triangles (all graph triangles outside M). Put an arc from each external triangle to every member with which it shares an edge. Put a reverse arc exactly when the shared edge is low.

**Claim.** There is no simple directed cycle of length at least four. In particular the undirected bipartite graph retaining only the low contacts is a forest.

Indeed write a cycle as P₁,T₁,P₂,T₂,…,Pᵣ,Tᵣ,P₁. Mark in each Pᵢ the low edge shared with Tᵢ. Its only two pages are Pᵢ and Tᵢ. The side of Pᵢ₊₁ shared with Tᵢ is not its mark, since the other page of that mark would then be both Tᵢ and Tᵢ₊₁. Delete the two unmarked sides of each selected Pᵢ. No surviving triangle can contain any selected mark. Every residual packing appends to the r selected members, and restoring 2r purchases to a proper-subgraph cover contradicts the strict failure.

In particular the following deletion process empties either side of this directed graph. Remove any packed member with at most one outward low contact left, or any external triangle with at most one remaining contact of any kind, and repeat. Any nonempty remainder with neither choice would permit an infinite directed walk without an immediate reversal. Its first repeated vertex would give the forbidden simple cycle. Thus if a maximum has no private pages, at least one packed member has at most one low edge. Indeed initially every external triangle touches two or more packed members. More generally on any nonempty subset of owners there is one owner with at most one low edge whose other page also touches another member of that subset.

There cannot be an injection from *all* owners of a no-private maximum to their external low contacts. Given such an injection, follow the chosen contact at each owner and then any different owner touched by that contact. The owner cycle yields a forbidden simple directed cycle since the chosen contacts are distinct.

One may also mark an arbitrary low side per member of any subpacking, with no palette restriction. Put an arc from i to j when the other page of the mark at i hits an unmarked side at j. A directed cycle is impossible by the same marking argument, including if some other pages coincide. The single-sink tight chain above works unchanged for these marks. In the proof, define C using all selected marks still lying in a surviving triangle. Removing all marks of C from any residual packing costs at most |C| rows and suffices for appending. A mate of a sink survives every prefix containing the sink and a removed nonsink's mate is destroyed by that nonsink's selected successor.

These are requirements on arbitrary packing supports in an ordinary strict minimum. They do not apply directly to the combined equality minimum. The fundamental remaining case has many high-multiplicity sides, against which the single other page is unavailable.
