# Partial fans, boundary expansion, and multiple apexes

Ordinary proofs, 14 December 2026. No general resolution is claimed.

Let G be a finite simple graph. Its triangle-cover cost τ(G) counts the minimum number of edges meeting all triangles. Its packing number ν(G) counts the maximum number of edge-disjoint triangles. For a vertex v use the link J on those neighbors of v lying with v in some triangle. Two vertices are adjacent in J exactly when they are adjacent in G. A fan is a nonempty matching M in J with v appended to each matched pair. Write S for the union of the edges of its triangles, including the matching itself. A fan passes if

    τ(G) ≤ 2|M| + τ(G−S).

If every graph having a triangle has a passing fan, induction on the number of edges proves Tuza. Indeed ν(G) ≥ |M| + ν(G−S) by taking the union, and the triangle-free case is immediate. Passing for some pivot in one graph does not imply the same property throughout its subgraphs.

## Deleting chosen spokes

For any U ⊆ V(J) let G_U be the result of deleting the spokes vu for u ∈ U. If J[U] has a nonempty matching M and

    τ(G) − τ(G_U) ≤ |M|,

that fan passes. To see this, start with a cover of G−S, delete any purchases of now absent spokes, and add M. This covers G_U, since all spokes of S were deleted.

A useful way to bound the left side is to take a minimum cover C of G_U. In J[U] the unbought edges form a triangle-free graph. This uses graph closure, since the triangles wholly inside J[U] are still present in G_U. One may always buy spokes to a vertex cover of this graph. For edges from U to the rest of J one must still check that every page is paid.

## A necessary strict boundary inequality

Use the following property of an odd connected graph B.

* For each x in B there is a perfect matching L of B−x such that every triangle-free subgraph of B−L has vertex-cover number at most (|B|−1)/2.

Here B−L removes the matched edges but retains all vertices. Singletons satisfy the property. So does any factor-critical graph having no odd cycle of length at least five. In fact every triangle-free subgraph is then bipartite and the smaller color class is a cover. A factor-critical graph is one allowing a perfect matching after deletion of any one vertex.

**Claim.** If no partial fan passes at v, then for every T ⊆ V(J) the number of components of J−T with this property is strictly below |T| whenever at least one such component exists.

Suppose otherwise. Choose a nonempty inclusion-minimal subcollection of the indicated components whose outside neighborhood W has size at most the number of chosen components. Such a collection exists since all outside neighbors lie in T. If a single chosen component B has no outside neighbors, it has order at least three since J has no isolated vertex. Take its near-perfect matching L at any x as the fan. Start with a minimum cover of G−S and buy L. The unbought edges of B−L form a triangle-free graph, since all triangles there survived. Its vertex cover supplies the remaining spokes at cost at most |L|. This passes.

In every other case the number of chosen components equals |W|. For more than one component this follows by omitting one of them and using minimality. The one-component case follows from nonemptiness of W. By Hall's theorem we can match W to the chosen components, since every proper nonempty subcollection has strictly more neighbors than its size. For each matched component B use an actual edge wx from its matched w into B and the indicated internal matching L exposing x. The union M of all these edges is a matching. Starting with a minimum cover of G−S, buy M. All triangles avoiding v are now paid, and the unbought edges left in each B−L are triangle-free. Buy the spokes to W and to a vertex cover of each such graph. All pages on changed spokes are covered since no edge from a chosen component leaves it except to W. Extra cost beyond M is at most |W| + Σ |L| = |M|. This proves the claim.

The same strict inequality holds when one counts **all odd components with no odd cycle of length at least five**, without demanding factor-criticality. For each such component B failing factor-criticality choose x with B−x having no perfect matching. By Tutte's theorem there is D ⊆ V(B)∖{x} such that B−x−D has at least |D|+2 odd components, using parity. Enlarge T by D∪{x}. This replaces B by at least |D|+2 eligible odd components, while |T| increases by only |D|+1. Iterate until all counted components are factor-critical. Any initial violation thus gives one of the type already excluded.

