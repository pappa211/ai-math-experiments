# Decomposing two-side contacts and covering mixed triangles

These are ordinary arguments for restricted cases. No full Tuza proof is claimed. A triangle packing uses disjoint **edges**, so different owners may share a vertex.

## Splitting lemma and its price

Suppose a loopless multigraph L on n vertices in c connected components has a label at each end of each edge, drawn from at most three labels per vertex. A proper cycle means a simple cycle, possibly two parallel edges, on which the two incidences at each vertex have different labels. If L has no proper cycle, one can choose at most n−c pairs (vertex, label) so that every edge has a chosen end with its actual label.

This follows immediately from [Di Guardia, Laurent, Tortora de Falco and Vaux Auclair, Theorem 16, Local Yeo](https://drops.dagstuhl.de/storage/00lipics/lipics-vol337-fscd2025/LIPIcs.FSCD.2025.16/LIPIcs.FSCD.2025.16.pdf#page=13). In each nontrivial connected component take a splitting vertex v. For each component after deleting v, all edges from v into it use one label at v. Pay this one there and recurse. Every vertex except the root contributes one unit as a child in the resulting rooted tree, counting each component's tree separately. The cited theorem works even for more than three labels.

Here is a self-contained verification for the three-label case, via [Kotzig's theorem](https://arxiv.org/abs/1402.0949) and a matching construction. For each incident label i at v introduce a matched pair a(v,i), b(v,i). Join the b vertices of each v in a clique. For each edge of L add an edge between its two indicated a vertices. An alternating simple cycle in this auxiliary multigraph has to pass through each visited owner using an internal b-clique edge flanked by two matched edges. It cannot visit an owner twice since that would require at least four labels. Its projection is a proper cycle of L. Hence the displayed perfect matching is unique, since another one would differ along an alternating cycle.

For completeness, every nonempty loopless multigraph with unique perfect matching has a matched bridge. Otherwise use a smallest counterexample. Take a longest simple path starting and ending with matching edges. Its initial vertex v₀ has another incident edge, as its matching edge is not a bridge. This extra edge can go only to a vertex of the path since otherwise the path extends by one more matched pair. Its endpoint has even index j≥2, as an odd index gives an alternating even cycle, including length two. Contract the odd cycle v₀,…,vⱼ,v₀, discarding loops but preserving parallel edges. The matching outside the cycle and the matching edge leaving vⱼ induce a perfect matching. Every perfect matching of the contraction lifts, since deleting any vertex of this odd cycle allows the remaining vertices to be matched along the cycle. Hence the induced perfect matching is unique. Contraction cannot create a bridge among surviving nonloop edges since any alternative path avoiding one of them projects to a walk avoiding it. This contradicts minimality.

Return to a connected L with at least two vertices. Take a matched bridge a(v,i)b(v,i). All gadgets other than v's stay internally connected on deleting this bridge. Assign v to the b side. The a side has at least one other owner since label i was incident, and the only edges of L crossing this partition use label i at v. Pay this label and recurse inside the two smaller parts. The cost is at most 1+(n₁−1)+(n₂−1)=n−1. This proves the price without needing the general form of Local Yeo.

## Basic use with diamonds

Take any edge-disjoint blocks comprising p triangles, called singles, and q diamonds, in a K₄-free graph G. Suppose k=p+q is its packing number. A diamond consists of two triangles with one edge in common, called its spine. After buying all q spines, every remaining triangle has at least one single edge. Indeed it uses at most one edge per diamond, so each diamond could retain an avoiding page if no single was used.

First buy a edges of singles and w other edges so every triangle on just one single edge is hit. On the p owners form L from the still unpaid triangles on exactly two single edges, one per owner. The incidence labels are the corresponding single sides. Suppose enough further single sides to cover these incidences number b. For instance b≤p−c if L has no proper cycle. Take a uniformly random bipartition of the graph vertices and buy the noncrossing sides among the remaining single edges. Its expected additional cost is (3p−a−b)/2, and every remaining all-single triangle is hit. Consequently

    τ(G) ≤ q+w+floor((3p+a+b)/2).

This proves the desired bound if a+b+2w≤p+2q+1. In particular the conclusion holds in the absence of one-single triangles and proper cycles. Under both absences and p>0 the bound is strict, even with q=0. This argument uses no maximality of q. The same reasoning in an arbitrary graph with a fixed packing of k triangles only, with no diamonds, gives τ≤floor((3k+a+b)/2) after buying a private bases and b contact sides. It therefore applies with four-cliques too.

## Component of single replacements

Now let G be K₄-free. Let M be a maximum packing with k members. On the family of maximum packings, join two when they differ by replacing one triangle. An owner is frozen if its triangle occurs in every packing of the component containing M. Take a subset U of frozen owners, of cardinal u. Write R=M∖U, of cardinal r. A private page is an exterior triangle meeting the union B of the packed edge sets in exactly one edge. Assume each owner of R has a private page. Equivalently, every owner lacking a private page must be frozen and taken into U.

Define L on U from **all** exterior triangles with exactly two sides in the union of U. Use the two side labels as above, whether the remaining edge is free or belongs to R. Suppose there is a choice of b≤u+1 sides of U meeting every such incidence pair. This is automatic with b≤u−c when L has no proper cycle. Then

    τ(G) ≤ 2r + floor((3u+b)/2) ≤ 2k.

The cover lies in B. In particular, if u>0 and L has no proper cycle then there is a saving of at least one. Only the simultaneous private-page condition relative to B is assumed. The private pages may conflict with each other.

### Proof

Call edges outside B free. Write each owner i in R as xya, with base xy and private page xyd. Its spokes are xa,ya. The vertex a is its center and d its tip. The base is unique since pages on different bases have distinct tips by K₄-freeness and would replace one triangle by two. Also ad is absent. For intersecting owners, neither tip lies on the other triangle, since the tip's relation to the common vertex is a free edge or a nonedge while the other owner has packed edges there. Thus chosen pages of intersecting owners collide only when the same tip and a common base endpoint occur. These are the preliminary observations of [C2](../../C/C2-proof.md).

Buy all r bases. Consider a remaining exterior triangle with zero or one U side. It must have at least two packed sides by maximality and uniqueness of bases, as a private page at U contradicts freezing. Its R sides are spokes. If their private pages are pairwise disjoint, switch each of these owners to its page. The optional free side of the triangle cannot meet a page in an edge. Indeed at a common vertex of its two packed sides the other endpoint of the opposite packed side belongs to a different intersecting owner, and cannot be the tip of the owner being switched. After the switches the triangle is either appendable or is a private replacement at U. This contradicts maximality or freezing, respectively. Consequently the triangle contains a collision of two spokes xa,xb of owners xya,xzb with common private tip d. Their closing side ab is free, an R spoke, or a U side.

For a free closing side mark both colliding spokes. For an R-spoke closing side mark the one of xa,xb whose endpoint a or b is the center of that R-spoke owner. For a U closing side mark neither. Take the union S of these marks.

**Mate claim.** Let xb from owner xzb be marked by a collision with xa. Then its mate zb is unmarked and belongs to no collision closed by a U edge. Suppose otherwise. Write zc for the neighbor witnessing a mark at zb or a collision closed by a U edge. If one of the two marks is due to an R-spoke closing side, name the two mates so that xb is marked for this reason. Thus when ba is free, bc is free or a U side. The owner of zc is zwc with private page zwd. The three bases xy,xz,zw have distinct x,y,z,w. In particular y=w gives a four-clique at d. The centers a,b,c are distinct, since a=c would give a four-clique on x,z,a,b. They are all nonadjacent to d, unlike the four base vertices.

The closing edges ba,bc thus lie outside the three owners. Edge ba is free or an R spoke with center b. Edge bc is free, an R spoke, or a U side. For each distinct R owner of these closing edges switch to its private page. If there are two they meet at b, the center of the first, so their pages are disjoint. Neither page can contain d. Indeed a base endpoint of either closing spoke is a nonneighbor of d and belongs to the page. If ba is a packed R spoke and bc free, the former page omits b so cannot consume bc.

Now switch the two outer owners xya,zwc to xyd,zwd. These pages are mutually disjoint and disjoint from each auxiliary page because they use free edges at d. All replacements so far are legal successively. Replace xzb by xba. Its sides have just been freed, with ba either free and unconsumed or released in an auxiliary switch. The triangle zbc is now free to append if bc is free or a released R spoke. If bc belongs to U then zbc is now private there, and one more switch removes its frozen owner. All cases contradict the hypotheses. This proves the mate assertion.

Hence each owner contributes at most one mark, and no mate of a marked spoke occurs in a collision closed by a U side. Buy the s=|S| marked spokes and the b U sides. All exterior triangles with zero U sides are paid, and those with two U sides are paid. The only unpaid triangles either lie wholly on U edges, or have one U edge and two colliding spokes of owners in R untouched by S. Buy the noncrossing edges of a cut on the 3u−b remaining U sides and the 2(r−s) spokes of untouched owners. This suffices and costs at most floor((3u−b+2(r−s))/2) for some cut. Adding r+s+b gives the bound.

The proof only needs that none of U can have a private page after at most four single replacements from M. Indeed a triangle not requiring a collision uses at most two R spokes in the one-U case. In the mate argument ending at U there are at most one auxiliary switch, two outer switches and one middle switch.

## Remaining obstacles

In the cone over a seven-cycle, a maximum rim matching has one unmatched rim vertex. All triangles move by successive switches of the gap, but each matching has a middle edge with no private page. Hence a completely simultaneous state need not exist. Even in a state which has the required separation, a proper cycle of L can reuse the same free edge, or use R spokes still needed by other packed triangles. Such a cycle is not automatically an exchange. The decomposition and the mixed estimate are conditional reductions.
