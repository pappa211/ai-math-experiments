# Double residuals at two prescribed members

Private ordinary argument, 14 December 2026 UTC. No formal verification. Use the smallest combined failure H, its rank h, and the assumptions of connected.md. Write H−T for deleting all members sharing a side with T. In particular each H−T has rank h−1 and cost 2h−3. Every pair-disjoint S,T in H belongs to some common maximum so R=H−T−S has rank h−2. Suppose R is tight, hence a pair-shadow-disjoint union of the allowed blocks. Then
\[
  \tau(H)=\tau(R)+4,\quad
  \tau(H-T)=\tau(H-S)=\tau(R)+1.
\]

## Disjoint point sets

**Claim.** If T and S have no common point then R cannot be tight.

No member contains a side each of T and S, since two such sides are disjoint. Write T=abc and for each side of T call a page a member other than T containing that side. Pages of T all belong to H−S. Each of the three page types is nonempty by minimum side multiplicity in H. Their tips may be points of S.

For two pages abx,acy with distinct tips, they cannot both be appended to any R maximum, since this would give a packing too large in H−S. Each R block contains at most one of a,b,c by completeness of its shadow. Thus any one page uses at most one side in any R block, with each side individually avoidable there. Failure of joint avoidance requires a block containing a,x,y where ax,ay cannot be avoided together. In particular xy is in this block and in no other.

If two types have a common tip x, say abx and acx occur, then every tip of the third type bc must also be x. Otherwise comparing bcy with these two pages puts xy in two different blocks, one using b and one using c. Now all three types contain x and symmetry gives just this one tip throughout. The resulting four faces on T and x cost two. At least one leg ax,bx,cx occurs in R, since otherwise their cost adds in full to that of R, contradicting the cost of H−S. Buying any such leg in its block optimum and the opposite T side at extra cost one covers the entire group.

If the three tip sets are disjoint, fix tips y,z of types ac,bc. Every tip of type ab must lie both in a block containing ay and in a block containing bz. Such blocks are fixed by these pairs and are distinct. They intersect in at most one point. Thus all three types are singletons by symmetry. The two legs from pages through any fixed terminal, for example ax,ay at a, are in one block and cannot be avoided simultaneously in its maxima. They can be purchased together in its optimum. In a cone such incident conflicts require two spokes, in a complete four-set there are no incident conflicts, and in a five-point block any two incident pairs fit a two-plus-three partition. Buying the opposite side bc at extra cost one covers the group. There are three different choices of terminal and hence three distinct choices of the block to be used.

Apply the same alternatives at S. Unless both groups have constant tips we may choose distinct required blocks, and so cover all of H for at most two purchases over the R budget. If both have constant tips choose one group as above, and simply spend two additional purchases for the other four-set. This costs at most three over the R budget. Either conclusion contradicts the displayed costs.

## One common point

**Claim.** R cannot be tight if T and S have one common point either. Here we additionally use that every maximum of H need not use any given outside pair when prescribed to contain one member. Equivalently every single pair is individually avoidable by a maximum of H−S and of H−T, by the extension transfer in B/extension/overlap.md and proof/Distribution/classification.md.

Write T=pab and S=pcd. Call a member using a side of each mixed. The mixed members are of the form pij with i in {a,b} and j in {c,d}. The T group is T together with all other members using a T side and no S side. Define the S group symmetrically. These two groups, the mixed members and R partition H.

Each R block contains at most one point of T and at most one of S. No cone block of R can be centered on a point of T or S. Indeed at most one of its leaves lies outside the union of T and S. Otherwise the pair of two such leaves has multiplicity one in R and cannot gain any further occurrence in H. On the other hand, a cone centered at a point of T or S can have at most one other point of this union among its leaves. We treat complete four-sets separately from cones.

Call two sides in an R block conflicting if equal or if no maximum packing of the block avoids both. At a terminal (any of p,a,b,c,d), distinct incident conflicting sides are possible only in a five-point block. They form disjoint pairs among the incident sides. In fact in a cone one can expose the leaf terminal and in a complete four-set one can omit the terminal. In a five-set two spokes conflict exactly when the face through the terminal and the two remaining points is omitted. Two omissions cannot share a side. Each such conflicting pair of spokes can be bought together in a minimum cover by a two-plus-three partition.

### Choices for one group

For T let P,U,V be the sets of tips of its three types of pages, written abx, pay, pbz respectively. The mixed pages are excluded. P is nonempty by minimum multiplicity. At least one of U,V is nonempty, since otherwise ab would be compulsory in H−S. All tips in U,V lie outside both T and S. A tip of P is allowed to lie on S.

As in the disjoint case, two pages of distinct types with different tips require their legs at the common terminal to be conflicting within a single R block. Two pages of the same type are not being compared here. We obtain the following alternatives.

1. If all three types occur then either all have the same singleton tip or the three tips are distinct singletons. This is the same two-block intersection argument as in the disjoint case.
2. If just two types occur, say P,U, their combined tip set is a singleton or consists of two tips with conflicting legs at a. Indeed fixing any tip on one side constrains all tips on the other side to that tip and its unique possible conflict partner. If two distinct tips occur across the two sets, doing this from each of them gives the assertion. The case P,V exchanges a,b.

