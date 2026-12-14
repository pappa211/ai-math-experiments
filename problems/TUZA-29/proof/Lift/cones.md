# Simultaneous matching choices in induced cone blocks

Ordinary mathematics, pending independent check. A packing is maximum when it has maximum cardinality. In a graph an edge is compulsory when every maximum packing of triangles uses it. For an ordinary matching problem, distinguish a compulsory matching edge from a compulsory matched vertex.

## Basic composition principle

Let B_i be pairwise edge-disjoint **induced** subgraphs of G such that the sum of their triangle packing numbers is ν(G). A triangle not internal to any B_i uses at most one edge in each B_i, since two of its edges would put all its vertices in that induced subgraph. For each such external triangle, at least one of its edges is compulsory in its own B_i. Otherwise independently choose one maximum packing in each B_i avoiding its single requested edge when there is one. Appending the external triangle strictly exceeds ν(G). Thus a cover of every B_i containing all its compulsory edges covers all triangles together. The same argument works for any blocks in which every external triangle has at most one resource per block. Empty edge sets are harmless.

## Cone with triangle-free rim

Let B be the cone with apex x over a triangle-free graph J, induced in G. Its triangle packings are exactly ordinary matchings of J. Write D for the vertices unmatched in some maximum matching of J. Put A=N(D) outside D and C the remaining vertices. By Gallai–Edmonds, each component D_j of J[D] is factor-critical, J[C] has a perfect matching, and each maximum matching matches A to distinct odd components, uses a perfect matching in C and a near-perfect matching in each D_j. In particular

    2ν(B) = |C| + 2|A| + sum_j (|D_j|−1).

Let f be the number of edges in every perfect matching of J[C]. The compulsory edges of B are exactly the spokes to A and C, and those f rim edges. Indeed D vertices are exposable by definition, so no incident matching edge can be compulsory. Every maximum matches A into D. Any perfect matching on C may replace the one in a fixed maximum without affecting other edges.

The minimum cost of an internal cover containing every compulsory edge is exactly

    |A|+|C|+f + sum_j (|D_j|−α(D_j))
    = 2ν(B) + f − |A| − sum_j (α(D_j)−1).

After buying the compulsory edges, the remaining constraints are the cones over the D_j. In each, a cover can move purchases of rim edges to either endpoint spoke without raising cost, exactly giving a vertex cover on D_j. This also proves optimality with the compulsory-edge requirement.

Consequently Tuza holds whenever a collection of such induced cones has total packing number ν(G) and

    sum_i f_i ≤ sum_i |A_i| + sum over all odd components (α(D_j)−1).

In a four-clique-free graph the rim of every induced cone is triangle-free. This criterion includes single triangles (deficit one), independent diamonds (surplus one), even wheel rims (balanced), and odd wheel rims of length 2r+1 (surplus r−1). It allows arbitrary matching-covered perfect regions even when all spokes are needed. It does not furnish such a collection in every graph. For a lone cone, the original inequality itself follows immediately by purchasing endpoints of a maximum matching. The point here is the different expenditure when every compulsory edge has to be paid simultaneously.

## Stronger composition with arbitrary cones

If an induced cone B has a maximum triangle packing with all members through the apex x, the construction of B.P in the TUZA-1–26 synthesis gives a cover of cost at most 2ν(B). It already buys every compulsory edge except possibly an inactive matching base. Indeed an omitted matched spoke is at an active matching pair with an old page avoiding x. Swapping that single triangle for its old page omits the spoke from a maximum. This uses that an old page avoids every other matching base since its triangle cannot contain two disjoint matching edges. All active matching bases are bought, and edges outside the original packing are individually avoidable by that packing itself. Any inactive base failing to belong to all maximum rim matchings is also avoidable. Thus adding only the inactive bases fixed by all maximum rim matchings suffices for composition. One may deduct the actual savings of the B.P cover. The precise internal cost for triangle-free rims above needs no B.P classification.

This gives only sufficient conditions, not a way to exclude the residual fixed bases. Noninduced pieces require care about additional triangles meeting several of their edges.