In particular an independent set I ≠ ∅ must have |N(I)| > |I|, by choosing T=N(I). Also a link component containing no odd cycle of length at least five admits a passing fan. For even order, a perfect matching in that component suffices by the chosen-spoke bound and bipartiteness of the unbought edges. In the absence of a perfect matching use Tutte's theorem to obtain a violating T. Odd order was treated above.

## A class admitting a fan even with arbitrarily many apexes

Let F be a graph whose edges are partitioned into cliques of size at least two, with every triangle of F inside one of them. This includes the bases of the four-clique constructions. Form G by adjoining t ≥ 0 independent vertices each joined to every vertex of F. Call these the apexes.

**Claim.** Every vertex u of F that lies in a triangle of G admits a passing fan in G.

For all cliques through u write B_i for the other vertices of that clique, m_i = |B_i|, d = Σ m_i, and r for the number of odd m_i. These sets are disjoint and there are no edges between them since every triangle through u in F is in its clique. An edge of B_i occurs in no base triangle outside B_i∪{u}. If t=0 one may ignore singleton B_i in the link, though the counts d,r can still include them.

First consider the graph after deleting all u-to-apex edges and all edges from u to some collection of whole B_i. Its apexes have identical neighborhoods and are independent. In an optimum cover, one can assume that all apexes have the same unpaid neighbors W. Indeed fix the base purchases, choose the apex having fewest purchased spokes, and copy that purchase pattern to every other apex. If t=0 put W=∅.

For each selected B_i we can rearrange its purchases independently to make its unbought edges a complete bipartite graph, with W∩B_i contained in one side, maximizing the product of the side sizes under this constraint. This is optimal. In a triangle-free graph on m points having a prescribed independent set of size k, the maximum number of edges equals

    q(m,k) = floor(m²/4)                  if k ≤ ceil(m/2),
             k(m−k)                      otherwise.

Indeed for maximum degree Δ the neighbors are independent, and summing the degrees outside that neighborhood gives at most Δ(m−Δ) and counts every edge. This proves the first upper bound. When k > ceil(m/2), take any maximum independent set of size a ≥ k. Every degree is at most a, so summing degrees in its complement gives at most a(m−a) ≤ k(m−k). The stated complete bipartite graphs attain both bounds. Finally there are no other restrictions on B_i because its u-spokes have been deleted, and any excluded apex demand is already paid by an apex spoke.

If t=0, deleting all u-spokes and then restoring them costs at most Σ floor(m_i/2), by buying u-spokes to the smaller side in each B_i. The cliques contain a matching of exactly that size, positive since u lies in a triangle. This proves the claim in this case.

If 0<t≤r, select t odd sets B_i. Delete the spokes from u to the apexes and these sets only. Restore all t apex spokes by purchase and use the smaller side in each selected B_i as before. This costs at most t + Σ_selected (m_i−1)/2. A matching of that size exists on the selected sets and apexes by matching one vertex in each set to a different apex and pairing up the remainder. The chosen-spoke bound proves the result here. No unselected base spoke was deleted in this argument.

If t≥d, buy all d base spokes at u. This covers every page at u since the apexes are independent. The link has a matching of size d between the base neighbors and distinct apexes, so the bound applies.

It remains to treat r<t<d. The link admits a matching of size floor((d+t)/2). First match r apexes to one vertex in each odd set. The remaining vertices in each set pair up. For each two remaining apexes break one such pair and match its endpoints to those apexes. There is enough room since t<d.

Delete all u-spokes and fix the common unpaid set W as above. Compare two ways to restore u. Either buy every edge from u to the apexes, or buy none of them. For B_i write m=m_i and k=|W∩B_i|. In the first restoration one can use a complete bipartite graph of unbought edges with those k points on one side. In the second restoration u must join those k points on the same side. Thus the respective extra costs inside B_i∪{u}, after rearranging all internal purchases, are

    m + q(m,k) − q(m+1,k),
    m + q(m,k) − q(m+1,k+1).

