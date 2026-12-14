# Prescribed fans leaving large blocks

Private ordinary argument, 14 December 2026 UTC. Unreviewed. Work at the smallest combined failure H of rank h as in connected.md. A fan means p≥1 packed members
\[
 T_i=x a_i b_i,\qquad e_i=\{a_i,b_i\},
\]
the p pairs being disjoint and all labels different from x. Let R be the residual obtained by removing all members which share a side with a fan member.

**Proposition.** Suppose that x does not occur in R and that R has no component on four ground points. Then
\[
 \tau(R)\le 2(h-p)-1.
\]
In particular a whole maximum inside a single fan is impossible. This argument permits arbitrary families. A central subargument with R empty also gives a direct proof that any family with an entire maximum through one point satisfies the inequality, with the allowed equality classification.

Indeed the rank of R is at most h−p. If the proposition fails, R is a tight proper subfamily and has rank h−p. It is thus a union of blocks with pairwise disjoint complete shadows. By hypothesis each is an odd cone with at least five leaves, or a five-set with at most two omissions, which meet in one point if two. The empty case is allowed. Throughout, 'matched' means belonging to one of the e_i. Each block contains at most one point of each e_i, since the side e_i is unavailable in R. Each member outside R is either
* an x-edge xuv where at least one of u,v is matched, or
* a page a_i b_i t for some i and t distinct from x.

## Cover choices on R and simultaneous avoidance

Choose an optimum C on R independently from the following lists on its blocks.
* On a cone, buy all spokes except one.
* On a five-set, buy the internal pairs of the partition into a triple L and its complementary pair D. Use **all** partitions for which L and all three members consisting of D with one point from L occur in the block.

A partition of the latter type exists. Supplement the omissions if necessary to two triples zab and zcd with common point z. Place z, one of a,b and one of c,d in L and take the remaining two points for D. Each of these four choices works. Every individual side is left unpaid by at least one of these four choices. In particular ab and cd are always unpaid in these choices. The same individual nonpayment is clear on cones.

Fix C. In one block we can choose a maximum avoiding any of the following sets of **unpaid** sides.
1. Any matching of sides.
2. At most two sides.
3. Up to three sides in a cone, or three sides forming a path on four points in a five-set.

In the five-set the unpaid pairs form a complete bipartite graph with parts L and D. A path on four points is avoided by L and D with the remaining point of L adjoined to D, since these two triples share only that remaining point and use no edge of the path. Any one or two edges extend to such a path, and a matching has size at most two. In a cone, expose a specified leaf if its spoke must be avoided, otherwise any suitable leaf. On the remaining even set of size at least four a perfect matching avoiding a forbidden matching exists, as does one avoiding any two edges. For example a uniform perfect matching uses each edge with probability at most 1/3 and the expected number of edges of a forbidden matching is at most m/(2m−1)<1 on 2m points. For three forbidden rims and no spoke, a uniform maximum matching on the original odd set uses each rim with probability at most 1/5.

Let F consist of all H members left after buying C. It contains the T_i, only pages and x-edges can occur, and
\[
 \tau(F)\ge 2p.
\]
An exchange adding members of F to replace fan members can use the above avoidance in every old block. The old marks to avoid from an x-edge xuv consist only of uv if old. From a page a_i b_i t the potential marks are its legs a_i t,b_i t, at most one per old block.

## Active indices

Write D_i for the set of t with a_i b_i t in F. Call i active if D_i is nonempty. For u in e_i with i active, an x-edge xuv of F having unmatched v forces D_i={v}. Otherwise a page with tip different from v and xuv could replace T_i, augmenting the packing. Each old block sees at most two marks.

For active distinct i,j suppose xuv belongs to F, with u in e_i and v in e_j. Then
\[
 D_i\not\subseteq e_j\quad\Longrightarrow\quad D_j=\{u\}.
\]
If false, take t in D_i outside e_j and s in D_j different from u. The two pages and xuv are pair-disjoint and replace T_i,T_j. Each block sees at most three marks. If three, they must be ut,vs,uv, because the other endpoints of the matched pairs cannot lie in this block. They form a path or a triangle. A triangle of unpaid marks is impossible on the five-set and allowed by avoidance on a cone. This would augment, proving the implication and its symmetric counterpart.

Group active indices into disjoint mutual pairs i,j whenever D_i is contained in e_j and D_j in e_i, and leave the other active indices as singles. Each active group can pay for the following members.
* A mutual pair pays for all its internal members by covering the full five-set consisting of x and the four matched points. Cost four.
* A single i with D_i={t} pays for all internal members on x,a_i,b_i,t by a full four-set cover. Cost two.
* Any remaining single i pays for T_i and all its pages via e_i at cost one.

These purchases cover all pages and all x-edges having no inactive endpoint, by the two implications above. For the inactive indices buy both spokes x a_i,x b_i. This proves the bound 2p. Therefore equality holds. No single of the last type occurs. Active groups have pairwise disjoint point sets off x, also disjoint from inactive endpoints. Indeed on full four- and five-sets an optimum may buy any chosen spoke, giving a saving in case of overlap. In particular every active single has an unmatched tip. Every active group is tight on its indicated point set, since otherwise we could save a purchase there. Thus it contains at least three faces of a four-set or all but at most two faces of a five-set, with any two omissions sharing only one point. To see the latter, if zab and zac were missing on z,a,b,c,d, then zd,ad,bc would suffice. Three omissions contain two sharing a side, since three packed triples on five points are impossible.

## Inactive indices

Call a point free if it is outside the active groups, is unmatched and is different from x. For each inactive endpoint u, either it has a free neighbour in the x-link of F, or it has at least two neighbours in one active single or at least three in one active mutual pair. Otherwise every active group can pay for the spokes at all its neighbours of u, since one prescribed spoke on a four-set or two prescribed spokes on a five-set can be purchased in an optimum. All remaining neighbours are inactive and already paid for. Dropping xu would save one.

