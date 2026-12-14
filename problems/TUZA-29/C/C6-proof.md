# C6. Multiple contact sides with disjoint diamonds

Let G be finite, simple and K4-free. Use ν edge-disjoint blocks, each a singleton triangle or a diamond, maximizing the number q of diamonds. Here ν is the maximum edge-disjoint triangle packing number. A diamond has two triangles, its pages, sharing one spine edge. Its four other edges are wings. Its tips, opposite the spine, are nonadjacent. Every pair of distinct vertices of a diamond is either joined by a block edge or consists of the two nonadjacent tips. In particular no diamond contains two vertices of a singleton. Write H for all edges outside the blocks. Any choice of one page per diamond, together with the singletons, is a maximum packing.

Choose all diamond spines for the cover. Any triangle avoiding them must use a singleton edge. Indeed the triangle can use at most one wing in any diamond. Two incident wings in a diamond either force its spine in the triangle or require an edge between its nonadjacent tips. If no singleton edge occurred, choose a page avoiding each used wing and append the triangle to the packing.

Call an external triangle using exactly one singleton edge and no spine a contact. Its two other edges belong to H or are wings. At least one must be a wing since otherwise the singleton could be thickened to a further diamond. A contact is activated by choosing pages avoiding its wings. Each of its wing edges comes from a different diamond. A family of contacts can be activated simultaneously if no two wing requirements use different pages of the same diamond.

## 1. Two sides determine a diamond

Suppose a singleton axy has contacts axu and ayv. The two tips u and v are different, since otherwise the singleton together with the common tip would be a K4. If both contacts could be activated at once they would replace one packed triangle by two disjoint triangles, impossible. The conflicting diamond cannot meet the singleton at two vertices. Hence it is at a and it contains both au and av on different pages. Thus it has spine aa' and tips u,v. Both contacts are unique on their respective sides. Indeed a fixed contact on the second side determines the diamond through av and the opposite tip u, and the same applies with the two roles exchanged.

The diamond just identified is disjoint in vertices from every other singleton meeting axy at x or y. To verify the assertion for x, the edge xa is already in axy, xa' is absent by the forbidden clique x,a,a',u, xu is a wing or lies in H, and xv is absent by the forbidden clique x,a,y,v. None can be an edge of another singleton at x. The same reasoning works at y. Also the diamond does not contain x or y, by the initial observation. This proves the assertion.

Call xy an available side of axy if both other sides have contacts. This includes all three edges of a singleton with three contact sides, and exactly one edge when there are two.

## 2. A triangle using more than one singleton edge cannot have all those edges available

Such a triangle is understood to be external and to avoid the selected spines. Edges from different singletons are involved, since any two edges of one singleton determine it.

First suppose it uses two available sides xy,xz and a third edge yz belonging to H or a wing. Write the two owners as axy,bxz. We will activate one contact on an alternative side of each, using one of the following two patterns.

- Choose the contact at ax and the contact at bz.
- Choose the contact at ay and the contact at bx.

In either pattern the two contacts are disjoint and compatible with each other. Indeed each uses one primary diamond at a or b as in part 1. Each primary diamond contains no vertex of the opposite singleton, and hence no edge of any contact of the opposite singleton. Each contact has one remaining edge, incident with its endpoint from x,y,z. Those endpoints for the two contacts are distinct and joined by a packed singleton edge, either xz or xy. The remaining edges cannot coincide or belong to a common diamond.

We check compatibility with yz. Neither primary diamond can contain yz or support it, since the primary diamond avoids the vertices of the opposite singleton. A remaining edge at x cannot equal yz or belong to a common diamond with yz, by the packed singleton edge xy or xz. A remaining edge at y or z cannot equal yz. For example, if the contact on ay had tip z, vertices a,x,y,z would form a K4. The other case is symmetric. Thus the only possible obstruction to the first pattern is that yz is a wing and the remaining edge at z is on its opposite page, requiring z to be a spine endpoint of that diamond. The only possible obstruction to the second pattern requires y to be a spine endpoint of that same diamond. Both obstructions cannot hold since yz is a wing. In a compatible pattern choose all pages avoiding the demands, replace the two owners by the two contacts, and append xyz. This augments the packing.

Now suppose xyz uses three available sides, one from each of three singletons. For the owner of xy choose the alternative contact at x, meaning on the side from x to the third vertex of that owner. Cyclically choose the contact at y for the owner of yz, and at z for the owner of zx. Again each primary diamond avoids the vertices of both other owners. The remaining contact edges are at distinct vertices joined pairwise by packed singleton edges. They are therefore disjoint and no two belong to a common diamond. Orient the pages to activate the three contacts. Replacing the three owners by the contacts and appending xyz augments the packing. This proves the claim.

## 3. Covering the contacts

Assume now every singleton has at least two contact sides. On each two-sided singleton select exactly the two sides with contacts. Independently and uniformly select one of the four wings of every diamond for the cover. At a singleton with three contact sides, select every side whose unique contact remains uncovered by these wings. If none is required, select one side arbitrarily to cover the owner. Part 2 ensures that every external triangle using two or three singleton edges is covered, since every unselected singleton edge is available. All other triangles are covered by construction.

For a fixed three-sided owner, its three vertices have distinct primary diamonds. Every contact uses one wing in each of the two primary diamonds of its endpoints. Its probability of remaining uncovered is (3/4)² = 9/16. Hence the expected number of uncovered contacts is 27/16. All three contacts can be covered by the three selected wings only if one wing per endpoint is selected toward a different incident contact, corresponding to one of the two cyclic directions. This has probability 2/4³ = 1/32. The expected number of selected singleton edges is thus 55/32. With t three-sided owners the total expected cover size is

    2q + 2(ν−q−t) + 55t/32 = 2ν−9t/32.

Some realization attains at most this bound. Part 2 remains an unconditional restriction on the available sides even in the presence of other singleton types.
