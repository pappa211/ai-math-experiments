# Odd covers can be too expensive on critical families

Ordinary argument only, 14 December 2026. This is an obstruction to a method, not to either original inequality.

For a triple family H a packing uses each pair at most once, a pair cover buys at least one pair of every member, and an odd pair cover buys one or three pairs of every member. Their optimum sizes are ν, τ, and τₒ respectively. Call H critical when deleting any single member lowers τ. All degrees below refer to supported resources only.

**Claim.** There are connected critical families H, with every pair in at least two members, satisfying τ ≤ 2ν < τₒ. Every member has all three of its pairs together in some minimum cover. The difference τₒ−2ν can grow without bound, even with (2ν−τ)/ν tending to zero.

## The underlying four-uniform hypergraph

Take a linear four-uniform hypergraph A on n points with b edges, having independence number α < n/4, critical for independence in that deleting any edge raises α. Require that A is connected and every point lies in at least two edges.

Here is one construction, giving an unbounded version as well. For any fixed integer k≥4, start with a linear four-uniform hypergraph of independence less than n/k. Such hypergraphs exist. On N vertices include every four-set independently with probability N^(−5/2). Two distinct four-sets meeting in at least two vertices occur together in expectation O(N⁶ N^(−5))=O(N) pairs, so with probability tending to one this number is at most N^(5/4). Every set of ceiling(N/k) vertices contains a binomial number of edges with expectation Ω_k(N^(3/2)). The elementary bound P(X ≤ N^(5/4)) ≤ exp(N^(5/4)) E exp(−X) ≤ exp(N^(5/4) − (1−exp(−1)) EX), followed by a union bound over at most 2ᴺ vertex sets, shows that with probability tending to one every such set has more than N^(5/4) edges. Deleting one edge per offending pair leaves the claimed linear hypergraph.

Minimize the number n of vertices among linear four-uniform examples with α < n/k, then delete edges while preserving that inequality until none can be deleted. Deleting one edge increases α by at most one, by discarding a vertex of that edge, hence each edge deletion now increases α by exactly one. A component must itself satisfy the ratio bound, so A is connected. If a vertex has degree one, removing the four vertices of its edge lowers α by at least one, as the original vertex can be added to any independent set on the remaining vertices. Since k≥4 this contradicts vertex minimality. Isolated vertices are impossible as well. Thus A has the required properties. The orders n tend to infinity with k since n>kα≥k.

Moreover a maximum independent set avoids any prescribed set S of at most k points. Otherwise deleting S lowers α by at least one and gives a smaller linear example, since α−1 < (n−|S|)/k. This argument applies after the edge deletions, which have not changed the vertex count or independence number.

## The triple family

On each edge L of A choose a center c_L in L, add a fresh point z_L, and use the block on L ∪ {z_L} consisting of all triples except two meeting in one point. For definiteness omit z_Lab and z_Lcd for a partition ab,cd of L into pairs. Add one common new point o. For every L and i in L other than its center include the triple o c_L i, called a page. Each page uses two spokes ox and one block pair. The three page bases in the block form a star on L.

All block pair sets are disjoint since A is linear, and each block pair occurs in at least two of its own triples. Every point x of A occurs in pages for each incident edge, so its spoke has degree at least two. Each block is connected through pairs, as the four triples inside L form a connected family and the others each share a pair with these. Its pages connect it through spokes to all neighboring blocks of A. Thus H is connected through pairs.

## Block facts

A block packs two members but not three. For existence write z=z_L and use zac,zbd. Two compatible triples on five points use all points and intersect in one. A third triple meeting both in at most one cannot use their common point or cover three of the other four points.

The block costs four. Four suffice by buying the internal pairs of any partition into a two-set and a three-set. Three pairs cover at most nine of all ten triples, with duplicates at every pair of incident purchases. To cover eight, these three pairs have to form a path of length two and a separate edge. Indeed at least two incident purchases are forced and any further incidence costs another hit, even when three purchases form a triangle. For a path with endpoints u,v, middle w and separate edge rs, the uncovered triples are uvr,uvs. They share a pair, so cannot be the omissions. Removing any one of the eight members reduces the cost to three. The removed member has a pair in common with at least one omission, since the two omissions cover the five points and a three-set must have two in one of them. Use the path construction missing precisely those two triples.

