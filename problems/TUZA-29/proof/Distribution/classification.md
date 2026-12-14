# Classification at slack one with a nonextendable member

Ordinary proof, frozen 2026-12-14. No formal verification. The classification only assumes the canonical decomposition of the specified residual, as in B/canonical-lift.md. It is independent of the earlier arguments in nonextendable.md and unique.md.

## Statement

A member means a triple of points, and a resource means a pair of points. Packing means pair-disjointness. Covering is by resources. Let F be a finite family with packing number n and cover number 2n−1. Say that T in F is nonextendable if it lies in no packing of size n. Write R for the members with no pair in common with T.

An allowed block is a cone (all triples consisting of a fixed apex and two of an odd set of at least three leaves), all four triples on four points, or all triples on five points except at most two, with any two omissions meeting in exactly one point.

**Theorem.** Suppose T is nonextendable, and R is a union of allowed blocks with pair-disjoint shadows. Then F is the pair-shadow-disjoint union of allowed blocks and the following single component, with ab,bc,ac the pairs of T.

- A cone at a with leaves b,c and a nonempty odd set X.
- A cone at c with leaves a,b and a nonempty odd set Y.
- For either cone having just three leaves, the triple formed by its leaves may additionally be present.

Here X and Y are disjoint from one another and from a,b,c. The cones have exactly T in common. Conversely every such F has the stated parameters and T is its unique nonextendable member.

In particular the residual hypothesis holds whenever all proper subfamilies satisfy the inequality and every proper tight subfamily is a union of allowed blocks. Indeed ν(R)≤n−2 by nonextension and τ(R)≥2n−4 by buying T's three pairs. The inequality on R forces equality in both.

## Block facts

Each block has complete pair shadow on its points, so no R block contains two terminals (points of T). Each block has τ=2ν. In a cone with 2r+1 leaves the packing number is r by matching leaves. A cover omitting s spokes needs at least binom(s,2) rims, giving cost at least 2r, attained by all spokes except one. On four points no two members coexist, and two opposite pairs cover. On five points two pair-disjoint triples meet in one point, and no third can be added. A packing of two exists by centering at a point and taking a perfect matching on the remaining four points. Of three choices at most one is spoiled by the omissions since two omissions through the center meet only in the center. A two-plus-three partition gives a four-pair cover. Three pairs meet at most eight triples since two must be incident. To meet eight there must be exactly one wasted incidence, so they form a path of two edges and one disjoint edge. Then the two missed triples share a pair, impossible.

Every single pair can be bought in an optimum block cover. For a cone rim buy it and every spoke except those incident to its endpoints. Every single pair can be avoided by some maximum packing. In a cone expose a leaf on the given pair, in a complete four-set omit a marked endpoint, and on five points center outside the marked pair. The mark and omissions forbid at most two of the three matchings.

At a terminal i and two distinct outside points x,y, identify x and y if the pairs ix,iy cannot both be avoided by an R maximum. Independently chosen block maxima and the single-pair fact show that these pairs must belong to the same block. The following list proves that identification, including equality, is an equivalence relation. Denote the class of x at i by i(x).

- At a cone apex all leaves form one class. Its entire set of spokes costs just one more than the block optimum. Every proper subset can be bought optimally.
- At a cone leaf, or in a complete four-set, all classes there are singletons since one can omit the terminal from a maximum packing.
- In a five-point block, ix and iy are unavoidable together precisely when izw is omitted, where z,w are the remaining points. Any packing of two uses i. Conversely if izw is present it packs with at least one of xyz,xyw. The omission rule makes the identified pairs of tips disjoint. Both legs of such a class can be bought together in a minimum cover using the two-plus-three partition.

In particular any set of legs within one class at i can be bought at zero extra cost unless it is the entire set of spokes of a cone at i, or a single pair outside the R shadow. In either exceptional case one extra purchase suffices. Call these two possibilities costly. Buying a whole costly class affects no block other than its cone, if any. Choices at distinct terminals use distinct blocks. Two distinct tips cannot be identified at two different terminals since the pair of tips would then be in two different R blocks.

Since R is tight, the inequalities in the statement give
\[
   ν(R)=n-2,\qquad τ(F)=τ(R)+3.
\]

## Projecting the pages

For each ij in T's pairs let P_ij be the tips x outside T with ijx in F. Call these members pages. All three sets are nonempty, since otherwise the other two pairs of T and an optimum R cover suffice. For a page ijx use the projected edge from i(x) to j(x). This is a simple bipartite graph for each pair of terminals, because two tips cannot be identified at both. Classes at different terminals are treated as distinct vertices.

There is no matching of three projected edges, one of each type ab,ac,bc. Such a choice has distinct tips, so the pages are pair-disjoint. At each terminal the two chosen legs can be avoided simultaneously by an R maximum, by definition of the classes. Different terminals impose conditions on disjoint sets of R blocks, so all three pages can be appended to a single R maximum, impossible.

We repeatedly use two cost tests.

1. If all pages of one type can be covered within the R budget, buying the other two pairs of T is a contradiction.
2. If at one terminal i all pages of both incident types can be covered at total extra cost at most one, buying the opposite pair of T is a contradiction.

Both tests cover T itself.

## Case 1. No page type has a common endpoint in projection

