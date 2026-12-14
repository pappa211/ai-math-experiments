# Independent verification of the mixed inequality

I obtain the following estimate using the revised [all-soft theorem](../../proof/PurchaseGap/all_soft.md), including its final clarification on prepayments. See [my audit](audit.md) for the separate verification of that theorem and its dependencies.

Let P be a maximum packing of ν edge-disjoint triangles of a finite simple graph G. A qualifying page is a triangle outside P sharing exactly one edge with the union of P and having its opposite vertex nonadjacent to the opposite vertex in the owner of that packed edge. Let b count owners without any qualifying page and r count owners with at least two distinct qualifying pages, both measured in the original graph for P. Then

    τ(G) ≤ 2ν + b − r.

The cover may contain all edges of the b owners, contains every qualifying base, and may simultaneously avoid both spokes of every owner counted in r.

## Reduction

Delete all three edges of each of the b owners, charging 3b. The remaining g = ν−b packed triangles form a maximum packing in the resulting graph, since any larger packing there could be enlarged by the b removed triangles in G. Every original qualifying page survives, since apart from its base it uses only edges outside the original packing. Every original nonadjacency remains a nonadjacency. Even if new qualifying pages appear, the original count r gives a valid saving.

## Two choices exclude three possible uses

Fix qualifying pages for the g remaining owners. By the private-base argument in [soft.md](../../proof/PurchaseGap/soft.md), changing one qualifying page does not change any base or oriented spoke. Two distinct choices on that base must have different tips.

1. A two-choice owner cannot occur in a designated pair. For every triangle surviving the base purchases, the common-head pair of oriented spokes is determined geometrically and is unique. For any choice of qualifying pages the two tips in that pair must agree. Changing only one would violate this agreement. In particular changing a qualifying page leaves all contacts, marks and directions unchanged.
2. Neither spoke of a two-choice owner can be a good-cycle helper. By [cycle.md, Form of the cycle](../../proof/PurchaseGap/cycle.md), the free mate mark at the following vertex has its opposing center c_(i+1) outside the cycle and its neighboring base has other endpoint y_(i+2), different from y_i. Comparing this with the incoming packed contact at I_(i+1) forces a_(i+1)c_(i+1) onto the helper owner's chosen page. Its tip must be c_(i+1). This holds for either page choice on that owner, with the same original marked cycle and free mate mark, a contradiction.
3. The possible closing purchase ac with a repeated source in [all_soft.md §§1–2](../../proof/PurchaseGap/all_soft.md) cannot belong to such an owner either. The heavy incoming configuration stays unchanged. The heavy spoke has a mark X′ outside the unique xw form. The opposite-contact exception forces its free closing leg through a onto the chosen page of the owner of ac. The tip is again fixed. This last observation is only needed for avoidance of both spokes, since even a closing purchase would already be budgeted at its source.

## Accounting and caveat

Omit both spokes of the r owners immediately, leaving 2(g−r) available labels. All heavy-owner, triple, target, source, and pruning deletions in the all-soft proof use owners with an original designated incidence. No such operation requires the omitted labels. All surviving good-cycle helpers remain available until handled by the ordinary proof. A bad cycle may indeed have an omitted closing side. The [pruning proof](../../proof/PurchaseGap/prune.md) needs only a surviving witness helper on each remaining bad cycle, and that helper is itself a vertex on a good cycle, hence a designated-pair member. The balanced distribution in [parity.md](../../proof/PurchaseGap/parity.md) is used only on the untreated good components, where its hypotheses remain intact. This proves a cost at most g+(g−r) in the reduced graph and 3b+2g−r overall.

This argument does not charge a saving for each additional page past two. It saves one unit per owner with a choice. The estimate proves the ordinary 2ν bound whenever some maximum packing has r≥b. There is no general reason for this count relation. A single isolated triangle has b=1 and r=0, as does a four-clique with a maximum one-triangle packing.
