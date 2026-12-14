# C4. Removing the complementary spoke exception in C3

Assume the hypotheses of C3 except for its last condition on be. We use the preliminary observations of C3, including the block hypothesis, reciprocity and intersection rules. A conflict between spokes of different owners means they have a common base endpoint, their private tips agree and their centers are joined by a free edge or a packed spoke. We will call this last edge the color edge of the conflict. The conflict graph restricted to unpaired owners is denoted D0. For now all packed spokes are allowed as color edges.

As in C3, take all bases. In each reciprocal pair we will choose two spokes, either both gain spokes or both spokes of one owner. This handles all triangles involving a spoke from each member of the pair unless both gain spokes were taken and the complementary edge is present and not a base. We only take both gains when that complementary edge is absent or a base. We will also mark some spokes of unpaired owners for selection. The goals are the following.

- Any conflict involving a surviving reciprocal spoke is covered by the choices in the reciprocal pairs or by a marked color edge.
- At most one spoke per unpaired owner is marked, and its mate is isolated in D0.

These conditions suffice. Form D as in C3 on the unpaired owners by excluding color edges chosen in reciprocal pairs. The two-step and final forest arguments of C3 are unchanged. In the isolated-pair step, if an owner has a marked spoke, choose that spoke. This is possible since its mate is isolated in D0 and hence in D. The classification of remaining triangles in C3 applies after disregarding already covered triangles.

## 1. Localizing a difficult pair

Write a reciprocal pair A as I with base ab and J with base de, both centered at c, with tips d and a respectively. Thus ad,bd,ae are free. If be is absent, free or a packed base, make the choice already proved in C3. Suppose now be is a packed spoke. Interchange the two owners and relabel if necessary so its owner L has center e, base bp and tip r. The vertex p is outside S={a,b,c,d,e}, since all the other possible edges from b to S are already packed by I or free. The tip r is outside S or equals d, since br is free.

The C3 argument excluding a conflict at ce still works. The only additional possibility in that proof would be a spoke eb centered at b, impossible by the orientation of L. At cb the sole extra possibility is the owner L itself with r=d. In the latter case we will delete both spokes of I. Thus the only remaining questions concern conflicts at ca or cd.

Suppose, first, that there is a conflict at cd. Its other owner K has base dt, center u, and tip a. Here u,t are outside S. Indeed the edges from d to S are already packed by J or free. We try to promote using the following blocks.

- The K4 X on S minus d.
- The cross triangle cdu and the two private pages dta and bpr.
- If cu is a packed spoke with owner R, also its private page.

The removed triangles are I,J,K,L and also R when present. All are distinct. In particular R contains c,u, and none of the other owners can contain both. Its third vertex is outside S, since c shares packed edges with every other member of S. Its page cannot contain any of a,b,d,e. Indeed any such vertex would have to be its tip, and if c is a base endpoint the corresponding edge from c is already packed. If c is its center, that edge from c is a gain spoke, forcing a reciprocal pair with I or J, whose partners are already fixed.

The K4 avoids the new pages. For dta this uses t outside S, and for bpr this uses r outside S or r=d. The page of R can contain at most c from S. The three edges of cdu also avoid the other new blocks. In particular if cu is free neither of the other pages can use it, and if cu is packed its owner's page avoids this spoke. The pages of K and L are disjoint since they have distinct tips and a does not belong to L's base. A possible intersection of the pages of K and R is excluded since R's page avoids both a and d. Thus the only obstruction is that R exists and its page contains the free edge pr of L. Its page cannot use br, as it avoids b.

If r=d this is impossible and there is no conflict at cd. Delete both spokes of I as promised, and this pair is disposed of. Otherwise r is outside S. In this case the same promotion works for a conflict at ca, using the K4 on S minus a, a cross triangle cau and a page at with tip d in place of dta. The same reasons apply. In particular r is now distinct from d and a, and neither lies in L's base.

Consequently for r outside S, each conflict at either ca or cd has color edge a packed spoke cu whose owner R has pr in its chosen page.

## 2. At most one controlling owner