Choose two disjoint projected edges of type ab with endpoints A_1,B_1 and A_2,B_2. Such a pair exists since pairwise intersecting edges in a bipartite graph have a common endpoint. For each h=1,2 there exist ac edges avoiding A_h and bc edges avoiding B_h. Every edge of the first set must meet every edge of the second set at c by the no-matching condition. Thus all these edges use a single class at c, called C_(3−h).

These two classes C_1,C_2 are distinct, since otherwise all ac edges would use one class at c. Every ac edge must consequently be A_1 C_1 or A_2 C_2, and both occur. Likewise the bc edges are B_1 C_1 and B_2 C_2. An ab edge must intersect both disjoint pairs of edges A_1 C_1 with B_2 C_2, and A_2 C_2 with B_1 C_1, in the sense of hitting at least one endpoint in each pair's union. Thus there are exactly the two original ab edges. The projection comprises two disjoint triangles.

In either projected triangle the three page tips are all equal or all distinct. Exactly two equal would identify distinct tips at two different terminals. In the all-distinct case every leg of the three pages is supported in R, and at each terminal the two legs there can be bought together optimally by the block facts. If both triangles have distinct tips, cover the two ab pages by buying the first one's a leg and the second one's b leg in the R budget, contrary to test 1. If just one triangle has distinct tips, buy its two legs at a optimally, and the single a leg of the other triangle at extra cost at most one, contrary to test 2.

Both triangles therefore have constant tips. Each terminal has just two relevant legs, and neither can be supported in R by test 2. This is the stated component with two singleton sets X,Y and both optional triples present.

## Case 2. A page type has a common endpoint

After naming the terminals, all ab edges use one class at a. Put X=P_ab. By test 1 the a legs of X must be an entire costly class. Thus X is either a singleton whose a leg is unsupported, or all leaves of a cone at a. In the latter case the b legs of X are all unsupported too. Otherwise an optimum R cover can buy one supported b leg and the a spokes at all other tips, contradicting test 1. In the singleton case the same conclusion follows directly from test 1.

Let P be the ac tips outside X. This is nonempty by test 2 at a. If X is a singleton, let Q be the bc tips outside X, also nonempty by test 2 at b. If X is a cone's leaf set, let Q be all bc tips. For each z in Q some ab page at x in X avoids b(z) in projection. In the singleton case this follows from the unsupported b leg. Otherwise all b legs of X are unsupported and distinct, and |X|≥3. Every ac edge from P avoids a(x), hence must have c class equal to c(z), since a matching of all three types is impossible. Thus P and Q lie in a single common class at c.

The c legs of P must form a whole costly class. Otherwise buy them within the R budget and buy the a legs of X at extra cost one, contradicting test 2 at a. The c legs of Q must also form a whole costly class. In the singleton X case use test 2 at b with the single b leg of X. For larger X use test 1 on bc. Therefore P=Q=Y for one whole costly class of tips Y at c, disjoint from X. In particular when |X|≥3 there are no bc tips in X.

All ay and by for y in Y are unsupported in R. If ay were supported, pay for it in its block and cover the remaining ac pages with tips in Y by buying just the c legs at Y excluding y, at zero extra cost. Then cover all a legs of X for one extra purchase, contradicting test 2. The block of ay is separate from the cone of X if that cone exists, since y is outside X. For by argue in the same way with test 2 at b when X is a singleton and test 1 on bc otherwise.

It remains to consider the ac and bc pages with tips in X. If |X|≥3, only ac pages are possible there. All of X must occur for ac, since otherwise their a legs could be paid for in the cone at a within budget. Buying the c legs of Y for one extra purchase would then contradict test 2 at c. Furthermore every cx with x in X is unsupported, since a supported one would let us pay that leg, buy the a spokes at X excluding x, and again cover the c legs of Y for one extra purchase. This uses different blocks since X and Y are disjoint.

If X={x}, at least one of acx,bcx must occur, and cx must be unsupported. Otherwise all pages at c would be covered at extra cost at most one by buying the c legs of Y and, if needed, buying cx in a separate block within its optimum. Exchange a,b if necessary so that acx is present. The other page bcx is optional.

This gives exactly the two cones in the statement, with any optional leaf triple as specified. All added legs outside the indicated cone blocks are unsupported in R, ensuring the required pair-shadow separation from every remaining R block.

## Converse

Write |X|=2r+1 and |Y|=2s+1. In the special component the two cones, including their optional triples if present, have ranks r+1 and s+1. Their union has rank r+s+2. This is an upper bound by splitting any packing between the cones, and is attained by choosing abx and bcy for x in X, y in Y, then matching the remaining leaves of X at a and of Y at c. With T in the packing only r+s further members fit. Any other member extends to a maximum. For a triple on a and two X leaves choose x outside them and match the designated pair. The same works for c and Y. In the construction one may replace abx by acx, or bcy by acy, separately. For the optional bcx use acy instead of bcy, and for the optional aby use acx instead of abx. Every member of an unrelated block extends to its own block maximum, directly by the leaf matching description or the complementary-pair choice in a five-set.

Buying the three pairs of T and the old cone optima costs 2r+2s+3. Conversely every cover must buy at least one pair of T. If just one is bought, add the lower bounds for both cones, subtracting their shared purchase once. If all three are bought, each cone must spend at least one more than its own optimum, since the two spokes and their rim cannot all lie in an optimum. This follows from the omitted-spoke count, also valid for a closed four-set. If two are bought, one of the two cones buys a rim and an incident spoke and hence again spends at least one more than its optimum. In all cases the cost is at least 2r+2s+3. Add the unaffected tight blocks, completing the proof.
