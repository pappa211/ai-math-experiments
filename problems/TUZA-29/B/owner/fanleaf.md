# No full maximum with acyclic point-owner incidence

Ordinary proof, 14 December 2026. This is for the smallest combined failure H in [separation.md](separation.md) with the hypotheses and conclusions of that note. Use also the [single fan theorem](../../proof/ClosedExtension/fan.md) for the case in which the full packing is through one point. Each owner is a packed member of a family of triples. Avoidance and covering refer to pairs.

Suppose there is a maximum packing P whose bipartite incidence graph on owners and points used by them is acyclic. Choose one minimizing the diameter of the graph J on owners joined by sharing a point. The graph J is connected and the incidence graph is a tree. Its owner-to-owner distances are twice those in J. The diameter of J is at most three by separation.md. Diameter zero or one is ruled out by the single fan theorem.

## Reduction to a central fan with four-point pieces

We obtain the following description of P and H. There is a point x and a central fan

    T_i = x a_i b_i,     e_i = {a_i,b_i},       i=1,…,k.

The other owners are pendant triples wuv. The point w belongs to some e_i. The points u,v are used only by that pendant, and the different pendants have disjoint sets of these private points. After deleting the central owners' sides, what remains consists of four-point pieces K with pair-disjoint shadows, one per pendant. A piece has point set {w,z,u,v}, where z belongs to a different e_j. The faces wuv and zuv are present. There are three or four faces, including at least one of wzu,wzv.

**Diameter two.** Let T be the middle owner. This is the center of the incidence tree on a longest path between owners, so every other owner shares a point with T. At least two points of T carry other owners. Take x to be the point of T carrying the unique deficit-one branch from separation.md. The central fan is T and the owners of that branch. The other branches give the required pieces, each with its missing point z in the deficit-one branch and outside T. The pair disjointness follows from additivity of costs after deleting T. The families of those tight branches include all members remaining after deleting the central fan's sides.

**Diameter three.** The middle point of a longest path between owners is x. All owners are incident to x or are pendants at distance three from x in the incidence tree. At least two central owners carry pendants. At any central owner T_i carrying pendants, deleting T_i leaves a branch through x with an owner at distance two from T_i. By separation.md this is the deficit-one branch. Each other branch is tight, giving the required pieces locally, with the missing point of each piece in the branch through x, outside T_i. Every member avoiding all central sides belongs to one of these pieces. Indeed it uses some pendant side and it avoids that pendant's central owner.

Two pieces at a common central owner are already disjoint on pairs. Suppose pieces at different central owners share a pair. Their owners have disjoint point sets, so each piece has as fourth point one of the three owner points of the other. If both are private points this is excluded by Claim 2 in separation.md. Therefore a piece K at T_i has as fourth point a terminal z of a pendant at T_j. Replace K's pendant wuv by zuv. This just moves the attachment of two private points from w to z and preserves the incidence tree condition. Now the two pendants in question belong to a single branch at z after deleting T_j. All members of both pieces belong to that branch's restricted family. Indeed they avoid the sides of T_j since each contains only z from T_j, and every face uses a side of its own current pendant. This branch cannot be tight. Otherwise its two owners lie in one allowed block by the shared pair. By Claim 1 each such block has only one owner. If any pendants remain outside T_j the branch through x must also have deficit one, impossible. Otherwise all pendants are at T_j and the new diameter is at most two, contrary to the choice of P. Thus there is no pair shared by pieces.

Finally if a piece K at T_i has a fourth point c private to a pendant at another central owner T_j, then a member of the branch through x after deleting T_i must share a K side by connectedness and cost additivity. This side is cg with g in K's owner. The other branch must use a packed side through c, as it has no owner using g. Thus the third point lies on that other pendant. The contact contains at most one point of T_j, since neither c nor g is on T_j. It belongs to the other pendant's piece, violating pair disjointness. This completes the description.

## Consequences for pages and spokes

A member outside the pieces uses a central side. It is either a member through x using some terminal in the e_i, or a page e_i together with a tip t outside T_i. Let D_i be all such tips for i. Each D_i is nonempty by multiplicity of e_i. Call an index attached if its pair contributes a terminal to at least one piece. A point other than x outside all the e_i is called unmatched.

