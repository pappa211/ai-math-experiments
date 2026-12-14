# A restriction on third sides along marked cycles

Use the maximum packing and chosen pages of [soft.md](soft.md), with every tip nonadjacent to the corresponding center. No hypotheses on triangles of the base graphs are used. Start after buying only the bases. Marks always count in this original residual system, even if further spokes are later bought.

Draw a directed edge between the two designated spokes of each unpaid triangle, going out of every marked end. Consider a directed cycle of length at least five, each of whose owners has marks on **both** spokes. Then for every closing side of a cycle edge, the other spoke of its owner is marked at most once.

In particular suppose every spoke with at least two marks is bought, and the mates of the bought spokes are omitted from the projection in [parity.md](parity.md). No directed odd cycle consisting of owners originally marked on both spokes can thereby lose a required third vertex. This addresses only that obstruction. It does not control the omitted spokes as members of designated pairs, nor cycles containing an owner originally marked on only one spoke.

## Form of the cycle

Write the spokes in order as x a_i, with common chosen tip d and respective owners

    I_i = x y_i a_i,    page x y_i d.

Indices are cyclic, and x,y_i are distinct neighbors of d while a_i are distinct nonneighbors. Both-marked owners have exactly one mark per spoke by [the two-contact argument](soft.md). Thus consecutive centers are joined by paid-in-the-packing spokes directed

    a_i → a_(i+1)

in the sense of having center a_i. Indeed the triangle T_i = x a_i a_(i+1) cannot have free closing side, since that would mark its second spoke again. Write the closing owner as

    H_i = a_i a_(i+1) r_i    with center a_i.

Here H_i is different from I_i and from the other cycle owners. Also r_i is not a cycle center. If r_i=a_j then x a_i a_j would supply another mark at x a_i, since a_i r_i is also a spoke centered at a_i.

We use one sharpening of the two-contact argument. If a designated contact yac of I=xya has packed closing side ac centered at a, then the other spoke xa occurs in **at most one designated pair**, even counting contacts not marking it. To see this, suppose there were two such contacts. Write the neighbor for yac as K=ywc. Each contact at xa has to use a neighbor with center c or with second base endpoint w, by the opposite-contact argument in soft.md. This applies also to a free closing side, which would itself mark I. Thus the two neighbors must be J=xwb and J′=xzc with b≠c and z≠w. Use the same five replacements as there, namely

    xab, yac, xwc, ywd, xzd,

after switching any owners of the closing sides ab,ac to their pages. Even if ab is packed with center b, the switch works because both closing sides are then packed, and their owners share a vertex a that is a center for the owner of ac. If a single owner covers both sides, count its switch just once. This is the same contradiction.

The other marked contact of I_i has the form U_i = y_i a_i c_i. Its closing side a_i c_i must be free by the sharpening, since x a_i already occurs in two designated pairs. Thus c_i is not a cycle center, since otherwise x a_i c_i would mark x a_i again. In particular c_i≠a_(i+1). By the two-contact argument using T_i, the other owner in U_i is

    K_i = y_i y_(i+1) c_i,    page y_i y_(i+1) d.

Applying the same argument with T_(i−1), whose closing side is centered at a_(i−1), the only possibility is that the chosen page of H_(i−1) uses the free edge a_i c_i. Its tip is therefore c_i. In summary,

    H_i has page a_(i+1) r_i c_(i+1).

## A mark on the mate of a closing side

Consider H_0 and abbreviate r=r_0. Suppose its spoke r a_0 is marked by a triangle V = r a_0 e, with designated neighbor M = r v e of center e and chosen page r v c_1. We will show e=x, which determines V uniquely.

Suppose e≠x. The closing side a_0 e of V is free or belongs to an owner W of center a_0 with base e q, say. In the latter case let f be the chosen tip of W. If W=I_0 no separate switch is needed. Observe the following.

* Both r,e are different from a_1 and c_1. We have r a_1 packed in H_0, r c_1 free in its page, and e nonadjacent to c_1. Also r,e differ from y_1,y_2, since both y_j c_1 are packed in K_1 and e c_1 is absent. Neither r nor e is d since both are adjacent to a_0. The equality r=x is impossible by packed disjointness.
* The five owners I_0,I_1,K_1,H_0,M are distinct. Indeed the centers a_0,a_1,c_1,e are distinct and the two owners centered at a_0 are different. A further W can only coincide with I_0, since it owns a_0 e and e is distinct from r,a_1.

Remove those five owners and insert the six triangles

    T_0, U_1, V,    x y_0 d, y_1 y_2 d, r v c_1,

switching W to its page when it is a further owner. The three contact triangles are mutually edge-disjoint by the observations above. The displayed pages at d use four different base endpoints and miss all free closing sides, none of which contains d. The page r v c_1 does not contain d, since c_1 is nonadjacent to d. It does not contain e, and v≠a_1 since r a_1 is already packed by H_0. Thus it misses both potential free closing sides.

A further W has a page disjoint from the pages of I_0 and M by their shared centers at a_0 and e respectively (a shared vertex is a center of at least one of the two owners). It misses the free side a_1 c_1 because neither e nor q can equal a_1 or c_1. This uses the packed edge a_0 a_1 and the absent edge a_0 c_1. The only possible conflict is with y_1 y_2 d. Since neither base endpoint of W is d, such a conflict requires

    f=d,    q ∈ {y_1,y_2}.

Without this conflict we have enlarged the packing. If q=y_1, the spokes y_1 a_0 and y_1 a_1 form another designated pair, closed by a_0 a_1. This contradicts the sharpening at I_1, since x a_1 has the outgoing packed contact T_1 while y_1 a_1 already occurs in U_1.

## A nine-to-ten exchange

It remains that W has center a_0, base e y_2 and page d e y_2. Remove the nine owners

    I_(−1), I_0, I_2, I_3, K_(−1), K_0, K_2, H_2, W.

They are all distinct by the given bases, centers and the fact that W differs from I_0. Insert the ten triangles

    x y_2 a_0,  x d y_3,  x y_(−1) y_0,  d y_0 y_1,  d y_2 e,
    T_2,        U_(−1),  U_0,            U_2,        a_3 r_2 c_3.

Here x y_2 a_0 uses sides of I_2,W,I_0. The other four triangles in its line use only the removed bases and free edges at d. Their free edges do not repeat, since e differs from x,y_0,y_1,y_3. The equality e=y_0 would give W an edge of I_0, and e=y_3 would duplicate the base of K_2. Indices −1,0,1,2,3 are distinct.

In the second line T_2 uses I_2,I_3,H_2. The three U triangles use distinct previously unused spokes and their free sides a_j c_j are distinct because no c_j is a cycle center. The last triangle is the page of H_2. It misses d because a_3 and r_2 are neighbors of a_2 whereas d is not, and c_3 differs from d as the center of K_3 with chosen tip d. Neither r_2 nor c_3 is any cycle center. Hence neither of its free edges can coincide with one of the three free sides a_j c_j. The only previously used edge of H_2 is its spoke a_2 a_3. This verifies the packing gain and rules out the last case.

Consequently any mark on r a_0 has e=x. By cyclic symmetry every mate of a cycle closing side has at most one mark.
