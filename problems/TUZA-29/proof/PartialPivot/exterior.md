# Exactly how much one link can force

Ordinary argument, 14 December 2026.

Fix any finite simple graph J with at least one edge and no isolates. Realize J as the induced neighborhood of a specified vertex v of a finite simple graph G. For each nonempty matching M of J, let k=|M|, let S be the k matching edges together with the 2k spokes from v to their endpoints, and put

    R_M = { e ∈ E(J)∖M : e has at least one endpoint in V(M) }.
    b(M) = max { vc(H) : H ⊆ R_M is triangle-free }.

Here H is viewed as a graph on the link vertices and vc is ordinary vertex-cover size. Write τ for minimum edge cover of the triangles, and define the gap

    g_G(M) = τ(G) − 2k − τ(G−S).

For the partial fan test one needs g_G(M) ≤ 0.

**Theorem.** For every realization G and every M one has g_G(M) ≤ b(M)−k. There exists a single realization G attaining equality simultaneously for every M.

Consequently the statement that in every realization at least one fan at v passes is equivalent to the existence of one M with b(M) ≤ |M|. Even allowing M to depend on the entire graph does not change the answer to this universal question at a prescribed link. The pivot itself is prescribed. Existence of a passing fan at some vertex of every graph remains an open question here.

## Upper bound

Take a minimum cover of G−S and add M. This covers every triangle avoiding v, since the only missing non-spokes were M. Consider the unbought edges of R_M. They form a triangle-free graph, since any triangle among them avoids v. Buy spokes from v to its minimum vertex cover. Every page missed by the residual cover was either based on M or had its base in R_M. Extra cost is at most k+b(M), proving the upper bound.

## A path enforcing a pair of alternatives

Take two marked edges with disjoint endpoints, with no other edges among those four endpoints. Use a path on seven vertices p₀,…,p₆ whose first and last edges are the marked ones. The middle three vertices are fresh. In addition to the consecutive edges join all pairs at distance two along the path. Its only triangles are the five consecutive triples. Each distance-two edge occurs in exactly one such triangle, so its purchase can be replaced by a purchase of an unmarked consecutive edge of that triangle.

For any fixed purchases of the two marked edges, the minimum number of extra purchases is two plus one if both marks are unbought. Indeed we are covering the five edges of a six-vertex path by vertices, representing its six consecutive-edge variables. The four internal variables already have to cover the three edges among them, requiring two choices. If at least one endpoint is bought two suffice. If neither endpoint is bought, both outer internal variables are required and one additional variable is needed for the middle edge.

We may add as many such paths as desired, using fresh internal vertices each time. No new edges between old vertices are added. No triangle can contain fresh internal vertices from distinct paths. All triangles involving a path's internal vertex are precisely its consecutive triples, by the condition on the old endpoints.

## Construction attaining every bound

Start with J and the vertex v joined to all of J. Index the nonempty matchings by i. Choose H_i ⊆ R_{M_i} triangle-free with vc(H_i)=b_i=b(M_i), and put D_i=E(J)∖E(H_i).

For each i create a group of new marked edges on mutually disjoint fresh endpoints, also disjoint from all other groups. There is one edge labelled e for each e∈D_i, together with b_i additional unlabelled edges. Use the path construction for the following pairs of edges.

1. Each pair of new marks from different groups.
2. Each new labelled mark and its labelling edge e of J.

The paths are valid since one of the two marks is always a new edge with private endpoints and there are no cross edges among the four old endpoints. No path uses v, so its neighborhood is still exactly J. Write p for the number of paths, w for the number of new marks and K=2p+w.

Fix a set D of purchased edges of J. Excluding the cost of D, the minimum cost of covering all paths is exactly

    K − max_i [ b_i + |D∩D_i| ].

To see this, in a solution where a path has both marks unbought, buy one of its new marks for one unit and save one unit on the path. This can never increase the cost of any other path. Thus we can insist that every path has at least one mark bought, at path cost 2p. All unbought new marks then belong to a single group. In group i they can be precisely the unlabelled marks and those whose labelling edges belong to D, giving the formula.

For a cover of G, the edges D must cover all triangles of J. The spokes must cost at least vc(J−D) to cover the pages. For every i we have

    b_i ≤ vc(J−D) + |D∖D_i|,

