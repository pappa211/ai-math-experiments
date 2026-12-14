# Excluding a unique fully supported member

Ordinary argument, 14 December 2026. Not formally verified. Use the conventions of private.md. A member is fully supported when none of its sides is private.

**Claim.** Let F be connected through shared sides, critical for cover number, of rank h and cover number 2h−1. Suppose each side is avoidable by a maximum packing and every member belongs to a maximum packing. If F has exactly one fully supported member then it contains a subfamily of rank h−1 and cover number 2h−2.

In the setting of the reduction at the end of private.md, the sole active component of G thus has at least two fully supported members. Indeed, the border forbids the claimed subfamily after adjoining the other components. Member extendability is available by proof/Distribution/rank-preserving.md.

## Two preliminaries

A critical family cannot be split into two parts that both use a side p and that have no other shared side. Indeed, let t_i be the cost in part i after dropping all members through p and let t_i+d_i be the cost in that part when all members must be covered without p. The total cost is
\[
 t_1+t_2+\min(1,d_1+d_2).
\]
The first two terms do not change on deleting a member through p. To lower the total by deleting such a member of part 1 requires d_1>0 and d_2=0, impossible also for part 2. This applies in particular to a partition obtained by removing a cut vertex of the hypergraph on nonprivate sides.

We recall an elementary matching decomposition to specify all the facts we need. For a graph B choose A maximizing
\[
 o(B-A)-|A|
\]
where o counts odd components, then maximizing |A|. All components of B−A are odd since deleting a further vertex of an even component would add at least one odd component. Write a=|A| and c for the component count. Each component D has a perfect matching after deleting any one vertex. The graph B has maximum matching size (|V(B)|−c+a)/2, and every maximum matches all A vertices into distinct components of B−A.

For completeness prove these facts by induction on the number of vertices, with the empty graph immediate. For every nonempty X in D, maximality and the tie break give o(D−X)−|X|<1, hence at most −1 by parity. Thus for every v in D and S in D−v one has o(D−v−S)≤|S|. By the induction matching formula on the smaller graph D−v it has a perfect matching. Every Y in A has neighbors in at least |Y| of the components, since otherwise restoring Y and comparing A minus Y with A would increase the objective. Therefore we may match A into distinct components by the bipartite matching theorem, then complete internally in the odd components leaving one vertex unmatched in each untouched one. Conversely any matching leaves at least one unmatched vertex in each component receiving no edge from A. Equality necessitates matching all of A as asserted.

## Project off private sides

Write T for the unique fully supported member, U for its three sides. Every other member has exactly two nonprivate sides by the avoidability argument in private.md. Let B be the graph on the nonprivate sides with an edge joining those two for each member other than T. Regard U as an additional hyperedge of size three. Cover and packing on these vertices exactly model F, including after deleting members, since an individual private side purchase may be replaced by either nonprivate side of its member. Graph edge endpoints are incident physical pairs, and their third side is private, never another vertex of B.

B is connected. The graph together with U is connected by the hypothesis, and every vertex of U is nonisolated in B by nonprivacy. If B were disconnected, some component would meet U in a single vertex p, giving the forbidden split at p.

By criticality, deleting T gives graph cover number 2h−2. If B has matching number h−1 this already proves the claim. Otherwise B has matching number h, because T occurs in some maximum and its removal thus leaves rank at least h−1. Put
\[
 d=|V(B)|-2h.
\]
Every u in U is exposed by a maximum matching of B since a maximum of F avoiding u cannot use T. Hence d≥1. Every maximum independent set of B contains all U since a minimum graph cover meeting U would cover F. Its size is d+2. The maximum independent size with the additional hyperedge U imposed, so forbidding containment of U, is d+1. Deleting any one graph edge while retaining U restores independent size d+2 by criticality of F.

