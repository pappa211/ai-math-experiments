# What total-private maximization implies for arbitrary binary degrees

TUZA-29 ordinary observations. These are separate from heavy.md and have no restriction on triangle multiplicity. They do not prove the unrestricted graph assertion.

Let G be a finite simple graph without four-cliques and P a maximum packing maximizing the total number of private pages, counting each page separately. A nonowner triangle with one packed side is private, with two packed sides binary. An owner is bare if no private page uses its sides. Write b(e) for the number of binary triangles using packed side e, and p(f) for the number of private pages using free edge f.

## Single replacements

If xya is an owner and xyd is a private page, then

    b(xa)+b(ya) ≤ p(xd)+p(yd)−2.

Indeed replace the owner by the page. The former owner becomes a new private page replacing the page inserted. No triangle on either newly exposed side xa,ya can use xd or yd except the impossible triangle on a,d and x or y, since ad is absent. Thus each binary occurrence on the exposed sides becomes a new private page, with no double count. Apart from xyd at most p(xd)+p(yd)−2 old pages disappear. This proves the inequality. In fact no other private page on xa or ya existed, and no triangle other than the old owner uses both exposed sides, so the change in total is exact. In particular an averaging identity holds if the maximum is instead sampled uniformly from all maxima. Sum the two sides of the displayed inequality over the private pages of the sampled packing. Their expectations are then equal, because the single replacements form inverse pairs over that sample space.

## A minimum-weight matching at every star

At x take as matching M the sides opposite x in all owners through x. On the endpoints of M, make a graph consisting of M with edge weights b(e), and every free chord f between its endpoints with weight p(f).

Every edge of M supporting a private page is in every perfect matching of this graph. Moreover M itself is a **minimum-weight perfect matching**.

Compare with another perfect matching by switching on an alternating cycle. Let E be the removed opposite sides and F the inserted free chords. All x-spokes on the cycle stay packed, and all other packed statuses outside E and F are unchanged. Coning the new matching at x is an equal-size packing. A triangle on e in E other than its old owner has tip outside the neighborhood of x by the four-clique exclusion. Thus it uses no other side in E or F. If this triangle had been private it could now be appended, impossible. Every binary incidence at E becomes a new private page. Conversely the only old private pages lost are those on F, and no such page can meet two edges of F since F is a matching. The switched-out owners and the original cone triangles of F were and remain nonprivate. Any additional triangle that could become private would have to use a newly freed edge, already accounted for. Hence the exact change in the number of private pages is

    ∑_{e∈E} b(e) − ∑_{f∈F} p(f) ≤ 0.

Summing over the disjoint alternating cycles proves both assertions. In particular for every positive threshold t, retain the M edges whose weight is at least t and only the free chords of weight below t on those endpoints. The resulting matching is the unique perfect matching. The bridge and splitting arguments of [split.md](../Diamond/split.md) can therefore be applied at each individual center.

## General cycles

Make an owner graph by putting in one edge per binary contact, labelled at both ends by its incidence sides, with the free side as global color. Consider a proper rainbow cycle on bare owners, so consecutive incidences at each owner are on different sides and the colors are distinct. Let E be the one unused side per visited owner and F the used colors. Switching on the cycle inserts an equal-size packing. Each binary triangle using E with free color outside F becomes a private page. It cannot use two sides of E, since it could then be appended to the switched packing. No private pages are lost except pages using F. Thus

    # binary incidences on E with color outside F ≤ ∑_{f∈F} p(f).

Unlike the star case, contacts with colors inside F need not contribute to the left side. A repeated color also prevents switching on a merely proper cycle.

## A cut obstruction for the discounted splitting route

Use the discounted class price in [colors.md](../Diamond/colors.md). A contact can be assigned to one of its three resources. An assigned class of size d costs 1−2^(−d), and h is the minimum total cost of an assignment. This objective is subadditive under union of disjoint contact lists, even when resources overlap across the lists, since classes can be merged. Suppose there is a vertex-minimal example of a nonempty owner graph without proper rainbow cycles for which h>n−1 on n owners, working in any class closed under retaining subsets of owners and their induced contact lists. For every partition into t≥2 nonempty parts the crossing contacts must then have price >t−1. Otherwise one may combine the induced solutions within the parts and the crossing solution. In particular every cut contains at least three contacts, since two individual contacts cost at most one, and the cut cannot be covered by one resource.

This last test uses a stronger target than the discounted bound needed for one connected physical graph. The all-bare, binary-only price target itself would still leave situations with private pages and with proper rainbow cycles. The minimum-weight star criterion sees arbitrary binary degrees but only sums at a single physical center. Summing a budget of one per owner at each of its three centers is too expensive. None of these observations supplies the missing global cover.
