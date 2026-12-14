# Extending two members or a member with a forbidden side

Private conditional proof. The proposed classification below is an extra premise under investigation. The transfer here does not amount to an exclusion of the resulting obstruction.

## Inputs

H is the smallest combined failure in [the family reduction](../canonical-lift.md) and [the rank reduction](../rank-neighbor.md). Thus its pair-sharing graph is connected, all supported pairs occur at least twice, τ(H)=2h for h=ν(H), and H is member-critical. Every proper subfamily satisfies the inequality, and all its tight subfamilies are allowed block unions. Deleting all members using two specified sides retains rank h. For a member S of H write H−S for the subfamily avoiding all its pairs. This has rank h−1 and cost 2h−3. For a supported pair e the family H−e has rank h and cost 2h−1.

**Conditional input.** If a family F has τ(F)=2ν(F)−1 and T belongs to no maximum packing, and all its proper subfamilies satisfy the inequality with equality only on allowed unions, it splits into canonical blocks and an active piece W(T) with pair-disjoint shadows. For T=abc the active piece is the union of the cones at a over {b,c}∪X and at c over {a,b}∪Y. Here X,Y are disjoint nonempty odd sets outside T. The extra fourth face of either cone on just four points may be present. All other blocks remaining in this split are called ordinary. This is the claim to be tested. It suffices here that it hold for H−e and H−S.

Some easy observations follow from this input. In either case each cone in W must have just three leaves. A pair of leaves of the cone at a, except bc, has degree one in F when |X|≥3. At most two vertices of that cone belong to the removed pair e, or at most one to the removed triple S since all pairs in the cone are supported. Among five or more leaves there are therefore two outside the removal, distinct as a pair from bc. Their multiplicity in H would still be one. The same holds in the other cone. Thus W has five points a,b,c,x,y with all pairs except xy in its shadow. Its mandatory members are
[
 abc, abx, acx, acy, bcy,
]
with optional bcx,aby. It has rank two, cost three. In fact the first and last spoke pairs ax,cy force two different pages to be hit beyond the central member if just one of its sides is purchased. More explicitly, after buying ab one must still hit acx and bcy, after buying bc one needs abx and acy, and after buying ac one needs abx and bcy. Each indicated pair of members is pair-disjoint. The central three pairs cover, and a packing of three on five points is impossible. Every pair of W is payable in an optimum. For p in T, the opposite T-side along with px and py covers even the full seven members.

## A prescribed member and one forbidden pair

Suppose U is a nonextendable member of F=H−e. Every supported pair of F is avoidable by a maximum of F, by simultaneous two-side avoidance in H. This descends to every block and W(U) by additivity. A missing optional face bcx of W would force ax in every maximum, since the only possible two-member packing uses one x-page and one y-page. Likewise absence of aby forces cy. Thus all seven members are present.

Every member through e must have both legs in W. In fact any ordinary block sees at most one leg, since otherwise it would support e. If W saw at most one as well we could append the member to a maximum of F. The only possible e with two legs in W is xy. Every restored member is inside those five points. There is at least one such member. Now W with the added members is an eight-, nine- or ten-member family on five points at cost four, since no interaction with the ordinary blocks has been introduced. A cost-four family on five points cannot have two omissions sharing a pair. Indeed if they are ijk,ijl, the three pairs im,jm,kl with m the remaining point cover the rest. Consequently the enlarged piece is an allowed block. This contradicts the choice of H. We deduce that every member U can be extended in H while avoiding any single pair outside U.

## Two prescribed members sharing no pair

Suppose T,S form a pair-disjoint pair with no common maximum. In H−S the member T is nonextendable since a maximum has size h−1. Similarly S is nonextendable in H−T. Write K for the double residual avoiding both. In the proposed structure the only members of W(T) are T and pages of T. Consequently H−S is K together with W(T), with pair-disjoint shadows. Likewise H−T is K together with W(S). We have ν(K)=h−3 and τ(K)=2h−6. Both active pieces are as above.

If T and S have disjoint ground sets, no member can use a pair of each and the three pieces exhaust H. A common supported pair of W(T),W(S) would save one purchase by its eligibility in both. If no such pair exists, pack both pieces fully alongside K for h+1.

Otherwise let T∩S={p}. Since S is independent in the shadow of H−S and every T vertex sees all four other active vertices in W(T), neither extra tip of W(T) belongs to S. If bcx were absent in W(T), both bx and cx would have degree one in H−S. To raise both multiplicities requires that x be in S or both b,c be in S, impossible. Similarly aby is present. Thus both active pieces have all seven members. Their common ground consists of p and at most two common extra tips. Their only possible shared pairs are the spokes from p to those common tips. Each of these pairs can be avoided singly in a two-packing of either piece, by taking the page with that tip over the opposite side, and a page with the other tip over another side. Assign the at most two common pairs to distinct pieces for avoidance. This packs four members plus K, again too many. Mixed members on a pair of each of T and S need not be covered or included for this packing contradiction.

We conclude under the stated premise that every pair-disjoint pair of members extends to a maximum. Moreover each T extends avoiding every prescribed outside pair separately. These are strengthening statements at a smallest combined failure. They would not conclude the proof. The Paley family has both sorts of flexibility with substantial positive slack.