We show that for each inactive matched pair u,v both endpoints have just the same unique free neighbour and no neighbours in the active groups. We use the exchange replacing xuv by xuα,xvβ for distinct α,β outside the inactive endpoints. To release a chosen neighbour in an active matched pair e_j replace T_j by one of its pages. No other fan member need be touched. The replacement process below uses at most one page per active group. These pages are pair-disjoint for different groups because the groups are disjoint off x. The new x-edges do not share a side with any such page as their inactive points belong to no active group.

If u has a free neighbour α, any free or active neighbour β of v different from α gives an augmentation. Each old block sees at most one new x-edge mark since u,v are matched together, and at most one page mark. The neighbour alternative for v then forces α as its only such neighbour, and the converse follows by symmetry.

Suppose neither endpoint has a free neighbour. Choose for each an active group with the required number of neighbours. In case of the same group choose distinct α,β needing at most one page. For a single this is automatic. For a mutual pair each endpoint sees at least three of its four matched points. Choose one of the two matched pairs both of whose points u sees. Then v sees at least one there, so select distinct points in this matched pair. Again the old marks number at most two per block and we augment.

If the two groups are different fix an index j in the first and k in the second and fix a page for each, as follows. For a single use its only index and choose two candidates from the available neighbours, possibly including its unmatched tip. For a mutual pair choose an index both of whose endpoints are available, and these are its two candidates. We will replace both T_j and T_k by their fixed pages even when a chosen neighbour is an unmatched tip. It remains to select one of the two candidates for each of α,β to avoid a three-mark obstruction on an old five-set.

For u the only old five-set that can see three marks from uα and the two pages must contain u and the tip s of the page for k. Thus there is at most one such block. Both candidate choices cannot give three marks there. If they are matched together they cannot both be in one block. Otherwise they consist of one endpoint of e_j and the tip of the page for j. If both are in the block their joining side is an unpaid page leg. Both edges to u would then make an unpaid triangle, impossible. Choose α without this obstruction. Choose β independently by the same argument. No old block sees both u and v, so the choices work together. This augments, a contradiction.

Thus the x-edges at inactive endpoints are separated from the active groups off x. The graph of those edges in the x-link has matching number the number q of inactive indices. Indeed any larger matching could replace all q inactive members, and all old marks to avoid are then a matching. It has vertex-cover number 2q or we could save a purchase. Its components are complete odd cliques. Explicitly, each matched pair has its single free neighbour as above. An edge between endpoints of two matched pairs with different free neighbours gives an augmenting path using those neighbours and both matched pairs. Thus each group having the same free neighbour is isolated from the others. If two points of such a group, including the free neighbour, are nonadjacent, buy all remaining spokes in that group to save one.

We conclude that F is a union of tight groups through x, pairwise disjoint off x. Each consists of an active single, an active mutual pair, or an odd clique in the x-link on inactive matched pairs together with one free point. These arguments up to here with R empty use only the maximal cardinality of the fan and the assumption of cover cost at least 2p. Thus they give the family inequality and equality classification when an entire maximum is a fan.

## Independence of the old choices

Change the chosen optimum in one old block B. For distinct matched indices i,j their membership in a common group is detected by at least two x-edges between e_i and e_j. In different groups there are none. Changing B alters at most one such edge as it contains at most one endpoint of each pair. Hence the grouping of indices is fixed. A group with at least two indices, when inactive, has a free point adjacent in the x-link to both ends of any of its matched pairs. At least one of these edges persists, so the point and the inactive type persist. Consequently the support of each nonsingle group is fixed.

For a singleton index with endpoints a,b, in every choice there is an unmatched point w with at least two of xaw,xbw,abw present. All x-edges incident to either endpoint other than xab must go to w. Suppose w changes to w' on altering B. Say b is outside B. No x-edge at b can change membership. Hence xbw is absent in the first choice and xbw' is absent in the second. This forces xaw in the first choice and xaw' in the second. The sides aw,aw' must be in B so these two membership signals are independent of all the other old choices.

Any H member xbz other than xab can be made to occur in F by choices outside B, since bz is either absent in R or can be left unpaid. Keep those choices and try both settings in B. Membership of xaw and xaw' in the respective settings forces z=w and z=w', impossible. Thus xb occurs only in xab, contrary to the minimum side multiplicity of H.

Hence the group point sets are fixed. When a singleton is sometimes active and sometimes inactive always use the full four-set as its envelope. The analogous envelopes of the other groups are the full five-set on an active mutual pair and the cone at x on an inactive clique. Every H member outside R appears for some choice. Indeed an x-edge has at most one old side and a page has at most two, which if both old are in different blocks. Hence these fixed envelopes cover the entire family outside R.

Each old block and each envelope has an optimum cover containing any prescribed one of its sides. For a cone, a rim can be bought along with all spokes other than its two endpoints. Thus if an envelope and an old block share any side we save a purchase, impossible. Without any such overlap, connectedness by sides forces R empty and just one envelope. The equality description of F=H then contradicts noncanonicity. This proves the proposition.

## Scope

If x occurs in R and a block through x admits a whole maximum at x, move that maximum into the prescribed fan. This deletes the entire block, since its maximum is maximal, and leaves the other blocks unchanged. A cone where x is a leaf instead loses one member of its maximum at x and leaves the smaller odd cone on deleting x and the other chosen leaf. The same procedure thus reduces an arbitrary tight fan residual to one with no x. It might create a four-point block from a cone with five leaves. The remaining open case of this method is when at least one four-point block survives the reduction.
