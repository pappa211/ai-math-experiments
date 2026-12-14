# Common purchases and a sparse obstruction

Ordinary arguments under investigation in TUZA-29. They do not settle the numerical question. Write a side for a pair of ground points, and count common sides as conflicts. Write H−D for deleting all members that use a side in D and H∖P for deleting a list P of members. Set t=τ(H) and h=ν(H). Where all members of H have distinct notation, identify a member T with its set of three sides in side-set expressions.

## Starting assumptions

Suppose a family of cost t=2h has no subfamily of rank less than h and cost at least t−2. Shrink to a subfamily minimal at the same cost t. It still has rank h, still has the stated absence property, and deleting any one member lowers its cost by exactly one. Deleting any two sides leaves rank h, since it reduces cost by at most two. Each side has degree at least two. Indeed, a maximum avoiding the other two sides of a member must use its third side or else admit an augmentation. The member using that third side can be replaced by the original member, so each member extends to a maximum packing. In particular h≥2 by the absence assumption, and every member has a compatible member.

Deleting all three sides of T lowers rank, hence leaves cost exactly t−3. Thus for every T there are two covers of interest. The optimum A of H contains all three sides of T. The optimum C of H∖{T} has size t−1 and none of these sides. The next comparison only needs these facts for the T at hand, with t flexible.

## Removing the common purchases

Choose A and C to maximize their intersection. Write

    A = Z ∪ W ∪ T,     C = Z ∪ U,     Z=A∩C,     |U|=|W|+2.

The four parts Z,W,U,T are pairwise disjoint. Put J=H−Z, L=J∖{T} and M=J−T. Every member of L has both a U side and a side in W∪T. Every member of M has both a U side and a W side. Their costs are

    τ(J)=|W|+3,    τ(L)=|U|,    τ(M)=|W|,

by adjoining Z and, in the last expression, all sides of T to restore a cover. No optimum of L uses any side of W∪T, and no optimum of M uses any side of U. An optimum of L using a side of T would already cover J too cheaply. Either other exception, restored to H or to H∖{T}, increases the intersection.

Neither L nor M has a member whose deletion lowers its cost. Indeed, every side of such a member could occur in an optimum by restoring that member. In fact for any nonempty subset X of U, the residual L−(U∖X) has cost |X| and still has W∪T unpayable in any optimum, by restoring U∖X. The same holds for M with W and U exchanged. Consequently in every optimum of these residuals each payment has at least two private members, meaning members using no other payment of that optimum.

Select any one U label and any one W∪T label from every member of L. Use these as endpoints in a bipartite graph on U and W∪T. For any nonempty X⊆U its graph neighbors purchase all members of L−(U∖X), so there are at least |X|+1 neighbors. For any nonempty Y⊆W the same bound |Y|+1 holds on the other side by M−(W∖Y). In particular there is a matching covering U even after any one opposite label is excluded. A stronger structural conclusion is a tree on W∪T with one edge per u in U, both endpoints neighbors of u. To see this, take the complete graph on each neighbor list N(u). For any nonempty X⊆U the union of its complete graphs has graphic rank at least |X|, since the labels u within each connected component have at least one more neighbor than their number. A short proof of the needed independent-representatives criterion follows. In the graphic matroid, if a nonempty proper subcollection has union rank exactly its size, choose a forest of representatives for it by induction, contract this forest, and apply induction to the remaining lists. The rank condition in the contraction follows by adjoining the tight subcollection. If there is no such subcollection, choose any non-loop from one list, contract it, and apply induction since all proper unions had a unit of slack. Single-list cases are immediate. Here the resulting forest has |W∪T|−1 edges.

The tree encodes labels only. The corresponding original members can have additional common sides. Neither the tree nor the matching separates Z for packing purposes.

## The two smallest profiles