Say P can be paid if all its pages can be hit by an optimum R cover. Distinct tips in the combined lists in the two-type case always allow this, using one block at a or b. In the three-distinct case we have a choice of two blocks, one at a and one at b. In the remaining common-tip case with tip x, P can be paid exactly when at least one of ax,bx is supported in R. If neither is supported then px must be supported. Indeed an optimum cover of H−S has just one purchase beyond the R budget, necessarily a side of T. This side has to be ab to cover abx, leaving the other pages to be hit by the R optimum.

When P can be paid, record the following two options.

* Buy pa,pb and pay P in one R block. This covers the T group and **all** mixed members.
* Cover the T group with just one additional side of T and purchases in a single R block. With two types one buys the base of the other type and pays P. With a common tip x and ax supported, use ax with pb, and symmetrically for bx. With three distinct tips use the two conflicting legs at any one terminal along with the opposite side.

The same facts hold for the S group with its opposite list Q of pages cdy.

### Unpayable lists

If just P cannot be paid, the T group can be covered by ab and a supported px in an R block containing p, as above. The first option for S uses a block at c or d, necessarily different. This costs at most three beyond R. The case of just Q is symmetric.

If neither can be paid, write x,y for the common tips of the respective groups. They lie outside the five terminals. Both abx and cdy have all their sides outside the R shadow. They are compatible with one another and with any mixed member. A mixed member uses at most one R side and so we could append these three to an R maximum, impossible. Thus there are no mixed members. Buy ab,cd, use an optimum R cover containing px, and buy py separately if necessary. Again three extra purchases suffice.

### Both lists payable

The first option in one group together with the second in the other would cost only three extra whenever their chosen R blocks differ. Thus all possible blocks for the first option in either group must be the same unique block D, as seen by fixing a second option on the other group. In particular neither group has three distinct tips. Label so that D contains a,c. It contains none of p,b,d. In particular all x in P have ax supported in D, and all y in Q have cy supported there. The respective lists of these sides have size one or two, with a two-element list consisting of conflicting sides.

We can always cover the T group by two purchases including pa without using an R optimum. If all tips are the same x, buy pa,bx. If the combined tips differ, the two types must be P,U since their common terminal supports the legs in D, so buy pa,ab. Symmetrically the S group can be covered by two purchases including pc.

Define
\[
 P' = \{x\in P: bx\text{ is unsupported in }R\},\qquad
 Q' = \{y\in Q: dy\text{ is unsupported in }R\}.
\]
If P' is empty then pay all bx within R optima outside D. Distinct such sides require distinct blocks since otherwise both their tips would also be together in a second block besides D. Thus one can buy pa,pb and use the second option for S in D, again costing three extra. Likewise Q' cannot be empty.

For use in the next comparison recall that the full list of conflicts of a side in a five-point block fits into an optimum (as in proof/FullBorder/full-border.md). Disjoint sides never conflict there. Centering at the fifth point, the two forbidden sides rule out a single matching of the other four points and the omissions at most one more. Thus a side has at most one distinct conflict at each endpoint. Two incident sides fit by the usual partition. When s=ij has two conflicts ik,jl, the omissions are ilm,jkm with m the remaining point and k,l distinct by the omission rule. Buying ij,ik,jl,kl covers every other face. In the remaining block types **any single conflicting pair** can be purchased together. On four points opposite pairs cover all faces, and in a cone two spokes can be bought together. The only other possible distinct conflicts in a cone are opposite pairs on four points, since its leaf count here is at most three.

We assert there are x in P' and y in Q' such that ax,cy can both be avoided by one maximum of D. Otherwise all such pairs conflict. If P'=P, fix any x in P' and buy all ax' for x' in P and all cy for y in Q'. These are among the conflicts of ax, so are affordable together. In the case of a block other than a five-set both lists are singletons, so only the single-pair purchase fact is needed. The possible one y in Q outside Q' is paid via dy in a different block. If P' is proper, it has size one. Fix y in Q' and buy all cy' for y' in Q and the required ax for x in P' via the conflicts of cy, paying the other P page via bx in another block.

These choices cover both P and Q in the R budget. Buy both spokes pa,pb for T and pay just one extra side for S. This last step is valid with any of the specified payments of Q. In a two-type group buy the base of the other type. If the three types have one common tip y and cy was used, buy pd, and if dy was used buy pc. This contradiction proves the assertion.

Now take the indicated x,y. The pages abx,cdy can be appended together to an R maximum, since their only R sides ax,cy are simultaneously avoidable. The only possible shared side would require x=c and y=a, excluded since ax=cy in that case. Consider any mixed member pij other than pac. Its only possible R side ij is not in D. Unless it shares an actual side with abx or cdy it can therefore be appended as well, impossible. Since x cannot equal d and y cannot equal b, a shared side requires x=c or y=a. Thus if x=c, all mixed members use pc. If y=a, all use pa. If neither, only pac is possible.

Cover the group corresponding to this common spoke by the two purchases including that spoke, and use the second option for the other group. This covers H for at most three extra purchases and contradicts tightness. The shared-point case is finished.

## Consequence

For all pair-disjoint T,S in H,
\[
 2h-6\ \le\ \tau(H-T-S)\ \le\ 2h-5.
\]
The lower bound buys all six sides. In each triangle residual, deleting the sides of any remaining member lowers cost by at least two. This does not exclude a tight subfamily of rank h−2 in other positions.
