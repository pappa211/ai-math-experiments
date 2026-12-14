# Any number of point-disjoint prescribed members

New consequence proposed for independent review, 14 December 2026. Ordinary mathematical argument. This builds on the disjoint case of proof/ClosedExtension/double.md.

Let H be connected by shared sides, critical, of rank h and cost 2h, with every supported side having multiplicity at least two. Suppose every proper tight subfamily is a pair-shadow-disjoint union of the allowed blocks. Take any nonempty collection T₁,…,Tₚ of members on mutually disjoint point sets, contained in a common maximum packing. Let R avoid all their sides.

**Claim.** R cannot be tight. In particular if the hereditary inequality holds, its cost is at most 2(h−p)−1.

**Proof.** By the common maximum, R has rank h−p. Suppose it is tight. Then it has cost 2(h−p) and decomposes into the specified blocks, possibly none. Besides R, the family consists of p groups, each a marked triple and its pages on the three bases. No member meets two marks in sides because their point sets are disjoint. Every base has a page by multiplicity.

Fix one group with marked triple abc. Any two pages abx,acy with x different from y are compatible with every other mark. Thus they cannot simultaneously extend an R maximum. Each block contains at most one of a,b,c since its support is complete and avoids their three sides. Each page uses at most one side per block, every such side is individually avoidable by some block maximum, and maxima of different blocks combine independently. Hence a single block contains a,x,y with ax,ay not jointly avoidable. The side xy belongs to this block only.

If two types have a common tip x, comparing their pages with any different tip y of the third type forces xy in two distinct blocks at different terminals. This is impossible, so the third type uses x alone. Applying the same argument again, all three types have just x. Their group is a complete four-set and costs two.

Otherwise the three tip sets are pairwise disjoint. Fix tips y,z from ac,bc respectively. Every tip x of ab must belong to the block containing ay and the block containing bz. These blocks are distinct and have at most one common point. Thus all types are singletons by symmetry. At each of the three terminals the two incident page legs conflict in a block, different for each terminal. The block can buy both legs within its own optimum. In a cone this requires the apex, where two spokes fit. In a full four-set such incident conflict is impossible, and on five points use a two-plus-three partition. The opposite base at extra cost one completes the group cover. Without any help the three bases suffice.

Suppose q groups have three distinct tips. Make a bipartite graph from those groups to their three possible purchasing blocks. Its left degrees are three. Its right degrees are at most five. Indeed in a cone only its apex can support an incident conflict, and in a five-set there are only five points. A point is a terminal of at most one group.

A maximum matching of size m has 5m ≥ 3q. To see this, start at all unmatched left vertices and follow alternating paths, using unmatched edges to the right and matched ones back to the left. Every reached right vertex is matched or there is an augmenting path. The unreached left vertices together with the reached right vertices cover all edges and number m, since exactly one endpoint of each matched edge is selected and no unmatched vertices are selected. Each selected vertex covers at most five edges.

Use matched blocks for their assigned groups and arbitrary optimum covers in all other blocks. The total cost is at most

    2(h−p) + 2(p−q) + m + 3(q−m) = 2h + q − 2m.

If q is positive this is strictly below 2h because 2m ≥ 6q/5.

If q is zero, every group is a complete four-set. Any shared side of two pieces among the groups and R blocks can be bought in optimum covers of both pieces, saving one. If there is no shared side, connectedness leaves just one piece, necessarily a complete four-set. Deleting one face from it still costs two, contrary to criticality. This concludes the proof.

The common-maximum assumption is essential to this argument. Without it the rank of R may be smaller, so the two-page obstruction need not hold. For marks with common points, mixed members also prevent this partition. The argument applies to any vertex-disjoint subpacking of any maximum, without proving extendability of all such partial packings.