1. If x a t is a member with a∈e_i and t unmatched, then D_i={t}. Otherwise replace T_i by this member and a page of a different tip. These are compatible. Any sides needed from an old piece are incident to its terminal on e_i, so they can simultaneously be avoided by taking the face omitting that terminal. No other central owner is disturbed. This is an augmentation.

2. For each piece K with terminal w on e_i, one of its private points u,v belongs to D_i. Indeed some member outside K must use a side of wuv, since otherwise this face would allow rank additivity between K and its exterior. The pair uv cannot occur externally since neither point lies on a central owner and the pieces have disjoint pair shadows. A member through wu or wv outside K must use either e_i or xw. Apply rule 1 in the latter case. This argument applies at either terminal by the two available faces.

3. A contact between different central indices means a member x a b with a∈e_i and b∈e_j. A rim page with a tip on another rim is already paid by its own rim when that purchase is made. Suppose x a b is such a contact. If j is unattached, then

       D_i not contained in e_j   implies   D_j={a}.

Otherwise choose t∈D_i outside e_j and s∈D_j other than a. The two pages and xab are compatible. A common tip for the pages is harmless. The j-page needs no piece side, nor does ab, and the i-page has at most one side per piece. Hence we can augment, impossible. For an attached i the premise is automatic by rule 2.

4. If both indices in rule 3 are attached, they each have just one incident piece and it is the same piece. Otherwise select distinct incident pieces K,L, and take pages with tips private to K and L respectively by rule 2. These two pages are compatible with each other and xab. Each page needs at most one old side, only in its designated piece. If ab belongs to K the marks there are both incident to its terminal on e_i, hence avoidable, and likewise at L. If ab belongs to a third piece it alone needs avoiding there. Again this augments.

## The payment

On the attached indices form a graph, allowing parallel edges, using the pieces as edges. There is at least one piece. For a component consider its central owners and the pendants of its pieces as a set Q. The cost of H[Q] is strictly less than 2|Q| if Q is proper. Indeed rank is |Q|. Equality would place its members in allowed blocks. Through each piece with terminals in e_i,e_j there are pages at both i,j with private tips of the piece, by rule 2. Thus the piece, those pages and T_i,T_j are all in one block by shared pairs. They use at least seven points and have no common point since the two central members meet only at x and the piece avoids x. No allowed block has these properties.

The H[Q] over these components cover all members except those incident to unattached central owners. To see this, no member avoiding central sides is outside the pieces. A member using only attached central sides lies in one component by rule 4, and if it uses a pendant side then this belongs to the same component. In fact such a side contains a private point of its piece and must share a terminal with the central side in that member.

The remaining members cost at most two per unattached owner, including the contacts with attached indices. Use the following purchases.

* Pair off unattached indices i,j with D_i contained in e_j and D_j contained in e_i. These mutual pairs are disjoint by nonemptiness. Pay for the full five-set on x and the two pairs by four purchases from a two-plus-three partition.
* Each other unattached i buys its rim e_i and, if D_i={t}, the spoke xt.

These pay for the central owners, their pages and their contacts with unmatched points by rule 1. For a contact between an unattached index and an attached index, rule 3 gives the required singleton tip at the unattached index. It cannot be in a mutual pair. For a contact between two unattached indices not mutually paired, rule 3 in one direction gives a singleton tip at one of them, whose partner if it had one could only be the other index. Thus all contacts are covered.

Combining, a proper Q would give a strict saving. Therefore all indices are attached and the piece graph is connected. If there is just one piece, there are two central owners. Removing their sides leaves a tight family, contrary to [the two-member result](../../proof/ClosedExtension/double.md). Otherwise rule 4 precludes **every** contact between different central indices. Buy two sides per piece to cover it, every central rim e_i, and xt for each singleton D_i={t} if necessary. By rule 1 this suffices. Some index is incident to at least two distinct pieces and has at least two tips by rule 2. The cost is strictly below 2h, a contradiction. ∎

This argument shows that every maximum of the smallest combined failure contains a cycle in its point-owner incidence graph. It does not address arbitrary cyclic packings.