The edge cr cannot be a packed spoke. If it were, the triangle cbr would have two spokes cb,cr and a free edge br. The two owners meet at the center c of I, and cannot be reciprocal because I is already paired with J. Their chosen pages are therefore disjoint. The page of I avoids br. If the other page used br, its owner of cr would have center c and tip b, forcing reciprocity with I by the gain cb, impossible. Thus the two owners could be replaced by their pages and cbr, an augmentation.

Every candidate owner R of the preceding section contains c and at least one of p,r since its private page contains pr. So R uses cp or cr. If R uses cr this must be its base, and its tip is p. In particular cp is free. Otherwise cp identifies a unique packed owner. Hence all conflicts under discussion for A have their color edge in a single packed owner R.

If at least two different colors u occur, R contains both corresponding spokes cu. It therefore has center c. Its two base endpoints must be p and a vertex v, with r its tip, since cr cannot be a spoke. In this case mark cp for selection. The owner R is unpaired since its gain cr is not a spoke.

## 3. The marks are admissible

For a mark cp the other color v actually occurs in a conflict at one of ca,cd. In particular va cannot be a packed spoke centered at a. If the conflict is at ca, va is a packed spoke centered at v. If at cd, the owner centered at v has tip a, so a packed gain va would require the partner to have center v by reciprocity.

Recall the three owners

    L   center e, base bp, tip r
    R   center c, base pv, tip r
    J   center c, base de, tip a.

There is a conflict at p between L and R with paid color edge ce in J. Suppose the mate cv of the mark has a neighbor in D0. Its owner M has center h, base vw and tip r. The two-step argument of C3 now applies at the middle owner R, with outer owners L,M. We spell out the applicability because L could be paired. The equal-color case e=h promotes exactly as in C3, removing J and adding its page as well, since that page avoids r. Otherwise the two color edges are ce and ch. The page of J avoids r since r is outside S. If ch is paid, its owner's page avoids r by the unpaired-gain argument of C3 using the unpaired owners R and M. In detail, if ch's owner contained r, one of cr,hr would be a spoke; if r were its tip one of those gains would be free. Both are impossible. The two color edges do not belong to any of L,R,M. As ce is paid and its owner has center c, a free ch cannot be in its page. Therefore the two-step replacement augments or promotes unless ch is also paid by the reciprocal partner of J, which is I. This requires h=a or h=b. The first is excluded by the observation about va. The second is impossible because br is free, whereas h is a center with tip r. We have proved that cv is isolated in D0.

Finally cp and cv cannot both be marked. Each mark would arise from a different reciprocal pair with center c and from an outer owner like L at the corresponding endpoint of pv. Apply the same two-step argument to these two outer owners, with R again in the middle. The two color edges are paid by members of distinct reciprocal pairs, each centered at c and each with page avoiding r by the local construction. Equal colors would require the same color edge in distinct reciprocal pairs. Otherwise their controlling owners are not reciprocal with each other. The two-step replacement again augments or promotes. Thus all marks are compatible.

## 4. Finishing the pair choices

Ignore conflicts already covered by a marked color edge. For each still undecided pair A, only the spokes ca and cd can have conflicts, and at most one color u remains across the two of them. If one of ca or cd is conflict-free, retain both spokes of that member of the pair and delete both spokes of the other.

If both have conflicts, the counterparts at a and d have the same center u and tips d and a respectively. They are distinct, since a single owner with base ad would contradict that ad is free. They are a reciprocal pair B. All of A's remaining conflicts involve these two owners of B, as a specified center and base endpoint determine a unique spoke. Conversely these are conflicts at the two gain spokes of B with exactly the same unmarked color edge cu.

If B used the absent-or-base complementary case of C3, both its gain spokes were deleted and A may choose either orientation. If B had a free complementary edge, C3 excludes these conflicts altogether. The case disposed of by r=d in section 1 also excludes a conflict at one of its gain spokes, so cannot occur here. In every other case B lies in the same two-sided situation as A, with no other unmarked conflict color and no other counterpart. Pair them and retain the member at a in A and the member at d in B. Both conflicts are then covered. This simultaneous rule is well-defined because all such dependencies are disjoint mutual pairs.

This proves both goals. Completing the selection on the unpaired owners as described at the start proves C4.
