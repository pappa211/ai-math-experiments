# Residual components of packing number one

Ordinary proof, 14 December 2026. This extends the books argument to singleton triangles. The count below needs only those members of the original packing that have no book assigned to them.

## Statement

Let X be an edge-disjoint triangle packing in a finite simple graph G. Put e=|X|, B=∪_{T∈X} E(T), and F=G−B. Assume some minimum triangle edge cover of G contains B and ν(G)=ν(F)+e. Assume every edge-sharing component of triangles in F has packing number one. Unsupported edges are arbitrary.

The components are single triangles, books on at least two pages, and the four faces of a K₄. Indeed, take two triangles uvx,uvy in a nonsingleton component. If every triangle contains uv this is a book. Otherwise some triangle intersects both in edges without using uv, so xy is present. We then have all four faces of a K₄. A triangle outside those faces cannot share an edge with each face. Components have disjoint edge supports, even if they share vertices.

Let s count singleton components, r_i count i-page books for i≥2, r=∑_{i≥2}r_i, and k count K₄ components. Then

    e ≤ s + r₂ + r₃,
    2ν(G) − τ(G) = s+r−e ≥ ∑_{i≥4} r_i.

A book has two centers joined by its spine, and its pages join both centers to single leaves. A diamond is a two-page book. A singleton triangle is not called a book here. Assign a book to T∈X when all its leaves belong to T. Such a book has two or three pages and is assigned to at most one member of X, since two common vertices would force a common edge of packed triangles. It therefore suffices to prove

    |{T∈X with no assigned book}| ≤ s.

Call the set on the left U. All the local analyses of a member T below take T in U.

## Fixed edges and variable choices

In F fix the purchase of every spine and a perfect matching of edges of each K₄. Write C₀ for these edges. A cover C of F is obtained by adding any one edge per singleton. Every such C is minimum by componentwise counting. Our first assumption implies τ(G)=|B|+τ(F), since a cover containing B restricts to a cover of F and every cover of F extends by B. Hence C∪B is minimum for **each** choice. Also ν(F)=s+r+k and τ(F)=s+r+2k, giving the asserted identity for 2ν(G)−τ(G).

Call an F edge clean if it is outside C₀ and outside every singleton. This includes all unsupported F edges. For a base ab∈B let W(ab) consist of vertices z with az,bz both clean. These are its clean witnesses.

Two simple properties of a singleton triangle S will be used repeatedly.

* Each of its edges lies in no other F triangle. In particular an exterior vertex is adjacent in F to at most one vertex of S.
* For any fixed ab∈B at most one F edge of S can occur among all the two-leg paths a−w−b in F. In fact S meets {a,b} in at most one point, say a, and b can be adjacent in F to at most one of the other vertices of S.

For a single ab we may thus choose the singleton purchases to hit every path a−w−b that uses a singleton edge. If W(ab) were empty we could then omit ab from C∪B, a contradiction. Therefore every W(ab) is nonempty.

Write T=abc. Its vertices are pairwise nonadjacent in F. For distinct p∈W(ab), q∈W(ac) the triangles abp,acq are edge-disjoint. They cannot replace T while retaining a maximum packing of F avoiding ap,bp,aq,cq, since that would increase ν(G). Any K₄ contains at most one vertex of T and can use the face opposite that vertex. No singleton edge is among the four. A book with no center in T could be blocked only if every leaf belonged to T, which is excluded for T∈U. If a book has a center in T, it has no other vertex of T and can be blocked only by two legs meeting that center on different pages. Thus there must be a diamond centered at a with leaves p,q.

At fixed a the pairs of leaves of diamonds centered at a are disjoint, by disjoint edge supports. They and the remaining singleton sets partition the possible witnesses. The preceding comparison and nonemptiness give

    W(ab) ∪ W(ac) lies in a single class of this partition.             (1)

The same holds at every vertex of T.

## Singleton triangles at each vertex

At a there must exist a singleton S=apq with bp and cq clean, allowing the labels p,q to be interchanged. To see this, consider the two bases ab,ac. If a singleton meets T only at b or c, choose its purchase to hit the at-most-one relevant leg described above. For a singleton apq the remaining relevant witnesses use ap or aq, with the other leg clean. A path with the other leg in another singleton is already paid by that other singleton at b or c. For either base separately at most one of ap,aq is relevant. If no singleton as claimed exists, at each singleton at a we can pay for every remaining relevant path by one purchase.

