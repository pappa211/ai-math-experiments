# The last two owners

Private TUZA-29 ordinary argument, 14 December 2026 UTC. Pending independent check. This is a partial result for ordinary graphs.

Let G be a finite simple graph with maximum edge-disjoint triangle packing size k≥2. A member of a fixed maximum packing is called an owner. Given some owners, their residual is obtained by deleting the three sides of every *other* owner from G. Its packing number equals the number of retained owners. Write τ for triangle edge cover cost.

**Proposition.** Suppose that for every maximum packing, every two-owner residual costs at least three. Then τ(G)≤2k.

In particular if τ(G)>2k then some maximum has two owners with residual cost exactly two. For f in [the deficit note](../FreshGlobal9/deficit.md) this gives f(P)≥3 already on a subset P of a maximum with k−2 members. The proof uses closure under all graph triangles.

## One owner and pairs of four-cliques

A family of triangles with packing number one either has a common edge or lies on four vertices. Indeed if abc,abd are two triangles then any triangle avoiding ab and meeting both must be acd or bcd. All further triangles meeting those three are on a,b,c,d. For a graph, three such faces imply the fourth. Call an owner expensive if its one-owner residual contains a four-clique, and cheap otherwise. The expensive owner and the three other faces of its four-clique form the entire triangle family in that residual. In particular the three other edges of the clique are unused by the packing. A cheap owner and its alternative triangles have a common edge. Replacing any owner by any alternative in its one-owner residual preserves its own cost class, because that residual depends only on the other owners.

We first dispose of the case of two expensive owners whose four-cliques share a side. They have no other shared side. Indeed a shared edge must be unused by both owners, while three shared vertices would give a triangle of shared edges, impossible among the three unused edges of a four-clique. Denote the two blocks by

    K₁ = uvab,      K₂ = uvcd.

One can choose disjoint faces of the two blocks avoiding any given triangle outside them. That triangle uses at most one edge per block, and cannot use both ab and cd. A block in which the demand is absent or incident to uv can avoid both the demand and uv in a single face. The other block can avoid its demand.

Retain those two owners and a third owner T. Call a triangle of this three-owner residual exterior if it lies in neither block. The edges of T are outside both blocks. Every exterior triangle uses an edge of T, since otherwise the two faces just described, T and the exterior triangle would pack four. In particular T meets each block in at most one vertex.

We claim the exterior triangles have packing number one. Suppose R,S are disjoint in edges. Neither is T, so each uses exactly one edge of T. In either block their demands are incident to its unique vertex in T, if it has one. A face omitting that vertex avoids all demands. To prevent the two faces being chosen disjoint, each block must have a demand and both must be forced to use uv. Thus T must meet the blocks at separate vertices outside u,v, say T=acz. In the first block the demands must include ab or both au,av, and in the second they must include cd or both cu,cv. Demands au,av would come from triangles on the two different sides ac,az and tips u,v in some order. These force just one demand in the second block. Similarly cu,cv are impossible. So ab and cd are both demanded. As the two triangles cannot both use ac, one is azb or czd. But azb and acu are disjoint exterior triangles compatible with a choice of two disjoint faces. Use the face opposite a in the first block and the face opposite u in the second. The same argument applies to czd by symmetry. This proves the claim.

If one purchase covers all exterior triangles, take a face of K₁ containing uv while keeping the original K₂ owner and T. Deleting this face leaves the book of K₂ with uv removed and a subfamily of the exterior triangles. Two purchases suffice, contrary to the hypothesis. Otherwise the exterior is the four faces of a third four-clique K₃ on T and one more point. Indeed it has at most two points in each old block, so any required fourth face is exterior too.

The third clique cannot share an edge with either old block. If it shares uv, take the same face of K₁ containing uv and keep the original K₂ owner and T. Deleting the new face leaves two books. If it shares ab it cannot share another old edge, since its only point outside T then lies in the first block outside u,v. Take a face of K₂ containing uv and keep the original K₁ owner and T. Deleting the new face leaves the K₁ book based at ab and the K₃ faces. Buy ab and its opposite in K₃ to cover both. The case of cd is the same. Finally suppose K₃ shares an edge adjacent to uv, say ua. Pack the face uva in K₁. This leaves K₂ and K₃ with one edge removed each and hence two books, costing at most two altogether. They still pack two. In fact if the blocks K₂,K₃ share an edge, it is uc or ud, since u is the extra point of K₃ and T contains a. The face vcd in K₂ avoids that possible edge and the remaining face T in K₃ is disjoint from it. Thus we have a maximum after putting the other original owners back, with a two-owner residual of cost at most two, impossible.

It follows that every third owner, if any, is expensive, with block edge-disjoint from this pair. Applying the argument at every intersecting pair, all owners are expensive and the blocks are grouped into pairs sharing one edge and individual blocks, with the groups edge-disjoint. Any triangle outside the blocks can be avoided by a choice of one face per block, independently by group, allowing one further triangle. Hence all triangles lie within the blocks and cost at most 2k.

