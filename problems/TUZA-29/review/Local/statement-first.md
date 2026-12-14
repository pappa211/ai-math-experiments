# Independent statement-first review of bounded exchanges

This is an ordinary mathematical argument, written before inspecting any campaign proof notes. It uses the two statements as sent to me. No formal verification or priority claim.

## Result of the attack

I find both statements true. In fact the same graph works for all integers k in [1,t] for arbitrary t at least max(2,d). It has a family of kp distinct triangles split into k packings with no augmentation losing at most r triangles, even if the new family need only have edge loads at most k. The largest size achievable by a union of k packings is exactly 3kp/2. The edge transversal number is exactly 3p(1−α/q), where q is even, α is positive, and α/q < min(1/3, ε/3). Thus ν=3p/2, τ>(3−ε)p and, with k=2, τ>(3/2−ε)·2p. Both assertions hold at minimum edge triangle multiplicity at least d.

## Small independence and large girth

Set L=max(3,r) and η=min(1/3, ε/3). There is a nonempty simple graph B on q vertices with girth greater than L, a perfect matching, and independence number α<ηq. Here is a derivation. Start with n labeled vertices and include edges independently with probability s=n^(−1+1/(L+1)). The expected number of cycles of lengths 3 through L is at most L(ns)^L=o(n). For fixed 0<δ<η/3 the probability of an independent set of size m=ceil(δn) is at most 2^n exp(−s m(m−1)/2)=o(1). Thus for large n we can destroy all short cycles by deleting at most n/4 vertices and have independence number <δn. In the remaining graph, take any maximal matching and restrict to the vertices it covers. The discarded unmatched vertices were independent, so q>3n/4−δn>n/2. This proves the claim. In particular B has no isolated vertices.

Take a finite simple bipartite graph I covering K_(3,q) with girth greater than max(12,2r). To construct it, from a graph J of finite girth g take the cover whose fibers are the binary vectors indexed by E(J). Crossing an edge toggles its own coordinate. Any cycle upstairs projects to a cyclically nonbacktracking closed walk downstairs by local bijectivity. A walk of this kind of length at most g must be a simple g-cycle, since a repeated vertex before closure gives a shorter simple cycle by taking a shortest repeated-vertex interval. A simple cycle toggles a nonempty set of coordinates once each so cannot close upstairs. Girth strictly increases. Iterate finitely, stopping also if a forest is reached.

The q-valent vertices X of I are called points (the side over the part of size three). The 3-valent vertices H are called blocks (the side over the part of size q). Each block has one point of each type A,B,C, and projects to a label in [q]. The blocks at any point have all labels once each. Distinct blocks share at most one point. Put b=|H|>0 so q|X|=3b and b is even.

## The base graph F

Red edges join the three points of each block in the directed cycle A→B→C→A. Directions only index the construction. For each point x define a graph B_x on the incident blocks, isomorphic to B. Prescribe a maximum independent set S_x by its block labels. Use the same label set at all points of a given type, and disjoint label sets across types, possible since 3α<q. Relabel a copy of B so its chosen maximum independent set is S_x. At x let y_h be the successor of x in h, for each incident h. For every pair h,h' adjacent in B_x add a blue edge joining y_h to y_h'. Each red edge is represented by a simple path of length 2 in I. Each blue edge is represented by a simple path of length 4, with middle point x. Two different paths for one pair of endpoints would yield a cycle of length at most 8. Thus blue edges do not repeat and have unique generating data, and the colors are disjoint.

Here are all triangles of F. The union of the three representative paths is connected and has at most 12 edges, so it is a tree. The three arms from the median of the triangle vertices have lengths determined by the pairwise path lengths.

* Distances 2,2,2 give lengths 1,1,1. This is a red block.
* Distances 2,2,4 give lengths 0,2,2. This is a blue pair and its generating point, with two red spokes.
* Distances 2,4,4 give lengths 1,1,3. The median lies at a block having two endpoints and a third point x on the long arm. Both blue edges would require x to have both endpoints as its successor within this block. Impossible.
* Distances 4,4,4 give lengths 2,2,2. The median is a common point x, and the three different incident blocks would give a triangle in B_x. Impossible.