since buying one endpoint of every edge in D∖D_i extends a vertex cover of J−D to one of H_i. The formula now gives total cost at least K. Equality is attained by setting D=D_i for any i, using b_i spokes to cover H_i and unbuying the indicated marks of group i. The triangles of J are covered since H_i is triangle-free. Thus τ(G)=K.

Take this optimum for i. All k edges of M_i were bought, since they belong to D_i. After deleting S the remaining pages are covered by the surviving edges of D_i alone. Indeed H_i has no edge disjoint from V(M_i). Discard all b_i purchases of spokes, whether those spokes were deleted or not, and discard M_i. Every surviving triangle avoiding v is still covered. Consequently

    τ(G−S) ≤ K−k−b_i.

Together with the universal upper bound this gives g_G(M_i)=b_i−k for every i, as asserted.

## Optional strengthening of the realization

If J is triangle-free then this G has no four-clique. The initial cone has none. A four-clique touching a fresh path vertex would have to be contained in that path square, whose cliques have at most three vertices.

For any positive integer d, one may make every edge except the spokes at v belong to at least d triangles without altering any of the gap equalities. At every old non-spoke edge attach a complete tripartite graph with part sizes d,d,d+1, identifying that edge with an edge from a small part to the large part. All other vertices are fresh. In particular the attachments do not change J, and they preserve absence of four-cliques. They introduce no further triangles than the tripartite ones. The d² edges between the two small parts cover all new triangles even if the marked edge disappears. Their cost is necessary independently of whether that edge was bought. Indeed the d²(d+1) triangles require d² purchases and equality forces all purchases to be between the two small parts by counting incidence. Even the graph with the marked edge deleted still costs d², since a cheaper cover could be augmented by the marked edge to violate the equality condition. Thus the same additive constant enters the original and every residual cost.

In particular one may enforce minimum edge multiplicity δ(J), the minimum degree in the prescribed link. This padding does not remove passing fans at other vertices.

## Packing check

All the realizations above satisfy Tuza. Each path supplies two edge-disjoint triangles that avoid its two marked edges, namely the triples with vertex indices 1,2,3 and 3,4,5. These choices are disjoint across paths. Every new mark appears in some path. This follows directly from labels for labelled marks. For an unlabelled mark there are at least two groups, since in the one-matching case J is a single edge and b₁=0. Each group contains a labelled mark because D_i contains M_i. Thus 2p≥w and twice the indicated packing size is 4p≥K. For a tripartite attachment omit the endpoint in the large part of its shared edge and use d² disjoint triangles on the balanced remainder, by taking indices (i,j,i+j) modulo d. These triangles avoid every old edge.

## A small control with failure of the local criterion everywhere

Use the Petersen graph J in its description by the ten two-element subsets of a five-element set, adjacent when disjoint. It is triangle-free, so b(M)=vc(R_M). The finite check [petersen.py](petersen.py) gives the counts below. The program loops over every subset of k edges for 1≤k≤5, retaining exactly those with 2k endpoints, and computes vc by taking the cheaper choice of endpoint on the first uncovered edge. Every vertex cover must contain one of these endpoints. There are no larger matchings.

    k   b(M)   number
    1     2       15
    2     4       75
    3     4        5
    3     5      140
    4     5       60
    4     6       30
    5     6        6

Thus no matching in this cubic link forces passage. The theorem gives a four-clique-free graph with minimum edge multiplicity three in which every nonempty fan at the specified degree-ten pivot fails.

On the other hand, take the graph on two-element subsets of a seven-element set, again adjacent when disjoint. Every link is the Petersen graph, by using the five points outside the designated pair. Consequently the criterion based solely on the link fails at **every** pivot in this graph. Yet every one-triangle fan passes. To see this, fix two of the seven points and partition the graph vertices into the pairs meeting them and those avoiding them. No three disjoint pairs lie in either part, so each graph triangle contains exactly one internal edge of the partition. Each graph edge belongs to three triangles, and there are 21·10/2=105 edges and hence 105 triangles. Buying the internal edges gives cost 35, optimal by incidence counting. Removing the three sides of one triangle destroys exactly seven triangles, since only that triangle uses more than one of the removed edges. The 98 surviving triangles therefore cost at least 33. This proves the assertion.

The two graphs have identical links at the pivots being compared. They illustrate the need for the external cover cost or a global choice of pivot, even at small fixed link degree. Neither is a counterexample to the partial fan test with a free choice of pivot.
