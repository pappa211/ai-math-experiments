# An unbounded loss of private members

Ordinary argument, using [the path family](paths.md). For every j≥2 and m≥0 there exist a triple family H and a minimum pair cover C of size t with the following properties. Put P=t−j.

1. Deleting any one member lowers the cover cost. Deleting any subset of labels and all members containing them leaves a labelled forest saturating the remaining cover, even for the empty deletion.
2. The unique underlying labelled forest of size t−1 maximizing the number of private members has P of them. Its freely omittable labels form a path of order j.
3. **Every** labelled forest of size t−1 with more than P−(m+1) private members has the very same freely omittable path. A forest of size t−1 with just one freely omittable label attains P−(m+1).
4. The maximum private count in a full labelled forest of size t is exactly P−(2m+1).

In particular imposing any fixed bound on the private loss compared with an optimal size t−1 state can exclude both a full solution and a singleton hole. The conclusion only concerns this choice criterion. The displayed covers satisfy the labelled-forest assertion.

## A local enlargement

In a covered family let xuv be a member with labels xu,xv and unbought side uv occurring in no other row. Designate xu. Add fresh points r,s, labels ur,us, and exactly five new members

    uvr, uvs, urs, xur, xus.

The first two are private, on the common side uv. Call {ur,us} a group. The other three members each have exactly two labels and one new unbought side, respectively rs,xr,xs, occurring only once. Call urs the closure of this group. These are all the new pair contacts with the old family, through the old sides uv and xu. In particular every old member keeps its former number of labels.

This operation increases the cost by exactly two. Indeed the last three new members have no common pair, and only one old pair, xu, occurs among them. If xu is purchased then those three alone need only one new pair, so the following case split is important. If uv is omitted, the first two members require two separate new pairs. If uv and xu are both bought, the old cover may have used uv redundantly, since its unique old row xuv is already covered by xu. Discard uv from the old part in the count, freeing one unit, and at least one new pair is still needed for urs. If uv is bought without xu, the last three require two new pairs. These bounds and the displayed added labels prove the claim.

Criticality persists. For an old deletion just add ur and us to a saving cover. For a deleted private page remove its unique label from the displayed optimum. For the deletion of urs replace ur,us by uv. For the deletion of xur use a saving old cover after deleting xuv and add uv,us. Interchange r,s for the other deletion.

Saturation after arbitrary label deletions persists as well. Take a witnessing old forest after the old deletions. At each surviving new label take its private page. If xuv is selected and both new labels survive, replace uvr by urs assigned ur. Now the new part is a path of at most two rows, meeting the old selection only through the unique old occurrence of uv, in at most one contact. No xur or xus is needed.

## Iteration

Start with the j-link example in paths.md. Each pair of leaf spokes in a tip group is a group of generation zero. The six private leaf pages at each center are its group pages. All 15 clique rows per cone, including the closure of each group, are the mixed rows of level zero. Retain the terms Tᵢₛ and Rᵢ from the path example, and do not enlarge those rows.

For levels d=0,…,2m−1 enlarge **every** mixed row of level d once. Each creates one group of generation d+1 and three new mixed rows of level d+1. Always designate a label of generation d in the enlarged row. This is possible by induction, since the new closure uses two new labels and each of the new cross rows uses a new label and the designated label. In particular any mixed row assigned a label of generation d is of level d or d+1. The unbought sides to be enlarged at each step occur only once, since the newly introduced sides contain fresh points and other enlargements only reuse the designated label and the very side being enlarged.

There are P group labels and j link labels. Each group label has one private group page. The only other private members are the Tᵢₛ. Only those T and the R contain links. The enlargement argument proves (1).

## Counting losses

Fix any labelled forest of size t or t−1, and let h be its number of selected T members. For every incidence of one such member at a center-tip side azₛ the selected forest loses a private group page there. Indeed there are two group pages sharing that side, which can occur in at most two selected members overall. Two T at the same side cost both pages. Thus there are at least 2h distinct missing group pages in generation zero.

Whenever a missing group page has its label assigned, this label must be represented by a mixed row. Unless the row is at the last level 2m, its enlargement group must be missing at least one group page, again by the load bound of two. Link the missing page to one such missing successor. Distinct mixed rows give distinct enlargement groups, and a selected mixed row represents only one label. Therefore no two links arrive at the same successor. A successor has generation one or two greater than the starting page.

For a full forest this gives disjoint chains from the 2h initial losses, all reaching generation at least 2m−1. Each has at least m+1 pages. The same bound applies to a size t−1 forest **if its unassigned label is a link**. In general a missing group label could stop one chain prematurely. The following refinement handles that case.

Let q be the number of unassigned group labels. For size t−1 we have q≤1. There are at least 2h−q complete chains, and each of the other q initial losses still counts once. Hence for h≥1 the private loss is at least

    (2h−q)(m+1) + q − h = h(2m+1) − qm.

Thus every full forest has private loss at least 2m+1, since it needs at least one T to represent j links with only j−1 rows R. Every size t−1 forest using T loses at least m+1. This last bound is the one relevant to the path at size t−1.

Without T, a size t−1 forest must use all the R and assign all group labels. It therefore leaves precisely the original path of labels freely omittable. All group pages together with all R give a forest as claimed. The two pages of a group form an isolated adjacent pair, and distinct groups have disjoint page supports. In particular reaching the private count P requires exactly this set.

## Tight constructions

For a full forest assign b₁ to T₁₁ and assign each R to its later link. Begin with all group pages. Two groups of generation zero, at the two endpoint centers of b₁ and tip 1, now need to remove one page each. Use the following construction separately at each such group.

In a group of generation d with closure xuv and designated label xu, omit its page at xu. At the final generation d=2m choose xuv assigned xu, using either label for the omitted page. This attaches to the retained page at xv. Otherwise the enlargement of xuv introduced a group {ur,us}. Keep both its private pages, leave xuv out, and select xur assigned xu. This attaches at ur to the pair of retained pages in that enlargement group. The enlargement group of xur in generation d+2 now needs to remove one page. Repeat there, using its own closure to choose the omitted label.

This removes m+1 pages per initial group. To see all contacts, a retained page of a group being repaired meets its incoming row on the common side of the group. It meets the selected closure only at the final step. At a nonfinal step the selected cross row has no contact through its assigned label since its old page was omitted. Its other label meets the two-page group in one contact, and its unbought side meets the next repaired group's retained page. All these groups are new at each step. Unused groups remain disjoint adjacent pairs. This yields a forest and attains full private loss 2m+1.

To obtain a size t−1 forest with a singleton hole and loss m+1, at one of the two initial groups omit one page without assigning its label or pursuing any further repairs there. The omitted label is absent from the selection, and the other initial group still costs m+1 pages. Thus the total number of missing pages is m+2, offset by one private T. This also proves sharpness of the general lower bound at order t−1.
