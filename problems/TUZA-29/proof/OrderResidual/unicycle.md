**Superseded working draft.** The switch in the section on low-pair contacts is invalid when the neighboring page retains the contact side. Do not rely on the draft. The different proof in [branch.md](branch.md) obtains the ground-set bound without this step.

# Excluding one cycle with no smaller tight residual

TUZA-29 ordinary argument. Conditional on the stated hypotheses. No claim of a formal check or a proof of unrestricted Tuza.

Let H be a family of distinct triples of points, with sides their unordered pairs. A packing is a set of members with no common sides, its maximum size h, and τ the minimum number of sides meeting every member. Write H−Q for the residual avoiding all sides of the members of Q. Assume

* h ≥ 3 and τ(H)=2h.
* Every two distinct sides can be avoided together by a maximum packing.
* For **every** maximum packing P and **every** nonempty proper subset Q of P, the cost τ(H−Q) is at most 2(h−|Q|)−1.

The third assumption is the case where the smallest nonempty subset of a maximum with tight residual, minimizing over all maxima, is the whole maximum. It is stronger than just asking for strict slack on incidence forests. No canonical block classification is needed in the argument below.

**Claim.** The bipartite incidence graph between P and its points is connected and has at least two independent cycles. In particular every maximum uses at most 2h−1 points.

## General facts

Call a member outside P a private page at i in P if it uses just one packed side, belonging to i. This side is its base. The member i and all its private pages form exactly H−(P∖{i}), so they have a common base by the third assumption. Call i active if there is such a page. The common base is then unique. A page can replace its owner i to give another maximum.

Every side occurs at least twice. For a side of a member, avoid that member's two other sides in a maximum. The remaining side must occur, or one could append the member. Also the members meeting any fixed member in a side cannot all be paid by two purchases. Otherwise a maximum avoiding those two purchases could be enlarged by the fixed member.

For a maximum P let its owner graph have the packed members as vertices with adjacency for sharing a point. If deleting a proper subset W leaves d components with owner sets A, each member of H−W touches a side of some surviving owner and all such owners belong to a single component. Indeed any two sides of a member share a point. Consequently

$$
2h-3\lvert W\rvert \le \tau(H-W) \le \sum_A \tau\big(H-(P\setminus A)\big).
$$

With W empty this forces connectivity, since if d≥2 the right hand side is at most 2h−d. With W nonempty it gives d≤|W|. In particular deleting any one owner leaves the owner graph connected.

A point used just once in P is low, and otherwise a point of P is high. If the incidence graph is a tree, each owner contains at most one high point, or its deletion would separate two others. Thus all owners have the same high point z. Write one of them zab. Some member abt has t≠z. It is private since a,b are low. Swapping to it disconnects the packing if t was absent. Otherwise the incidence graph is still a tree, but the remaining owner that used t now has two high points, z and t, since h≥3. This rules out trees.

## Shape with one cycle

Suppose the incidence graph of P has exactly one cycle. The high points are precisely the point nodes on the cycle. In fact each owner on the cycle has two cycle points and one low point, since otherwise deleting it disconnects the owner graph. Every off-cycle owner has exactly one high point by the same deletion test and connectivity. Such an owner has to attach directly to a cycle point. Call it a pendant. Write the cycle owners as
[
 T_i=x_i a_i x_{i+1},qquad ipmod m,quad m≥3.
]
All x's are distinct and all a's are distinct low points. The x's are high. A cycle base means x_i x_{i+1} regardless of whether the owner is active.

For a pendant zab, where z is high, there is at least one other member abt. It is private. Every such t is another cycle point. An absent t would give a disconnected packing on swapping. If t is low, swapping preserves the support, hence the one-cycle shape, but makes t high off the unchanged cycle, impossible.

**No cycle base has a private page.** Suppose x_i x_{i+1}t were such a page. Swap to it, omitting a_i from the support. Every edge uv of the link at a_i, meaning a_iuv belongs to H, must now be packed. There is at most one such edge per new owner by uniqueness of the private base, and the swapped owner contributes x_i x_{i+1}. The link on its used points has minimum degree two by side multiplicity. It is a subgraph of the graph obtained by taking at most one side per owner of the original P, since the new owner's only contribution is unchanged. Every low point of P has degree at most one there. Therefore the link is the entire cycle of cycle bases.

In the original P every other cycle owner now has a private page with tip a_i on its cycle base. Thus buying the m cycle bases and all pendant low pairs hits all private pages and P. A missed member would use sides from at least two owners and those sides must meet at a cycle point. The missed sides there both run to low points of distinct owners, say u and v. A second member on uv is necessary. Its third point must be one of the other two points of one of the two owners, by maximality and lowness. It cannot be the shared cycle point again. Therefore this second member is a private page of one of those owners, using a side to its low point and with a low tip from the other owner. This is impossible on a cycle owner by uniqueness of base and on a pendant by the preceding paragraph. So h purchases suffice, a contradiction.

The same link argument shows that P spans H. Any point absent from P would have its link contained in the cycle of cycle bases and of minimum degree two, making those bases private.

## The contacts of any pendant

Let zab be a pendant and abt any one of its private pages. There is a member zau with u different from b,t. Otherwise ab and at would cover the entire neighborhood of zab. Likewise there is a member zbv with v different from a,t.

For **every** such zau, the side zu is in another owner. Otherwise zau is private at zab on another base. After the swap zab to abt the member zau becomes private at that other owner on zu. The cycle is unchanged. That owner cannot be a pendant because a pendant's private base is its low pair, and zu cannot be a cycle base by the previous argument. So the owner is a cycle owner z u w with u low and w another cycle point.

