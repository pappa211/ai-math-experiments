# Excluding a tight rank-one-smaller union of four- and five-point blocks

Private ordinary proof, 14 December 2026 UTC. This is a conditional reduction, with no proof-assistant verification. Terminology follows [the canonical lift](../../B/canonical-lift.md).

## Statement

Let H be a finite triple family with ν(H) = h, τ(H) = 2h, critical under deletion of a member. Suppose every set of at most two pairs is avoided by some maximum packing of H. Then H has no subfamily R of rank h−1 which is a union of blocks with pair-disjoint complete shadows of the following kinds.

- All four triples on four points.
- All triples on five points with at most two omissions, the two omissions when present meeting in just one point.

In the second kind, include any further members of H on those five points in R. This does not change the block rank. No connectedness assumption or simultaneous purchase of all three sides of a member is needed.

## Block facts

Call a pair old if it belongs to a block, bare otherwise. Each external member (a member of H outside R) has at most one pair per block. For pairs in one block, call equality a conflict and call distinct pairs conflicting when no maximum block packing avoids both. Every single pair is avoidable.

On four points the rank is one, and distinct pairs conflict exactly when disjoint. A pair and its opposite cover the block.

On five points the rank is two. Two packed triples meet in one point, and a third would have to meet each in at most one, impossible on their five-point union. To see the lower bound, fix a center and take the two triples from any perfect matching of the remaining four points, adjoining the center to each matched pair. There are three choices of matching and at most one is spoiled by the omissions, since two omissions through the center correspond to complementary matched pairs. Centering at the fifth point avoids any two disjoint marked pairs after excluding at most one further matching. This also gives single-pair avoidance. Incident pairs ab, ac conflict exactly when ade is omitted, where d,e are the two remaining points. Indeed, any two packed triples use all five points, so avoiding the marks requires ade. If present, it packs with at least one of bcd and bce, since they cannot both be omitted.

For each pair s, all pairs conflicting with s together can be bought within twice the block rank while covering the block. On four points this is the opposite-pair cover. On five points at most one distinct conflict occurs through each endpoint of s, since two requisite omissions would share a pair. For zero or one distinct conflict, partition the points into a triple and a pair so that the triple contains the specified pairs. Its three internal pairs and the remaining pair cover. With two distinct conflicts, write s = ab and the other pairs ac and bd. Here c and d must be distinct since equal choices would force omissions sharing a pair. The omissions are ade and bce. The four pairs ab, ac, bd, cd cover every remaining member.

## Reduction to one old pair

Two external members either share a pair or have conflicting pairs in a common block. Indeed, otherwise maximum packings in all blocks could be chosen independently to avoid their pairs, so appending both would give h+1 packed members. If an external member has at least two old pairs, buy all conflicts of each of its old pairs in the corresponding block and cover the remaining blocks at twice their rank. Add the at most one bare pair of the member. The comparison just proved shows that every external member is hit, at total cost at most 2h−1. Hence each external member has at most one old pair.

No two pairs can cover the external members, since a maximum avoiding them would be contained in R. If all external members are bare, any two must share a pair. Given distinct abc and abd among them, every other such member contains ab or cd, contradicting this prohibition. With at most one member the prohibition fails directly.

## Two tips at one block

For a block B let its pages be the external members whose unique old pair belongs to B. Write each as s+x, with label s in B and tip x outside B. A member external to R that is not a B-page must share a bare pair with every B-page. In particular, if B has pages s+x and t+y with distinct tips x,y, then every external member outside the B-pages contains xy.

We show in this case that all B-page labels are payable together within the block budget. Labels of pages at different tips must conflict since they cannot share a bare pair. Thus s and t conflict and every label conflicts with at least one of them. For s = t the block fact above suffices. For distinct s,t on four points their only conflicts are themselves and each other.

On five points, all B-page labels meet pairwise, since disjoint ones neither conflict nor allow shared bare pairs. Write s = ab, t = ac, so ade is omitted. Every other label either contains a or is bc. Among labels through a only s,t conflict with either of them, by uniqueness of an additional conflict at a given endpoint. For bc to conflict with s or t would require omission of bde or cde, impossible alongside ade. Hence only s,t occur, as desired.

Cover all blocks within budget including those labels and add xy if necessary. This costs at most 2h−1, a contradiction. Thus each block having pages has a unique tip.

## A common tip

Fix any block with pages and let its tip be x. Every external member contains x by the bare-pair comparison. Form a simple graph L with edges uv for xuv external. In particular, each old label in any block with pages is opposite x. Indeed if a page with old pair xu had another tip y, every external member would also contain y by the same unique-tip argument at its block. Then xy alone covers the external members.

If the edges of L meet pairwise, the endpoints of one edge cover L and the two corresponding pairs through x cover all external members. Otherwise choose disjoint edges ab and cd. Their pages can only compare by conflicting old labels. Thus they are opposite pairs in a full four-point block B. Every external member outside the B-pages would have to share a bare pair with each of xab and xcd, so its edge in L would join {a,b} to {c,d}. This edge itself belongs to B, impossible. Consequently all edges of L lie on these four points.

A missing edge of L would leave the other two vertices as a cover, again impossible. Thus L is complete, giving all ten members on a,b,c,d,x together with B. These ten members have a cover of size four by a two-plus-three partition. Delete any one of the ten. Three covering pairs cannot meet the remaining nine, since that would require three pairwise disjoint pairs on five points (each covers at most three members and two incident pairs would duplicate a hit or lose an incidence). The remaining old blocks use disjoint shadows from this five-set, since its new pairs through x are bare. Therefore this deletion leaves the total cover cost unchanged, contradicting criticality. ∎