Their sum is at most m. To verify this, if m=2h and k≤h the two costs are both h. If m=2h+1 and k≤h they are again both h. In all other cases they are m−k and k. Adding the t apex purchases in the first restoration, the two total costs sum to at most d+t. The cheaper one therefore costs at most floor((d+t)/2), finishing the proof.

The proof also works locally when the stated structure is required only around u. One needs disjoint clique sets B_i and an independent set of apexes forming the indicated link, identical global neighborhoods for those apexes, and every triangle on an edge internal to B_i having its tip in B_i∪{u} or among the apexes. The rest of the graph may be arbitrary.

These are one-step results. In particular deleting the edges of such a fan need not preserve the hypotheses of the last claim.

## Counting even components as well

For an even connected graph B with a perfect matching L define

    w(B,L) = |L| − max_H vc(H),

where H ranges over triangle-free subgraphs of B−L and vc counts the minimum ordinary vertex cover. Write w(B) for the maximum of this expression over perfect matchings, or zero if none exist or the maximum is negative. Thus w(K₂)=1.

**Strengthening.** Under failure of every fan at v, in J−T count each eligible odd component of the boundary inequality once, and each even component with weight w(B). The total is strictly below |T| if positive.

Indeed if the odd components alone violate the inequality we are done. Otherwise their neighborhoods satisfy Hall, since any deficient subcollection would already be excluded by the proof of the boundary inequality. Match one vertex of each of these components to a distinct vertex in T and take the prescribed internal matching. Add a witnessing perfect matching in every even component with positive weight. Buy all matched edges as bases. The unbought internal edges of each component are triangle-free. Buy spokes to all of T and to an internal vertex cover in each chosen component as before. Each even component with positive weight saves at least its weight against its own matching size. Each odd component supplies one additional unit from its external matching edge. This exactly pays for the |T| boundary spokes in case of a violation, or better. A positive total ensures that the fan is nonempty. The Tutte subdivision argument extends this to include all odd components without long odd cycles, since the positive even components being used are undisturbed by subdividing other components.

In particular **all components of order at most three** count at least one. Thus if all fans fail, either J−T is empty or, when all its components have order at most three, their number is strictly less than |T|.

## A hereditary consequence allowing different apex neighborhoods

Let G have an independent set A such that every vertex outside A has at most two neighbors in A. Suppose in the base F=G−A that each connected component of each graph F[N_F(u)] has order at most three. Then G satisfies Tuza, by partial fans.

Both assumptions are preserved on deleting any edges. It suffices to find a passing fan in every such graph having a triangle. We can drop edges not belonging to a triangle, since they affect neither parameter nor any residual triangle set after further edge deletions. Continue to use G and F for these reduced graphs.

Assume all fans fail. For a base vertex u lying in a triangle, take T=A∩N_G(u). The link J at u satisfies J−T=F[N_F(u)]. This graph is nonempty as no triangle contains two vertices of A. By the strengthened bound, it has fewer than |T|≤2 components. Thus each nonisolated base vertex has degree at most three in F, with a connected neighborhood in F.

Each nontrivial connected component of F has order at most four. If it contains no triangle, each degree is at most one by neighborhood connectivity. Otherwise start with a triangle. Any fourth vertex joined to one of its vertices must be joined to at least two, again by neighborhood connectivity. Those two original vertices now have degree three. Neither of the remaining two vertices can have an outside neighbor, since such a neighbor must be adjacent to one of its two already saturated neighbors, or the fourth-vertex graph is already complete.

If A contains an active apex, its link is an induced subgraph of F after omitting isolates. Every component therefore has order at most four. Such a link has a passing fan by the no-long-odd-cycle argument, a contradiction. If no apex is active, the nonempty J−T above would have |T|=0, also impossible. This establishes the hereditary claim.

This proof applies in particular when F is formed from four-cliques meeting pairwise in at most one vertex and having no triangles spanning multiple cliques. Local links in a subgraph of such a base are unions of graphs on at most three vertices. Unlike the identical-apex claim, this hereditary result allows different apex neighborhoods and proves the numerical inequality within its hypotheses.