A second member on au must have third point b or w by maximality in the original packing and the lowness of a,u. The choice b gives a forbidden low tip for the original pendant. Hence auw occurs. If w≠t it is still private on uw after the swap, contradicting the private base zu. Thus w=t.

It follows that abt is the unique private page of the pendant. Indeed the same low u differs from any other candidate tip, forcing that tip to be w as well. The argument at b gives the same owner, since it contains z and t. Consequently every contact on za or zb other than zab uses either t or the one low point u of the cycle owner zut. Both zau and zbu occur.

Choose a one-cycle maximum with cycle length m as large as possible. If there is a pendant zab as above, replace zab,zut by abt,zau. This is a packing since a,b,u were low. The incidence cycle now takes two steps from z through a to t in place of zut. The support has not changed, so it is still a one-cycle maximum, a contradiction. We can therefore assume m=h and there are no pendants. The pendant restrictions remain available for other one-cycle maxima.

## Private pages of the pure cycle

Use indices modulo h. Every private page of T_i has one of the following forms, or its reflection interchanging left and right.
[
 L_i=x_i a_i a_{i+1},qquad V_i=x_i a_i x_{i+2}.
]
Indeed for a base x_i a_i the tip is in the support since P spans H. The swap preserves the support, and x_{i+1} becomes low. A formerly low tip can only be a_{i+1}, since any other low tip would now lie in another owner with three high points. For a high tip, the old cycle minus T_i is a path from x_{i+1} to x_i. Joining x_i to that tip leaves a tail from x_{i+1} to the tip, necessarily of length one by the pendant description. This gives V_i. When h=3 the latter is not private since x_i x_{i+2} is packed. In the reflected list write
[
 K_i=x_{i+1}a_i a_{i-1},qquad W_i=x_{i+1}a_i x_{i-1}.
]

Every nonprivate member outside P touches at least two adjacent owners. After buying all h cycle bases the only such members potentially unpaid are
[
 R_i=a_{i-1}x_i a_i.
]
Every member using two low points uses consecutive low points. In fact it is either a private page as listed above or a contact R_i. Thus if R_{i+1} occurs, side multiplicity forces at least one of L_i and K_{i+1}.

We first handle h=3. The support is six points and every pair is supported, since the six internal pairs of any three-plus-three partition cover H and τ(H)=6. In particular each of the three low pairs occurs at least twice, hence needs at least one private page. Each owner can provide at most one such page by base uniqueness. Thus every low pair has exactly one private page, all R_i occur and, after reflection if necessary, all L_i occur. To see the orientation, a choice L_i excludes K_{i+1}, forcing L_{i+1} on the next low pair. If some
[
 S_i=a_i x_{i+1}x_{i+2}
]
were absent, buy the three x_j a_j and the two cycle bases other than x_{i+1}x_{i+2}. These cover H. The only possible member missed on the omitted cycle base would be S_i, because the third high point yields the high triangle, a_{i+1} is already paid, and a_{i+2} is paid at x_{i+2}. All low-pair members are covered. Hence every S_i occurs. But T_0,L_1,L_2,S_1 are four compatible members. This excludes h=3.

## Low-pair contacts for h≥4

Suppose R_{i+1} occurs. Every active owner among T_i,T_{i+1} has just one private page, respectively L_i or K_{i+1}.

To check this, assume L_i occurs, with the other case symmetric. A page V_i is impossible since switching to V_i makes T_{i+1} a pendant centered at x_{i+2}, with R_{i+1} giving a low tip a_i on its low pair. The reflected argument excludes W_{i+1} whether or not K_{i+1} is present. If T_{i+1} had a private page L_{i+1} or V_{i+1}, switch that page in. It uses no side of L_i and avoids a_i a_{i+1} (here h≥4). This leaves L_i private at T_i and makes R_{i+1} private at T_i on a second base. Hence T_{i+1}, if active, has only K_{i+1}.

No two R contacts share an owner. Otherwise R_i and R_{i+1} occur. The middle T_i must be inactive by the preceding description and uniqueness of base. Thus L_{i−1} and K_{i+1} occur. Switch both corresponding owners to these pages at once. This is valid for h≥4, and the support is unchanged. T_i is now a pendant at a_i with low points x_i and x_{i+1}. Its contacts R_i and R_{i+1} at the two spokes have distinct low tips a_{i−1} and a_{i+1}. This contradicts the pendant restriction.

Consequently, if any R occurs, buy all cycle bases. For each contact R_{i+1} buy a_i a_{i+1} to hit the contact and all private pages at both neighboring owners. Buy one private base at each remaining active owner. The total is at most 2h−1, impossible.

## The last orientation

Thus no R occurs. Buying all cycle bases and one private base per active owner shows that every owner is active. The private bases cannot all be x_i a_i. For if some L_i occurs, side multiplicity on a_i a_{i+1} forces K_{i+1}, contrary to that orientation. So all pages are V_i, and no member uses two low points. But after substituting V_i, the pendant T_{i+1} at x_{i+2} must have a contact through its spoke x_{i+2}a_{i+1} to the low point of a neighboring cycle owner. This low point is a_i or a_{i+2}, a contradiction. Reflection excludes uniform orientation the other way.

There are therefore consecutive owners T_i,T_{i+1} with private bases x_i a_i and x_{i+2}a_{i+1}. Buy those two bases and the two cycle bases of these owners. All contacts with other owners are covered, since at their two outward cycle points both incident sides are bought. A contact between them is also hit since R_{i+1} is absent. All private pages at these owners are hit as well. The residual avoiding these two owners costs at most 2(h−2)−1 by hypothesis. The total is at most 2h−1, the final contradiction.

This proves the claim. If a separate spanning maximum theorem is used, the bound 2h−1 applies to the whole ground set of H in this special case.
