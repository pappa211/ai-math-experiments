# Separate extensions of the all-soft result

These deductions are separate from the frozen argument in [all_soft.md](all_soft.md).

## Several available tips and inactive owners

Fix a maximum packing P of k triangles. Call an owner active if it has a private page with tip nonadjacent to its center, and inactive otherwise. Let b be the number of inactive owners. Let r be the number of active owners having at least two such pages. Then the all-soft result with its proof gives

    τ(G) ≤ 2k + b − r.

Buy and delete the three sides of each inactive owner. The remaining packing is maximum in the remaining graph, since a larger one could be supplemented by the removed owners. Its free edge set is unchanged, and all active pages survive. Apply the all-soft construction to this packing.

An owner with two available tips has no spoke in any designated pair. Otherwise changing its tip alone leaves the unpaid triangle and its spokes and their orientations unchanged. There is at most one possible pair with common head among the spokes of a triangle. This pair would now lack a common chosen tip, a contradiction.

Neither spoke of this owner can be a helper of a good cycle in the original system. Indeed the first part of [cycle.md](cycle.md) forces the tip of the closing owner H_i of each cycle contact T_i to be c_(i+1), the center of the opposite neighbor K_(i+1) of the next cycle owner. Changing only the tip of H_i preserves all these designated pairs since H_i is not itself a designated neighbor. The same forced value would then apply to two different tips.

Consequently omit both spokes of every such owner with no additional purchase before the other deletions. The proof in all_soft.md is unchanged. These owners serve as no primary members of its heavy configurations or bad-cycle deletions. Their omitted spokes can still close contacts, but are not needed as helpers of good cycles. No new cycle arises through deletions. Each omission saves one unit, proving the bound. In particular b≤r suffices.

## Tentative relaxation of nonadjacency

The all-soft proof appears to extend when each chosen center-tip edge is either absent or a purchased base of another owner. This relaxation is not part of the frozen statement.

In the initial contact proof one now needs that a tip is joined to its center by neither a free side nor a spoke. At an intersection of two owners, equality of free page legs between them could come from swapped tips lying on the two opposite bases. But if the shared vertex is a base endpoint of either owner, the free edge from there to its tip would have to be packed in the other owner. If it is a center of both, both center-tip edges would be spokes. This rules out swapped tips. If a chosen page hits a free side of an unpaid triangle touching the corresponding owner on a spoke, the remaining triangle side from the owner's center to that tip would have to be free or an unpurchased spoke, again impossible.

For a common tip d, all base endpoints in the group have a free edge to d, whereas their centers have no free or spoke edge to d. A chosen page of a closing owner on two such centers cannot contain d. If d were its tip, a free edge would join d to one of those centers. If d were on the closing owner's base, the other spoke would join d to one of the centers. These facts replace the disjointness uses of nonadjacency in soft.md.

In cycle.md the exclusions involving r,e and y_1,y_2 use only that e has no free or spoke edge to c_1 and both y_j c_1 are spokes. The page r v c_1 misses d since the edges from c_1 to r,v are free. The exclusion q=c_1 uses that a_0 c_1 cannot be a spoke. In the last exchange a_3,r_2 are joined to a_2 by spokes and thus differ from d. The remaining arguments of prune.md, parity.md and all_soft.md use the contact and exchange conclusions above. A full independent audit of this relaxation remains advisable.