## Independent choices in the remaining case

We may therefore assume that in **every** maximum the expensive four-cliques are edge-disjoint. Fix a maximum. Write e,b for the numbers of expensive and cheap owners, and V for the vertices in the cheap owners. We can independently reorient each expensive block, meaning replace its owner by any face. Each expensive block stays a block. A cheap owner cannot become expensive in a reorientation. A newly formed four-clique at it would have to use an edge freed by one of the blocks and hence meet that block in an edge, contrary to our assumption.

Every triangle outside the expensive blocks contains a side of a cheap owner. Otherwise each block could avoid its possible single edge and the packing would grow. The cheap owners are pairwise incident in vertices. Indeed in a residual retaining just two vertex-disjoint cheap owners, every triangle would meet one of them in an edge by maximality and could not meet both. Two purchases would suffice.

A page at a cheap owner i is an outside triangle other than i using a side of i and no side of any other cheap owner. Its tip is the point off that side. A page is available if it avoids the current expensive faces. Each page can be made available by reorientation. In fact all pages at i have a single common base in i. If two such pages were edge-disjoint they could be made available simultaneously. A block can meet i in at most one vertex and every demand on that block from these pages uses that vertex. Avoid it by a face. Replacing i by both pages would then increase the packing. Thus i and all its pages have rank one. If they required a four-set with no common edge, the four-clique would meet each block in at most one edge and could be made entirely available, contradicting cheapness. This proves the common-base assertion.

We record a useful consequence of switching an available page. Suppose some cheap owners have the forms

    i = v aᵢ bᵢ,    j = v aⱼ bⱼ,    l = v aₗ bₗ,

where all leaf pairs are disjoint. A page based on aᵢbᵢ is called a rim page in this group. Switch i to an available rim page. Any group owner j whose leaves miss its tip is now disjoint in vertices from the new cheap i, so must have become expensive. The new four-clique at j uses at least one newly freed edge vaᵢ,vbᵢ. Thus its apex is a leaf of i. The page of j based on aⱼbⱼ with that apex was already available before the switch, since its legs meet neither i nor its replacement in an edge. Moreover it was the **only available rim page** at j. Every such page would survive the switch, since its legs contain a leaf of j, and the new four-clique permits only this one.

In particular no available rim page at i can miss the leaves of two other group owners j,l. Otherwise j and l would both have unique available rim pages with tips in i. From the original packing switch j to its indicated rim page. Then l must have its unique available rim page with tip in j, an impossibility. These arguments apply to groups within the cheap owners, without requiring all cheap owners to contain v.

## Cheap owners with a common point

If b=0 all triangles are in the blocks. Otherwise suppose all cheap owners have a common vertex v, and write them as v aᵢ bᵢ. An outside triangle avoiding v must be a rim page, since the rims are disjoint in vertices.

If b≥4 no rim page exists by the preceding switch argument, after reorienting to expose it. Buying the two spokes from v in each cheap owner suffices outside the blocks. If b≤2, buy the rim in each owner with a rim page and both spokes in each other owner. By the common-base assertion all pages are hit. If both owners received a rim purchase, two spokes of one of them cover all contacts, that is, triangles using a spoke of each. This stays within 2b.

Let b=3. Every rim page has its tip in the leaves of one of the other owners, by the switch argument. With any orientations making a rim page at i available, write i→j if it points to a leaf of j. For the third owner l the same argument forces a unique available rim page l→i. Switching l from the same starting packing forces a unique j→l, and then switching j forces uniqueness at i. Thus if any rim page is available there is a directed three-cycle with exactly one available rim page per owner.

In fact in this case the three pages are the only rim pages globally. Any two proposed rim pages can be made available together. All their legs go between leaves of the three owners. A block contains at most one leaf from each owner, so its at most two demanded edges share an endpoint if both occur. A face can avoid them. Thus two pages at the same owner are impossible. If no rim pages exist, buy the six spokes. Otherwise buy the three rims and the three spokes going to the target tips of this three-cycle.

To verify the latter cover, only a contact between two owners i,j remains to check. Name them so i→j, hence j→l. Suppose the contact uses the leaf of j other than the tip of the page of i. It and the two pages of i,j are mutually edge-disjoint. These three triangles can be made simultaneously available. Indeed the contact's leaf edge and the leg of the page of i that a block might use cannot both lie in that block, as that would require both leaves of j. Again at most two demands lie in any one block and they meet. Replacing i,j by the three triangles gives an augmentation. This proves coverage.

## The nonstar support

Suppose the cheap owners have no common point. Let d(x) count them through x. Then d(x)≤3 since another owner avoiding x must meet each of those through x at a different point. At each owner the sum of d(x)−1 over its three points is b−1, so 3≤b≤7. Put n=|V| and t equal to the number of degree-three points. Counting intersections and incidences gives

    # degree-two points = binomial(b,2) − 3t,
    # degree-one points = 3b − 2 binomial(b,2) + 3t,
    n = 3b − binomial(b,2) + t.

