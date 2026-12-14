# Uniqueness of a nonextendable member at slack one

Ordinary argument. Frozen 2026-12-14. Read nonextendable.md for the notation and the local claim about adjacent members. This is a conditional theorem, without formal verification.

**Claim.** Let F have τ(F)=2ν(F)−1. For each nonextendable T assume that R(T), the family of members sharing no pair with T, satisfies the pair-packing inequality and, when tight, is a union of allowed blocks. Then at most one member of F is nonextendable.

Write n=ν(F). If T is nonextendable then R(T) has packing number n−2, cost 2n−4 and the given decomposition, by the argument in nonextendable.md. If T,S are two nonextendable members they share no pair, by that note's local claim. We derive a contradiction.

## Two facts about the blocks

At a point b and marked pair bx in a block, all forbidden by with y≠x (no block maximum avoids both bx and by) can be bought in a minimum cover, even with one more prescribed pair bz of that block when z≠x. At a cone apex buy all spokes except bx. At a leaf or in a complete four-set there are no forbidden pairs, and any single pair can be bought optimally. For a cone rim, omit its two spokes and buy the rim and all other spokes. In the five-point block there is at most one forbidden pair, and a two-plus-three partition can buy any two incident pairs.

In a block B, every member S belongs to a maximum packing. Let D be the pairs used by every maximum packing of B containing S. For a complete four-set or a cone, D consists of the sides of S. In a cone match the two leaves of S, then take a near-perfect matching on the remaining odd set of leaves. To avoid any other prescribed spoke or rim, expose the appropriate leaf if still present. In a five-point block the partners of S are the triples formed by the complementary pair and one point of S. At least two are present, since two omissions cannot share that complementary pair. Thus D consists of the sides of S and the complementary pair.

## Forcing the cross pairs

Set R=R(T), and let B be the R block containing S. Name T=abc so B is disjoint from b,c, since no R block contains two of a,b,c. At least one member bcx with x outside T exists. Otherwise an optimal R cover plus ab,ac covers F. Fix any such x. We consider all other pages aby,acy with y outside T and y≠x.

For aby, one of the following must hold.

- The pair by is forbidden for bx in a common R block.
- The pair ay belongs to D in B.

Indeed, otherwise we could append bcx and aby simultaneously to an R maximum containing S, producing an F maximum containing S. The shared terminal b is the only terminal where these two pages could require avoidance of two pairs in the same block. The block B has neither b nor c and is asked to avoid only ay. Other single pairs are individually avoidable. For acy the same dichotomy holds with c in place of b.

Buy the forbidden by and cy within the R budgets. Blocks used at b and c are distinct from one another and from B. Denote by D' those ay in D with y≠x. If D' is contained in a minimum cover of B, add bc and ax to these optimal purchases. This covers all of F, contradicting τ(F)=τ(R)+3. The second block fact and the incident-pair cover facts force S=ade with x outside S, where B is a complete four-set or a cone with a a leaf. Indeed, in the five-point case at most two pairs of D are incident to a and can be bought together. At a cone apex the two spokes in S can be bought together. Otherwise two incident sides of S are required since any one pair is affordable.

For each j in {d,e}, at least one of b,c, say i, satisfies
\[
   aij \in F \quad\text{and}\quad ij\text{ is outside the shadow of }R(T).       \tag{1}
\]
If this fails for j, buy bj and cj whenever the corresponding pages occur. This is possible in addition to the forbidden purchases by the first block fact, since j≠x. Buy the other pair of D' in B. As before adding bc and ax now covers F at cost τ(R)+2. This proves (1).

For any i in {b,c} and j in {d,e}, the pair ij is supported in R(T) if and only if it is supported in R(S). In fact every R(T) member using ij avoids all pairs of S, since otherwise it would belong to the R(T) block B containing S, which cannot contain i. The reverse applies with T and S exchanged. Thus applying (1) in the other direction gives at least one eligible j for each i, as well as at least one eligible i for each j. A two-by-two bipartite graph without an isolated vertex has a perfect matching. Relabel to make bd,ce the eligible pairs.

## Augmentation

Append abd, ace and bcx to an R maximum. They are pair-disjoint since x is outside both S and T. The pairs bd,ce are unsupported in R. In B avoid ad and ae simultaneously by omitting a in the complete four-set or exposing the leaf a in a cone. The pairs bx,cx, when supported, lie in different blocks from one another and from B and are individually avoidable. All remaining pairs used in the three pages lie in T. We obtain n+1 packed members, impossible.

## Transfer

Let H be a smallest failure of the combined inequality and critical equality classification from B/canonical-lift.md. Every proper subfamily satisfies the inequality and every proper tight subfamily is a union of allowed blocks, by that reduction. Every R_H(T) has cost 2ν(H)−3 and rank ν(H)−1. Consequently, among the members pair-disjoint from a given T, at most one fails to occur with T in an H maximum. Thus the graph of non-coextendable pair-disjoint pairs of members has maximum degree one.

Also, for any supported pair e, deleting all members through e gives cost 2ν(H)−1 by criticality and restoring e, and rank ν(H) by the inequality. At most one remaining member U can force every H maximum containing U to use e. The same conclusion holds for deleting a single member instead of a pair. These are conditional consequences of the combined minimality hypothesis. No conclusion ruling out the smallest obstruction is claimed.