Any one or two of the star bases can be bought within a four-cover by using a three-set containing their endpoints. Buying all three star bases requires at least five pairs. At least three triples of the block avoid the star center, because at most one omission avoids it. On their four points one further pair cannot hit all three.

## Exact cost and criticality

For any cover let U consist of points of A whose spokes are unpaid. Each edge L contained in U requires paying all its star bases. Thus the cost is at least

    4b + n − |U| + |{L ∈ A such that L ⊆ U}| ≥ 4b + n − α,

the last step by discarding one vertex from every contained edge. For U a maximum independent set, at most two bases in each block are required, so equality is attained.

Fix L. By criticality of A there is a set W of α+1 points containing L and no other edge of A. Delete a page based inside L. Taking U=W, only two bases are needed in that block and at most two in every other block, saving one. Alternatively delete any block triple of L. Take U=W minus the center of L. No base is needed in L, so the remaining seven triples there can be covered by three pairs. All other blocks can be covered by four each including their required bases. Again one is saved. Hence H is critical.

For a member inside one block, take a maximum independent set U avoiding that block’s center. Its bases are then unconstrained and the three points of the desired member can form the three-set in the optimal partition. For a page, take U avoiding both its center and its tip. Both spokes of the page are bought. The bases of that block are unconstrained, so pay its desired base as well using an optimal partition. This proves simultaneous purchase for every prescribed member separately.

## Packing and odd cost

Let D be the graph on A's points formed by all star bases. Then ν(H)=2b+μ(D), where μ is the matching number. Any packed set of pages comes from a matching in D. Conversely a matching uses at most one base from each block, and there is a two-packing in a block avoiding any one marked base. To see this, choose the shared point of the two triples to be z_L. For a marked base, one of the two pairings across the omitted partition avoids it. Therefore a maximum matching of D extends to the claimed packing. Since endpoints of a maximal matching in D meet every L, we have n−α ≤ 2μ(D), proving τ ≤ 2ν for these H.

In any odd cover, the missing two triples of each block would also have odd parity. Indeed for each missing triple take a fourth vertex in the block. The other three faces are present since the second omission meets the first in just one point. The binary sum of the four triangle parities is zero because each pair occurs twice. It follows that purchases on the full five-set are precisely the monochromatic pairs for some two-coloring. Fix a reference point, assigning another point the same color as the reference exactly when their pair is bought. The parity equations force every other pair accordingly. In particular at least four pairs are bought per block, and at least six if all four points of L have the same color.

Color A's points by purchase of their spokes. The parity equations on the three pages say that each base is purchased exactly when its endpoints have the same spoke color. Because the three bases connect L, these colors agree up to a common flip with the block coloring there. Each color class S contains at least |S|−α edges of A, by deleting one point of each contained edge. Thus at least n−2α edges are monochromatic, and

    τₒ ≥ 4b + 2(n−2α) > 4b+n ≥ 2ν.

In fact τₒ−2ν ≥ n−4α, unbounded along k tending to infinity. Meanwhile 0 ≤ 2ν−τ ≤ α < n/k, and ν ≥ 2b ≥ n since every point of A has degree at least two. Hence (2ν−τ)/ν tends to zero. The odd-cover excess over 2ν can exceed any constant multiple of the ordinary slack.

## Limits

These are triple families, not claimed to be graph triangle families. They do violate the proposed parity strengthening under criticality and minimum pair degree two. They have blocking pairs of resources. For example za,zb in any one block are unavoidable together in the sense that every maximum uses at least one of them. A maximum requires two block triples there, using all five points, yet the only triple through z avoiding za,zb would be zcd, an omission. Consequently the present obstruction does not resolve the no-blocker or tightness cases.
