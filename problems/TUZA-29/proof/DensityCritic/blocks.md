# Clique blocks when each edge occurs at most three times

Private TUZA-29 • 14 December 2026 UTC • ordinary proof, pending review

Use [savings.md](savings.md). In a finite simple graph G assume each edge occurs in at most three triangles. Let ν be the maximum number of edge-disjoint triangles and τ the minimum number of edges meeting all triangles.

An isolated four-clique in this note means a four-clique sharing no edge with any *other four-clique*. It may have exterior triangles at every edge. A double block is two four-cliques on a common triangular face with their two noncommon vertices nonadjacent.

**Theorem.** The inequality τ≤2ν holds if there is at most one isolated four-clique. Arbitrarily many double blocks and five-cliques are permitted. An estimate below also covers mixtures with more isolated four-cliques under an explicit packing condition.

## Decomposition

If two four-cliques share an edge, they must share a third point, as otherwise the edge has four distinct tips. The five vertices therefore form a five-clique or a double block. A five-clique is a separate triangle component by the multiplicity bound. In a double block denote the common face by abc and the other vertices by d,e. Each of ab,ac,bc already has three internal triangles. A further four-clique meeting this block at an edge would share a face with one of the constituent four-cliques. Every face includes at least one edge from abc, and the fourth point must therefore be in this block. Thus the blocks are edge-disjoint. An isolated four-clique and each of the six outer edges of a double block have at most one exterior triangle per edge.

Handle five-cliques separately at cost four and rank two, using any triangle and its opposite edge to cover, and two triangles sharing a single vertex to pack. For the upper rank bound, packing three inside a five-clique would leave a single edge in a graph with even degrees. Remove those components in the rest of the proof.

Let F be the family of triangles lying in no four-clique. Every row of F avoids four-cliques even in its own pair shadow, which is contained in G. For a maximum packing P of F, let k_Q count the packed edges in a block Q. Each such edge is private in F by multiplicity. Let l_Q be the maximum number of triangles internal to Q that can be packed avoiding these k_Q edges. Write c_Q=2 on isolated four-cliques and c_Q=3 on double blocks. Then

    τ(G) ≤ 2|P| + Σ_Q (c_Q − k_Q/2),
    ν(G) ≥ |P| + Σ_Q l_Q.

For the packing assertion append the independent choices in each block. For the cover assertion, each isolated four-clique has three covers by opposite pairs. Each double block has three covers of the form ab,cd,ce, obtained by choosing which common-face vertex is opposite the chosen common edge. Choose independently and uniformly among these covers at each block. Each possible exterior contact side is purchased with probability 1/3.

Mark each of the k_Q packed exterior contacts in F. If a packed exterior row has all three sides marked, it is an isolated row in F. Such a row uses three different blocks, because a triangle with two sides of the same block is internal. In the double block case this follows from the induced graph on the five vertices, with the only missing pair de. The probability of the row remaining uncovered by the random purchases is (2/3)^3. Delete all such rows from F, using one further purchase per surviving uncovered row. The remaining packing is still maximum in the remaining family, so savings.md applies. Each removed row costs in expectation at most 8/27, which is below its allocation 2−3/2. This proves the cover estimate, including a strict improvement whenever such a row occurs.

## No isolated four-clique

A double block permits l_Q≥1 always, by appending abc. With k_Q≤1 it permits l_Q≥2. For example if ad is occupied, take bcd and abe. Thus 2l_Q−c_Q+k_Q/2 is nonnegative at each double block. This proves the first assertion and the same proof works for triangle families obtained by discarding additional exterior rows.

For an isolated four-clique the contribution is nonnegative if l_Q=1, or if k_Q≥4. Thus in mixtures the bound still follows provided the summed contributions of all blocks are greater than −1, by integrality. The only negative contributions are from isolated four-cliques blocked by two or three occupied sides.

## At most one isolated four-clique with arbitrary double blocks

Suppose one such isolated Q is present and τ(G)>2ν(G). In the estimates above choose any maximum packing P of F. The only way to have the summed contributions at most −1 is that Q has k_Q=2 and l_Q=0 and each double block contributes exactly zero. In addition there is no all-marked row of P by the strict part of the estimate. This applies to every maximum of F.

The two occupied edges in Q are opposite, since any two incident edges leave the opposite face free. Let e be one of these occupied edges with exterior owner X. It is bare in F. Indeed an exterior private alternative Y for X would use no edge of Q. To see this, exterior triangles using different Q edges are pairwise edge-disjoint. Adjacent contacts with the same tip would make a further four-clique sharing that face, and opposite contacts with the same tip would make a five-clique. Distinct tips outside the block give disjoint edges. Also e itself occurs only once in F. Thus replacing X by Y in P would yield another maximum of F with just one occupied Q edge, a contradiction.

Choose the opposite pair of Q purchases containing e. It prepays X. The final observation of savings.md makes the exterior estimate strict, since X has one or two marked sides and is bare. No all-marked rows require random purchases. The summed contributions were at least −1, so integrality gives τ(G)≤2ν(G), a contradiction.

For the terminology above, the number k_Q is counted at P before any purchases. The fact that all exterior maxima have two occupied opposite sides is a consequence of the assumed strict failure, not an additional premise.
