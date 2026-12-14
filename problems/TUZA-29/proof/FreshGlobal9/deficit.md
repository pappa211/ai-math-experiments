# A packing deletion profile and its boundary case

Ordinary notes, 14 December 2026. All graphs are finite and simple. This is a partial reduction, not a proof of Tuza.

For a packing P write G−P for deletion of all its edges, k=ν(G), and put

    f(P) = τ(G) − 2|P| − τ(G−P),       L = max_P f(P).

Adding one triangle to P increases f by at most one, since its three sides pay for every lost triangle. A strict counterexample minimal by number of edges has τ(G)=2k+1 and f(P)≥1 for every nonempty P. Indeed deleting the edges of a triangle lowers the cost by at most three and reduces packing number by at least one. The same smaller-graph bound applied after deleting P proves the second statement.

## First and last maxima

Let P be a maximum-cardinality packing among those with f(P)=L. In F=G−P every nonempty packing Q satisfies

    τ(F) − τ(F−Q) ≤ 2|Q|−1.

Otherwise P∪Q either increases f or ties it while increasing cardinality. For a singleton T the left side is at least one, since an optimum of F hits T. In particular it is exactly one. Every optimum of F buys exactly one edge of every triangle, since buying two or more on T would give cost loss at least two. Conversely, if P is chosen minimum-cardinality among maximizers, then for every nonempty Q⊆P

    τ(F+E(Q)) − τ(F) ≥ 2|Q|+1.

In particular each separate T∈P raises the cost by exactly three on being added to F, and **every** optimum of F extended by E(T) is optimum in F+E(T).

## The boundary case forces disjoint four-cliques

Here is a separate structural observation requiring no smaller-graph bound. Suppose k≥1 and, for every maximum packing P and T∈P, the graph G−(P∖{T}) has triangle cover number at least two. Then all triangles of G are the faces of k pairwise edge-disjoint four-cliques.

First this residual has packing number one. Its triangles thus intersect pairwise in edges. A family of triangles meeting pairwise in edges and with no common edge is contained in a four-set. Indeed take abc and abd. Some further triangle avoids ab, so must be acd or bcd, and all triangles that meet the three in edges are on these four points. As this is an ordinary simple graph, the three faces imply the fourth. In particular T belongs to a unique four-clique K_T whose other three edges, the spokes from the remaining vertex to T, are outside E(P).

The cliques K_T for a given P are pairwise edge-disjoint. Suppose K_T and K_J share an edge uv, necessarily a spoke in both cliques. Switch T to a face containing uv, retaining all the other packed triangles. This is a maximum packing. Write J=uxy with v its old apex, reversing u and v if needed. The two spokes xv,yv are still unused after the switch. Indeed the two four-cliques share at most two vertices, since three shared vertices would give a common triangle of spokes, which cannot be part of a star. Thus the triangle xyv is still present in the one-member residual at J. By the hypothesis this residual must again have its triangles on a single four-set, necessarily u,x,y,v. But the required edge uv is now deleted, a contradiction.

Finally any further triangle would meet each K_T in at most one edge, since two edges put all three vertices inside that clique. Choose one face of each clique avoiding this possible single edge. The new triangle can be appended to these k mutually edge-disjoint faces, which is impossible. This also proves τ(G)=2k, since each clique costs two independently.

Consequently every strict minimum has L≥2. It has k≥2 by the argument for packing number one, and there is some maximum P and T with residual cost one. Thus f(P∖{T})=2. More generally let A⊆P consist of members whose separate one-member residuals have cost one. If no triangle of G−(P∖A) meets two members of A in edges, then the cost of this residual is |A|. The union of the individual one-edge covers suffices, while A itself is a packing. The hypothesis holds in particular for vertex-disjoint A. Hence in a strict minimum L≥1+|A| and A is always proper.

## Relation to the mixed test

Use the notation of the partition identity in ../HallCircuit/mixed.md. Choose an inclusion-maximal B among partitions maximizing 2r(B)+τ(C∖B). With D=C∖B, every nonempty X⊆D satisfies

    2(r(B∪X)−r(B)) < τ(D)−τ(D∖X) ≤ |X|.

Indeed equality in the first comparison would give a larger maximizing B. In particular every edge of D is critical and r(B) is unchanged on adding any one or two purchases from D. This is vacuous when B=C. In the opposite direction the mechanism in mechanism.md fails by the private chain construction ../MixedLower/chain.md. A fixed red-cover weighted bound cannot witness a strict mixed failure under the smaller-graph hypothesis. For every red cover A⊆C, the subgraph U∪(C∖A) has cost |C∖A| and all its triangles are mixed. If A is nonempty, the smaller-graph hypothesis gives a packing M there with 2|M|≥|C∖A|, hence 2|M|+|A∖E(M)|≥|C|. The packing may depend on A, which is exactly the gap.

No assertion above excludes a strict minimum with L≥2.