Apply the matching decomposition. Then c=d+a, and U is disjoint from A since all A vertices are compulsory in B matchings. The union of maximum independent sets of the c components is independent in B. Thus
\[
  \sum_D (\alpha(D)-1)\le 2-a,
\]
and in particular a≤2. Every vertex of A is exposable in a maximum of F, which necessarily uses T.

## Case a=2

All components are cliques and c=d+2. Choosing a vertex in each gives a maximum independent set of B, so the three U vertices are separate singleton components. Each has a neighbor in A. Each z in A has a neighbor outside U and A. Indeed a maximum of F avoiding the other A vertex must use T. The remaining h−1 graph edges cannot all be internal to the components since their internal capacity sums to h−2.

Delete an edge from z to such a neighbor outside U and A. With U still imposed there must be an independent set of size c, using both endpoints of the deleted edge. This set cannot contain both A vertices since then it contains none of U and has size at most 2+(c−3). Thus it contains z alone from A, and at least two U vertices are required. Consequently z has at most one neighbor in U. The two such bounds cannot account for all three singleton components.

## Case a=1

Write A={z}. Every component meets U, or the split at z would be forbidden. A maximum of F exposing z uses T and h−1 internal component edges, their total capacity. Thus deleting U must preserve the matching number of each odd component and no component contains more than one U vertex. Therefore c=3, d=2. The graph independence number is four. At most one component is not a clique.

If all three are cliques, every maximum independent set uses z and one vertex in each. In each clique the unique nonneighbor of z is its U vertex, since the latter must occur in every such set. No clique is a singleton, by connectivity of B, so each has size at least three.

A clique of size at least three in B consists of pair resources through one common ground point, its center. Indeed a pairwise meeting set of pairs not of this form would be a triangle, but the third side of two adjacent vertices in B must be private. Furthermore any outside vertex adjacent to two clique vertices must contain this center. Otherwise it is the private rim between those clique vertices. It follows that z as a physical pair contains every one of the three centers. Each center is on the corresponding side of T. The pair z lies outside U, so it contains at most one point of T, and the three sides of T have no common point. This is impossible.

If there is one nonclique component D, its independence number is two. A maximum independent set in D and a vertex from each of the other two components give a maximum independent set of B. Thus both clique components are singletons, and every maximum independent set in D contains its U vertex u. In particular D−u is a clique. Since D is connected and has perfect matchings after any vertex deletion, u has at least two neighbors, and D cannot have size three since then it would be a triangle. Hence D−u has size at least four. By the preceding geometry all D vertices including u are spokes at a common center on u.

Write T=ijk, u=jk. The singleton components ij,ik are both adjacent to z, so z=ip for an outside point p. Hence jp,kp are private rims. If the center of D is j, the only D spokes that could meet ip are ji,jp. The first is a singleton vertex outside D and the second is private. The center k gives the same obstruction. There can be no edge from z to D, contradicting connectivity.

## Case a=0

B is connected, so c=1, d=1, and the unique maximum independent set of B is U. Every vertex outside U is adjacent to at least two vertices in U, since otherwise it could replace one of them. It must be a pair from a corner of T to an outside tip, and is adjacent to the two U sides at that corner. No tip can occur at two corners since the other leg of each such contact is private.

All vertices at one corner form a clique since a nonadjacent pair together with the opposite side of T would be another independent triple. Those at different corners are nonadjacent as their tips differ. Thus at most two corners have vertices, and at least two do since every U vertex is nonisolated. Write T=ijk with active corners i,j and respective tip sets X,Y. The two cliques have even sizes. In fact a maximum using T requires h−1 edges of the two cliques on exactly |V(B)|−3=2h−2 vertices.

Now F contains the full cone at i on X together with k as leaves, and the full cone at j on Y together with k as leaves. The cliques supply the pairs of tips while contact with ik or jk supplies the members at k. Their shadows are disjoint and both leaf counts are odd. Together their rank is (|X|+|Y|)/2=h−1 and their cover cost is 2h−2. This proves the claim.