For b=3 there are six points. For b=4 there are six or seven, since two degree-three points would share at least two owners. For b=5 the only possible value is t=2, since t=3 would give just one degree-two point whereas each owner containing a degree-two point must contain two such points. Thus n=7. For b=6 the owners have point degrees 3,3,2 and n=7. For b=7 they have point degrees 3,3,3 and n=7.

Mark the base at each owner having a page with tip outside V. There is at most one mark per owner. A cover of G[V] including the marks suffices for all outside triangles. We can buy the marks separately when needed. For a partition of V, the internal edges in the two parts meet every triangle in G[V]. We may subtract a unit from their price for each absent internal edge or each internal edge paid within a block's two purchases. A specified edge in a block can always be paid by buying it and its opposite.

For b=4,n=6 use a three-plus-three partition keeping any two marks internal, or all if fewer. This costs at most six plus two for remaining marks. For b=6,7 on seven points, keep up to three marks internal in a three-plus-four partition. Any three edges fit, by grouping their connected components, including the case of three disjoint edges and a singleton. This costs at most nine plus b−3 when at least three are marked, enough.

For b=5 there is always a missing or block-payable edge within V. The six pairs outside the owners form two triangles sharing one point. Indeed the unique degree-one point in the owner family has four such neighbors, the four degree-two points, and the latter still need one such neighbor each. Any such triangle, if present, is in a block since it uses no owner side.

A graph of at most five marks on seven points with maximum degree three admits a three-plus-four partition crossing at most one mark, except possibly for a five-cycle. If all components have order at most four just group components. A component of order six is a tree and has an internal edge splitting it into parts of sizes two and four or three and three. A component of order five with a leaf can have the leaf trimmed, leaving a group of four. Without a leaf it must be a five-cycle. In that case put four consecutive points of the cycle together so that the missing or block-payable edge is internal. If one endpoint is off the cycle and one on it, omit that cycle endpoint, and if both are on the cycle omit a different point. Hence the cost is at most 9+1 or 9−1+2.

### Three cheap owners on six points

A three-plus-three partition retaining all marks solves this case. If none exists, all three owners must be marked, since two edges always fit. At some owner i the mark omits its shared vertex with another owner j. Otherwise the three marks form a triangle and fit. Choose one page at each of i,j with tip outside V.

The two pages cannot be made available simultaneously. If they could, switching i to its page would leave it disjoint from j. The page of j survives because the two marked bases are vertex-disjoint and both tips are outside V. Yet j must become expensive with apex in V, since its new block must use an edge freed by i. This contradicts the surviving page.

Some block must therefore see opposite edges from the two pages, as these are the only two demands that a single block cannot avoid. The block contains both external tips and an endpoint of each of the two marks. Pay the edge connecting these endpoints within the block. A four-plus-two partition keeps all three marks and this edge internal. Indeed for three edges on six points failure of a three-plus-three grouping means either a connected four-point component or three disjoint edges. In the latter case group the two connected marks together. The price is at most 7−1=6.

### Four cheap owners on seven points

There is one vertex v of degree three. The owners are

    vxᵢyᵢ   for i=1,2,3,       x₁x₂x₃.

No rim xᵢyᵢ can be marked, by the switch argument applied to the three owners through v. Prescribe one spoke at each, using its mark when present, and prescribe one edge of the transversal x₁x₂x₃ in the same way.

Call an edge of the seven-point complete graph defective if missing or paid by our block purchases. Choose those block purchases so every triple using no owner edge contains a defect. Indeed if such a triangle exists it is contained in a block, and buying opposite edges covers every face of the block. The four triples in question are

    y₁y₂y₃,    xᵢyⱼyₗ for {i,j,l}={1,2,3}.

There are at least three defects, since the three triples containing an x have disjoint edge sets. There are four ways, up to interchanging parts, to split the six leaves into threes separating each xᵢ,yᵢ. Number them 0 (all x together) and i (swap xᵢ and yᵢ in partition 0). Let dₛ be the number of internal defects on leaves in split s. Then dₛ≥1 for every s because one part is among the four triples. Also ∑dₛ≥6, since each defective pair joins distinct leaf pairs and occurs internally twice. All edges from v and all owner sides are present and outside the blocks.

In one split p the three prescribed spoke ends are together. Place v with them. This costs at most 9−dₚ plus one if the prescribed transversal edge crosses. This works unless dₚ=1 and that edge crosses. In each other split place v with a majority of the three ends, so the cost is at most 9−dₛ plus one for the remaining spoke and one if the transversal edge crosses. Exactly one of these three other splits separates the prescribed transversal endpoints. Failure in all three would require the two nonseparating splits to have dₛ≤1 and the separating one dₛ≤2. Together with dₚ=1 this contradicts ∑dₛ≥6.

This finishes all cases, at most 2b additional purchases besides the two per expensive block. It proves the proposition.
