# Initial mechanism, 2026-12-14

Independent attempt before reading campaign notes.

Fix a maximum triangle packing P. Let R be the remaining edges. A witness for e in P is a triangle using e and two edges of R. Call e forced if it has a witness. R is triangle-free. Each member of P has zero, one or three forced edges. Indeed witnesses on two different sides must intersect, since otherwise they replace one member by two. Their third vertices must then coincide. That vertex has R edges to all three corners, provides the third witness and is unique.

Choose a two-edge deletion per member. For a member with zero or one forced edge, keep exactly one unforced side and delete the other two. For a member with three forced edges and witness vertex d, choose a corner a and delete ad and the opposite side. In either case all witnesses and the member itself are hit.

**Decisive claim to test.** In every graph there exists a maximum packing and a choice of these deletions hitting each triangle using edges of two or three different members.

If true, the union of the deletions covers all triangles by the preceding classification and has size at most twice the packing number. Failure for one particular packing need not disprove the claim.

First avenue for proving the claim. In a graph without K4, focus on members with one forced edge and write them as xba with xb forced. Choosing to keep xa or ba assigns xb to x or b respectively. If kept sides xa and xc form a triangle with ac in R, the corresponding forced edges must both contain x, with a unique common third vertex y for their witnesses. To see this, any witness using ac would yield a K4, and disjoint witnesses would augment using xac. If the forced edges were disjoint, intersecting witnesses would require three R edges across the two forced edges. At least two of the four possible cross pairs are unavailable in R because they are packed or would complete a K4 at x. When both forced edges avoid x, one of the three required cross edges adjacent to ac also completes a K4. Thus the remaining conflict is local to x and y. Test whether an unsatisfiable family of such orientation constraints forces an augmentation. Also examine the external assumptions of this reduction separately.
