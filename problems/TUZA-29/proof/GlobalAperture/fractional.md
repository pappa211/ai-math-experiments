# A fractional lower bound for the even two-matching complex

Ordinary argument, TUZA-29. This does not establish the desired integral vertex-cover lower bound in non-König graphs. No external mathematical theorem beyond elementary simplicial chains and the noted decomposition of fractional matchings is needed.

Fix a field. For a finite loopless multigraph G, M(G) consists of all edge sets of maximum degree at most two and with no odd cycle. A two-cycle made of parallel edges is allowed. For a simplicial complex with empty face, η is the smallest i+1 with nonzero reduced homology in degree i over the field, or infinity if none. A complex with only the empty face has η=0.

**Theorem.** Let F be a face of M(G), and let B be a set of other edges such that F∪B has maximum degree at most two. It may have odd cycles. Suppose each edge in B has at least one endpoint of degree zero in F. Then
    η(link_F M(G)) ≥ |B|/2.
In particular η(M(G)) is at least the fractional matching number of G.

## Filtering rule

Partition the vertices of a complex K into W and B. For any face T contained in W write K_T for the family of subsets S of B such that T∪S lies in K. Then
    η(K) ≥ min_T (|T| + η(K_T)).
Indeed use the augmented simplicial chains, graded here by cardinality, and filter by the number of vertices in W. In each quotient the boundary deletes only vertices of B, so the quotient is the sum of the augmented chains of the K_T shifted by |T|. Exactness gives the claim. Equivalently a cycle of cardinality below the right side can have all terms at its highest W-count filled without introducing new terms at that count, and one continues down.

## First restriction and conflicts

Apply this rule to the link, keeping B for the second stage. Fix outside T and put D=F∪T. Let A₀ be the anchors in B whose endpoints have D-degree at most one. Let A⊆A₀ consist of those b for which D∪{b} is in M(G). Write d_H(v) for degree using edge set H. We claim
    |A| − #{v : d_D(v)=1 and d_A(v)=2} ≥ |B|−2|T|.                 (1)

Charge each edge of B−A₀ to a D-degree-two endpoint. At such a vertex v at most d_B(v)≤2−d_F(v)=d_T(v) charges occur. Each edge of A₀−A closes an odd cycle and therefore joins the two endpoints of a path in D. At least one such endpoint v has d_F(v)=0, hence d_T(v)=1. It has d_A(v)≤1 because an incident anchor was rejected. Distinct rejected odd closures can share an endpoint only when parallel, for a path has only two ends. For two parallel rejected anchors both endpoints have F-degree zero, and we may charge them at distinct ends. Finally if d_D(v)=1 and d_A(v)=2 then d_F(v)=0 and d_T(v)=1, and this vertex received no previous charge. These charges are all bounded by the sum of T degrees, proving (1).

On A draw the graph joining two anchors when adding both to D violates the degree bound. Every such conflict occurs at a vertex counted on the left in (1), and each counted vertex gives only one conflict pair. A vertex of D-degree zero has at most two incident anchors, so no other degree constraints on subsets of A are needed. If c is the number of connected components of this conflict graph, counting isolated vertices, then
    c ≥ |B|−2|T|.

## One representative per component

Choose one representative in each of the c components and apply the filtering rule to K_T again, keeping these representatives. Vertices not in A are absent and have no role. Write Q for the fixed face of nonrepresentatives and D'=D∪Q. At most |Q| representatives acquire a degree conflict, since each such representative is in a component containing a member of Q. All remaining representatives are jointly compatible with D' in degree.

Of these, at most |Q| more close an odd cycle individually when added to D'. Such a cycle must use some member of Q since each representative belonged to A. The cycles are disjoint, because the union of D' and all the still degree-compatible representatives has maximum degree two. Delete those representatives. There remain r≥c−2|Q| representatives. In the union with D', every odd cycle now uses at least two representatives. The sets of representatives in these cycles are pairwise disjoint, and the only restrictions are to omit at least one member of each. Thus the final complex is a join of boundaries of simplices on disjoint sets of sizes at least two, and possibly a simplex on the remaining vertices.

Its η is at least r/2. Indeed a free vertex makes the complex a cone, and a boundary on h vertices contributes h−1 to η under a join. This last fact follows from the augmented chains of a join being the tensor product when graded by cardinality. It covers also the empty join. Consequently |Q| plus this η is at least c/2. The two filtering steps give η(K_T)≥c/2 and η(link_F M(G))≥|B|/2 as asserted.

## Passing to fractional matchings

Double the edges of G as distinct parallel copies to obtain G'. The natural simplicial projection M(G')→M(G) has a section by choosing one copy of each edge. Indeed the projection merely discards duplicate parallel copies from selected subsets. Hence homology of M(G) injects into that of M(G'). Apply the theorem to F empty and any B of maximum degree two in G'.

For completeness, an extreme fractional matching (nonnegative edge weights, sum at most one at each vertex) consists of a weight-one matching and disjoint odd cycles at weight one half. Remove the weight-one edges and their endpoints. In a component of strictly fractional positive weights, if more edges than vertices with a tight degree constraint occur, the homogeneous equations at these vertices have a nonzero solution. A sufficiently small perturbation by both signs along that solution contradicts extremality. Any tree component has two slack leaves and therefore too many edges. A remaining component must have exactly as many edges as vertices, every vertex tight, and minimum degree at least two. It is a cycle. An even cycle admits an alternating perturbation, and the tight equations on an odd cycle force weight one half throughout. Taking an optimum extreme point, use two copies of each weight-one edge and one copy of every half edge for B. Its size is twice the fractional matching number. This proves the corollary.

For an ordinary bipartite graph J, König's theorem also gives η(M(J))≥vc(J). The argument with F empty works for graphs containing triangles as well, though the equality of fractional and integral cover may fail.

## A useful link version

Let C,I partition the vertices of a graph with I independent. For a fixed internal face F on C, let p=|C|−|F|, the number of path components on C including singleton vertices. If one can assign all 2p remaining slots at the C vertices to crossing edges using each I vertex at most twice, then the complex of crossing extensions of F has η≥p. Apply the theorem to the graph retaining F and the crossing edges only, allowing duplication of crossing edges if necessary by the same retraction. This holds in particular if the neighborhood in I of every set S⊆C has size at least half the sum of 2−d_F(v) over v∈S, by matching the slots to two copies of every I vertex.

The unresolved difficulty is that taking I to be a maximum independent set enforces this Hall condition for independent S only. At F empty the full condition would imply |I|≥|C|. Filtering first by all edges inside C therefore gives no general integral proof.
