# Independent review of proof/EligibleRestore/books.md

The pre-reading argument is in independent.md. This file audits the submitted proof as read on 14 December 2026, lines 1–94. The scope and the part of the proof needed for certification are separated below.

## Verdict and shorter proof

The statement is correct. Lines 1–27 suffice after adding the following exchange. It eliminates all demands, including a single demand in isolation. Thus no bound on the number of demands carried by one diamond is needed.

Use the writer's notation. A demand at v in T=vab gives a diamond with centers v,r and leaves x,y. The active lists on va and vb are nonempty and contained in {x,y}. Consider

    ((C ∪ B) ∖ {va,vb,vr}) ∪ {vx,vy}.

These are three different removed purchases and two previously unpaid edges. Every triangle in F uncovered by deleting vr is a page of this diamond and is now covered by vx or vy. Since ab is retained, a triangle using either of the removed bases and still uncovered must use exactly one such base. Take va. A triangle on va with both other sides in F outside C was active, hence is covered by vx or vy. The only new possibility has third vertex r and requires ra ∈ F outside C. But choose any active tip t for va. Then rt belongs to the diamond and is unpaid, and at is unpaid by activity. Hence ra cannot also lie in F outside C, since C covers the F triangle rat whenever ra lies in F. The vertices are distinct since va lies in B and vr,vx,vy in F. The same argument covers vb. This saves a purchase, contradicting minimality.

It follows that every member of X has either a three-page book assigned to it or diamonds assigned on at least two different leaf pairs. An assigned book belongs to at most one member of X because the shared pair of leaves determines a side of that member. If b_s denotes the number of s-page books in F then

    e ≤ b₃ + floor(b₂/2)
    2ν(G) − τ(G) = r − e ≥ ceil(b₂/2) + ∑_{s≥4} b_s.

Both coefficients in the bound on e are sharp, also under connectedness by triangle edge sharing in G.

* K₅, with any single chosen triangle abc, has ν=2 since three edge-disjoint triangles would leave a single edge, contradicting parity of residual degrees. The complement of the four-edge cover abc plus the opposite edge is K₃,₂. Three edges could cover at most nine of the ten triangles. The residual F is a three-page book.
* Take two K₄'s on abpq and acrs sharing only a, and add bc,bt,ct with t fresh. Put X={abc}. Apart from abc all triangles lie in one K₄ or equal bct. The subgraphs consisting of the K₄'s and bct have disjoint edge sets and require 2+2+1 purchases, achieved by ab,ac,bc,pq,rs. They allow a packing of size three. Including abc bars bct and allows at most one face per K₄, so ν=3. Here F consists of two diamonds and the unsupported edges bt,ct.

## Adversarial checks on the submitted argument

* Lines 15–21. Removing the selected bases from the hypothesized minimum cover leaves a cover of F. Conversely adding those bases to any optimum of F covers G. This verifies the optimum value and the freedom to pick the stated C. Distinct tips on incident bases supply disjoint witness triangles. No edge of F can conflict with a retained member of X. A component with no demanded edge is free, and unsupported F edges impose no restriction. Every K₄ has at most one T vertex, so its opposite face is free even if two active spokes meet that vertex.
* Lines 23–27. With a center in T a book contains just one T vertex, so to use both available demands there it must be centered at the common vertex. A tip of the book at the common vertex can see two active spokes on only a single page, leaving a different page free. If a blocking book has no center in T, all its leaves belong to T. In the one-pair case, blocking at the other vertex would require both distinct active tips to be the centers of the assigned diamond, making that vertex a third common neighbor of the centers. This contradicts the component condition. At fixed v the two-element leaf sets of diamonds centered at v are pairwise disjoint because different components cannot share a spoke. They and the remaining singleton vertices form a partition. Each pair of active tips on the two arms belongs to one class, and nonemptiness places both entire lists in a single class. The lists admit distinct choices by line 19, so the class is a diamond. This verifies the needed premise of the shorter exchange.
* Lines 31–43. The proposed same-center test uses the triangle-free graph F outside C correctly. The arms to omit are distinct since X is a packing. In the two-center test, the check against an unpaid third side of a triangle involving cr is precisely the check that already works for one demand. The active lists at a agree because the four diamond spokes are unpaid, a fact that uses the fixed C.
* Lines 47–60. In the simultaneous exchange s must mean an active tip, as specified by the surrounding convention on pages. All four outside spokes run between V and its exterior. Only y has two outside spokes on it in either comparison. Repeated outside spokes require equality of the corresponding two tips. A second assigned diamond on x,z could block the T exchange only with centers a,s, making y a third leaf. The second comparison using xya is legal because ax and ay are unpaid. I find no missing obstruction.
* Lines 64–66. The outside-tip argument uses rj disjoint from xz and yz. The remaining two omitted bases meet but leave xy purchased. If a is the sole exterior tip then za is unpaid and an occurrence of c or r on one list really gives a third active tip for ca or ra.
* Lines 70–84. The shared x prevents the center pairs of K,L from intersecting. The comparisons excluding a center in S are valid by uniqueness of the component containing the x spoke. The final symmetric claim concerning z and x uses at least the two centers of L plus b as active tips of xz. A hypothetical X′Z′p then has either singleton or double identical lists on the arms to p. The singleton case is excluded by the elementary cover replacement, so no book can be assigned to this member, and its demand at p would indeed force a third diamond. These are all conditional checks, since the shorter exchange excludes the starting hypotheses.
* Lines 88–94. The signs in the sum and the one-to-one pairing are consistent. The demand of W and the two active tips of its arms fix the side of V. A W with its assigned diamonds on one pair cannot itself be a positive term.

No substantive gap was found. The simplification above avoids reliance on any of lines 29–94.

## Relevance and scope

This excludes a strict failure with the specified residual shape, joint minimum-cover premise, and exact packing additivity. No extremality of G or maximality of X is needed. In fact the proof by zero demands needs only the absence of the single-member two-page augmentations in line 21, under which the inequality still follows using ν(G)≥ν(F)+e. This is an ordinary finite simple graph argument. The dual obstruction of a center and a third common neighbor uses all triangles of the graph. The result alone proves neither a reduction of general strict minima to this residual shape nor a classification of equality. It does not address one-page components, arbitrary higher-rank components, or the general positive packing-surplus case.