A blue edge lies in exactly one triangle. A red edge lies in exactly one all-red triangle. Hence no K4 exists, with or without a blue edge.

Define Γ on H by the union of all edges of the B_x. These edges are unique since distinct blocks share at most one point. Every subgraph on at most r vertices is a forest. If a simple cycle of length at most r uses one point-label x throughout, it contradicts the girth of B_x. Otherwise compress each maximal circular run with one point-label into a path from its first to its last block via that point in I. Consecutive point-labels differ and each run has distinct endpoints. The resulting nonempty cyclically nonbacktracking closed walk in I has length at most 2r and hence contains a cycle of length at most 2r, impossible.

## Uniform expansion and exchange bound

Replace each point by an independent set of t clones indexed by Z/tZ and each edge by all t² edges between its two fibers. This simple graph G projects cliques injectively to F and hence is K4-free. Every edge is in at least t triangles by extending a base triangle. Write p=bt². Fix 1≤k≤t. Choose k different residues c, and in each red block take the triangles whose three clone indices sum to c. For each c these form one packing of p triangles, since any two indices determine the third. The union D_k consists of kp distinct triangles saturating all red edges to load k.

Suppose a family Q of distinct triangles of edge loads at most k loses at most r members of D_k. For each block h write a_h for the number of red triangles of Q projecting to h. Then u_h=kt²−a_h≥0 by the capacities on any one of the three red edge fibers. Also u_h is at most the number of lost members in h. Thus at most r blocks have positive u_h. Every nonred triangle of Q projects to a pair hh' of Γ. Its red edge from h belongs to the one specified red edge fiber from h for this pair. Consequently its pair multiplicity is bounded by min(u_h,u_h'), even if Q changed all colors or added new internal triangles. On the support of positive u_h root each component of the induced forest of Γ, and charge each pair multiplicity to the child. The number of nonred triangles is at most Σ_h u_h. Therefore |Q|≤kp. For k=1 this prohibits every improving move that deletes at most r packing members and inserts any compatible family, since the ultimate set difference can only be smaller.

All triangles use at least two red edges, and G has 3p red edges. Hence edge loads at most k allow at most 3kp/2 triangles. For each x take a perfect matching of B_x. Each matching pair supplies a blue-based triangle in F. These triangles are edge-disjoint since every red edge is assigned exactly once by its tail and every blue edge has a unique generator. There are q|X|/2=3b/2 of them. Lift using the same k residue classes of index sums to attain 3kp/2 by k packings of distinct triangles. In particular ν=3p/2.

## The minimum transversal

Partition red edges of G by their base tail x and blue edges by their generating point x. Fix any edge transversal C. For one point x and each clone i of x let m_(i,h) be the number of unselected red spokes from i into the successor fiber of incident block h. Choose i maximizing Σ_h m_(i,h), and write w_h=m_(i,h). Thus at most tΣ_h w_h red edges at x are unselected. For every edge hh' of B_x all w_h w_h' blue edges joining the unselected endpoints must belong to C. These sets are disjoint. We have

    t Σ_h w_h − Σ_{hh' in E(B_x)} w_h w_h' ≤ t² α.

Indeed independently choose each h with probability w_h/t. Every induced vertex set has size minus edge count at most α, by deleting at most one vertex per edge, so take expectations. Thus C contributes at least t²(q−α) edges at x, giving τ≥3p(1−α/q).

For equality, take all red edges except the fibers of outgoing spokes indexed by S_x at each x. Each blue-based triangle is covered by independence of S_x. A block h cannot be missed since its label cannot belong to all three of the prescribed pairwise disjoint label sets. This attains the bound.

## Scope

This gives τ/ν=2(1−α/q)<2, approaching 2 as η→0, so these graphs obey Tuza. The obstruction applies to guarantees using only bounded exchange stability of the provided packing or union. It neither rules out an algorithm selecting different stable families nor yields a counterexample to τ≤2ν. The incidence girth and the point-label compression are essential for this specific proof. Blowing up introduces extra red triangles, so counting lost slots after all internal replacements, before charging to the forest, is necessary here.