Now every unpaid witness on ab or ac is clean. If their clean lists together consist only of z, omit ab,ac and buy az. The third base bc is retained. Otherwise by (1) all their witnesses belong to the leaves x,y of a diamond with spine ah. Omit ab,ac,ah and buy ax,ay. This covers both F pages on ah and all clean witnesses. An additional triangle using ab and ah would require bh unpaid in F. But for z∈W(ab) the edges hz,bz are unpaid in F, so bh cannot be unpaid by the cover property of C. Similarly for ch. In either case we save one, a contradiction. This proves the claim about S at a, and likewise at b,c.

## The three local choices force a common clean witness

For each singleton S=apq as just described, with bp,cq clean, choose any z∈W(bc). The edges cp and bq are absent in F by the singleton property. Thus z differs from p and q. Try replacing T and the one packing triangle S by the three triangles

    abp, acq, bcz.

These triangles are pairwise edge-disjoint. Their F legs outside S are bp,cq,bz,cz, all clean. As in the argument for (1), the only possible obstruction in the remaining F components is either a diamond centered at b with leaves p,z or one centered at c with leaves q,z. Otherwise the exchange, keeping all other X members and one triangle per remaining F component, increases ν(G).

In the first case say that this choice at a is blocked at b. By (1) at b, both W(ab) and W(bc) lie in {p,z}. The vertex p is excluded from W(ab) by the singleton edge ap and from W(bc) by absence of cp. Thus

    W(ab)=W(bc)={z}.

A second choice blocked at b has to use the same diamond, since it uses the clean edge bz. Its other leaf has to be p. A choice at c cannot do this, since cp is absent in F. A different singleton at a cannot do this either, since it would also contain ap. The same reasoning holds for any blocking vertex.

Each of the three vertices has at least one such singleton choice, each choice has at least one blocking vertex other than its own vertex, and each blocking vertex can serve at most one choice. Consequently there is exactly one choice at each vertex, blocked at exactly one of the other two vertices, in a directed three-cycle. The clean lists on all three bases are the same singleton {z_T}, since the two lists at each blocking vertex are equal singletons.

In particular, for each T∈U and vertex a of T there is a diamond D(T,a) centered at a whose one leaf is z_T. Its other leaf w satisfies

    cw is a singleton edge for some c∈T∖{a}.                         (2)

Indeed the choice at the vertex c blocked at a is a singleton containing c and w. The edge aw is a spoke of D(T,a). The diamond is determined by the edge a z_T. No assertion about optimal singleton purchases has been used in these packing exchanges.

## Sharing a singleton between different members of U

Fix a vertex a and group the members T∈U containing a by their diamond D(T,a). For a singleton S=axy containing a, say that an arm ab of T at a uses x when bx is clean, and similarly for y. Say that S counts for a group at a if both x and y are used among the arms of members of that group. We prove that S counts for at most one group at a.

It suffices to show that if ab uses x in T=abc and ab′ uses y in T′=ab′c′ then D(T,a)=D(T′,a). This is automatic if T=T′. Otherwise the four vertices b,c,b′,c′ are distinct since X is a packing. Put z=z_T and z′=z_T′. If z=z′ the common spoke az determines the same diamond, so assume z≠z′. Neither z nor z′ can be any of b,c,b′,c′, since az,az′ are F edges. Neither is x or y, since ax,ay are singleton edges. Also none of x,y equals b,c,b′,c′. The four triangles

    abx, acz, ab′y, ac′z′

are edge-disjoint. If we delete T,T′ and S from a packing made of X and one triangle per component of F, these four would increase the packing number unless some other component cannot avoid the six clean legs

    bx, b′y, az, cz, az′, c′z′.

We check all possible obstructions.