One always has |J|≥2τ(J)−1 by the two-private-member bound on L. At equality L has exactly two private members per u and no other members. For any labeling above the tree is forced by the two neighbors of each u. Each w has at least two incidents by the M bound. Thus the tree is either a path with two terminals as leaves, or a subdivided three-arm star with the three terminals as leaves. This follows by the degree sum in a tree with at most three leaves.

When W is empty, the forced form up to relabeling is

    T=abc,   U={ax,by},   J={abc,abx,acx,aby,bcy}

with x,y distinct and outside T. Indeed every remaining member is a page through a side of T. A side of U belongs to at most two such pages and must have at least two private pages. Thus both U sides are legs at T and both pages of each occur. Their endpoints in T differ since all three T sides need a page. Their tips differ or they would share a page that is private for neither. These pages exhaust L. The displayed J has cost three and packing number two.

If |Z|≥2 and the additional canonical classification of proper tight subfamilies holds, every z∈Z other than xy already raises rank to three on passing from J to H−(Z∖{z}). This family has cost four and rank at most three since every new member contains z. At rank two it would be a canonical union containing the connected J, which uses five points with no common apex. Only a five-point block can contain J, and the sole missing side of its shadow in J is xy.

## A bound when two simultaneous member deletions never save two

Return to a critical family of cost t, with every side of degree at least two, every member T contained with all three sides in an optimum A(T), and every member having a compatible member. Suppose also

    τ(H∖{R,S})≥t−1     for all distinct members R,S.

Call a side low if its degree is two, high if its degree is larger. Then every member has at most one low side. Otherwise dropping its two low payments in A(T) leaves T covered and at most two other members missed, which is impossible.

For any optimum cover D call a payment single if it has exactly one private member. Two single payments must have a member hit by those two payments alone. Otherwise dropping them misses only their two private members. The double hits thus required are distinct for distinct pairs of single payments. In particular at most one low payment is single, since two low sides cannot be in one member.

**Claim.** Write s=|H|−2t. Then s≥1. In every A(T) at most 3s payments outside T are high. Consequently any packing consisting only of members without low sides has size at most 3s+1.

Fix D=A(T). Let x be the number of single payments, d₂,d₃ the numbers of members hit twice or three times by D. Counting private members and using the double-hit observation gives

    2t+s ≥ 2t−x+d₂+d₃,     d₂≥binom(x,2),     d₃≥1.

In particular s≥0. The total excess degree above two among the payments of D is

    s+d₂+2d₃ ≤ 3s+2x−binom(x,2) ≤ 3s+3.

If T has no low side its own three payments contribute at least three units. If T has a low side, this is single since T itself is triply hit and the other member must be private by minimality. No second payment is single, since that low side has no double hit. Thus x=1, the excess bound improves to 3s+2, and the other two sides of T contribute at least two. In either case at most 3s high payments remain outside T. For a packing of members with no low side, choose T in that packing and charge all the others to distinct high payments outside T.

Suppose s=0. Every member must have a low side. Otherwise choose a compatible T and cover by A(T), which has only low payments outside T. Thus all members have exactly one low side. The 2t members partition into t classes of size two according to their low side.

Write T=abc with low side ab. In A(T) all payments outside T are low and both ac,bc have degree exactly three by the excess estimate at x=1. Also d₂=0 and d₃=1 by the first inequality. The four other members on ac,bc therefore use only their respective high payment and belong to the two classes whose low side was not bought. Two different members on ac cannot share their low side, and the same holds at bc. Each such class consequently joins some acy to bcy, with common low side cy.

In particular for any fixed high side and any two members on it, their low sides touch opposite ends of the high side, as is seen by using the first of those members as T above. This is impossible for the three members on that side, proving s≥1.

There is a second constraint in this regime. Every optimum of H∖{T} has at least two private members per payment, by the simultaneous-deletion hypothesis. Its high purchases therefore hit either both members or neither of each low class, except for the class of T if present, where exactly T's mate is hit. Indeed any bought low side requires both its members to be private, and the side of T itself cannot be used. These constraints do not yet exclude larger s or the case of a pair of deletions saving two.