1. The last four legs have known diamond supports D(T,a), D(T,c), D(T′,a), D(T′,c′). A diamond at a cannot be the one at c or c′ because its two centers must be adjacent in F. The diamonds at c and c′ cannot coincide either. If they did, cz′ would be clean and give a second clean witness z′ on ac.
2. The legs bx and b′y cannot lie in the same book or K₄. The vertices x,y are adjacent by a singleton edge. In a book they could not both be leaves, since leaves are nonadjacent in F, and otherwise xy would be a book edge. A K₄ containing both would also contain xy.
3. The edge bx cannot lie in any of the four known diamonds. Neither xz nor xz′ is in F, by the singleton property of axy and the edges az,az′. Thus x could not be a center in such a diamond, so b would have to be a center. A diamond carrying the leaf z′ would give a clean edge bz′ and a second clean witness on ab. For the two diamonds carrying z, being the other center would require ba or bc in F. Both are absent. The same argument excludes b′y from the four diamonds.

If D(T,a) and D(T′,a) differed, all six legs would now occupy different supported components, with unsupported legs imposing no restriction. Each single clean edge can be avoided by some triangle in its component. This gives the forbidden augmentation. Thus D(T,a)=D(T′,a), proving the asserted uniqueness of the group counted by S.

## Charging a group at a

Fix one nonempty group with diamond D having spine ah and leaves z,w. Its t members use labels z_T equal to z or w. Name z the more frequent label, breaking ties arbitrarily. Select both arms at a of every member with label z. If there is any member with label w, take one such member and select **only** its arm ac given by (2), so that cz belongs to a singleton. Let P be the set of selected arms. The endpoints of these arms other than a are distinct. If every label is z then |P|=2t≥t+1. Otherwise |P|=2·#{members labeled z}+1≥t+1.

All outer endpoints u of selected arms have uz in F. It is clean for all but possibly one, for which it lies in a singleton. For each clean uz the edge is a spoke in the diamond D(T,u) centered at u with leaf z. It follows that whenever two distinct such outer endpoints u,v satisfy uv∈F, the edge uv is a purchased spine in C₀. In fact uvz is an F triangle, and at least one of uz,vz is a clean diamond spoke, say uz. The unique page of its diamond containing uz has v as the other center. In particular no singleton can contain two of the selected outer endpoints.

Let n be the number of singleton triangles at a for which both x and y, in the notation S=axy, are used by selected arms. We now construct a cover.

* At each singleton away from a choose one purchase hitting all relevant singleton legs on paths a−p−u for au∈P. This is possible because it contains at most one selected outer endpoint and at most one of its edges is relevant for that base.
* For S=axy at a, buy the spoke ax or ay for each of x,y used by selected arms. Buy any one edge if none is used. This requires at most n purchases beyond the ordinary one per singleton. Every path a−p−u using a singleton edge is now hit unless the other leg is already purchased in C₀. In particular if both legs belong to singletons, the one away from a was dealt with in the first step.
* Start with B and C₀ in addition to these singleton payments. Delete all arms in P and the spine ah. Add az,aw. These two edges cover the F pages using ah and all clean witnesses on the deleted arms, whose labels belong to {z,w}.

To check this cover, an uncovered triangle with two deleted arms would require an unpaid edge between their outer endpoints, already excluded. An uncovered triangle using au∈P and ah would require hu unpaid in F. But the original clean witness z_T of au gives both u z_T and h z_T unpaid in F under the original cover C₀ plus one edge per singleton. Both are clean, the second a spoke of D. Thus hu could not be unpaid in that cover. All singleton payments can be chosen to include the original one per singleton, so this check persists. Every other triangle on a deleted arm is hit by the path checks above or by a retained purchase. No triangle of F is lost.

The resulting cover has size at most τ(G)−|P|−1+2+n. Minimality gives n≥|P|−1≥t. Every singleton counted among these n counts for this group, and none counts for any other group at a by the preceding section. Summing over the groups at a gives

    #{T∈U containing a} ≤ #{singleton triangles of F containing a}.

Summing over vertices yields 3|U|≤3s, as required.

## Scope

The proof allows arbitrary intersections of component vertex sets and does not use a bound on unsupported edges. Only the three indicated types of packing increases need be excluded. No extremality of G or maximality of X is needed. The proof concerns ordinary finite simple graphs and uses actual F triangles forced by the simultaneous presence of their three sides. No reduction of general strict failures to the stated residual shape or packing premise is claimed.

