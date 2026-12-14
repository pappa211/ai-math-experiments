# Deleting an arbitrary nonempty star leaves strict forest slack

Private ordinary argument, 14 December 2026 UTC. Use the graph-only setup in near.md. Thus G is a smallest-by-edges failure of the assertion τ≤a with equality only on triangle blocks K3,K4,K5. It consists of a single block, τ(G)=a(G), and every proper edge-subgraph obeys the assertion. The graph a counts triangles in a maximum induced forest of the triangle-sharing graph. Here "tight" means equality of τ and a only.

**Claim.** For every vertex x and every nonempty W⊆N(x), the graph R obtained by deleting xw for w∈W satisfies a(R)>τ(R).

The main device is to splice paths at the center into maximum forests in clique blocks. First we prove the path calculation in purely ordinary graph terms.

## Endpoint calculation

Let D be a graph partitioned into W and Y with Y independent. Give the vertices of Y groups so that no w∈W has two neighbors from the same group. Use v(D) for the vertex cover number and α(D) for the independence number. A path partition covers the vertices by disjoint paths, allowing singletons. Its value is its total number of edges. Call one permitted if
* a vertex of Y can occur only as an endpoint or singleton, and
* at most one path contains two vertices of Y, these in distinct groups.

There is a permitted partition of value at least v(D). Moreover if D has an edge at Y then either a permitted partition has value strictly larger than v(D), or v(D−y)<v(D) for some y∈Y.

Take a path partition of D[W] with minimum path count q. Any set of one endpoint per path is independent: an edge between endpoints in distinct paths would concatenate them. Write b=α(D)−|Y|. For any set of i of these paths, choose one endpoint per path to get an independent I. Adjoin all of Y outside its neighborhood. Hence
\[
 |N_Y(I)|\ \ge\ i-b.
\]
Matching paths to neighbors of their endpoints in Y therefore matches at least q−b paths by Hall, adding at most one Y to each. The edge count is at least |W|−q+q−b=v(D). If q≤b, no additions are required for this first claim.

Suppose now that v(D−y)=v(D) for every y in Y. Every maximum independent set then contains all of Y. Write B for the vertices of W having no neighbor in Y. Thus b=α(D[B]), and the above bound is strict if I contains a vertex outside B.

Suppose no permitted partition has value above v(D). In the chosen partition call a path closed here if both endpoints belong to B. At most b paths are closed by endpoint independence. If fewer than b are closed then every nonempty set of i paths has at least i−b+1 neighbors available at its endpoints: use the strict bound for sets including a nonclosed path and the trivial bound otherwise. Hall would give value at least v(D)+1. So exactly b paths are closed. Every nonclosed path has both endpoints outside B, since an endpoint in B could join an independent selection from the b closed paths. These deductions hold for every minimum path partition of D[W].

No closed path can contain a vertex outside B. For paths with at least three vertices, nonadjacent endpoints would allow choosing both endpoints and a B endpoint of each other closed path, contradicting α(D[B])=b. Thus one can join the endpoints to form a cycle and open the cycle at any vertex. If a vertex were outside B this gives a minimum partition with fewer closed paths. Paths of order one or two already have the assertion. When D has an edge at Y, there is consequently a nonclosed path.

For every nonempty set of i nonclosed paths, and **any** chosen endpoints one from each, there are at least i+1 distinct neighbors in Y. Apply the strict inequality together with one endpoint from each of the b closed paths. In particular both endpoints of every nonclosed path have at least two neighbors each, in distinct groups for each endpoint.

We can attach one Y to each nonclosed path and a second to one of them. If some path has a common neighbor y of its two endpoints (including a singleton with its endpoint counted at both ends), reserve y for one end. Match all nonclosed paths, using the opposite end of that path and one chosen end of each other, while forbidding y. The strict bound just proved permits this. The two attachments are in different groups since both are adjacent to the opposite endpoint. If there is no common neighbor at any such path, fix one nonclosed path and take distinct neighbors in different groups for its two ends. For any i≥1 other nonclosed paths, the union of the available neighbors at **both** ends has size at least i+2. In fact if it had size i+1, every choice of one endpoint per path would have to see this entire union. Any specified y in it can be missed by choosing a nonneighbor end on each path, impossible. Thus the remaining paths can be matched even after excluding both reserved neighbors. In each case the value reaches |W|−q+(q−b)+1, a contradiction. This proves the endpoint calculation.

## Construction from a putative tight residual

Suppose R tight, hence a union of full clique blocks of orders 3,4,5, besides unsupported edges. Enlarge W if necessary by deleting any remaining xy unsupported in R. This changes no triangle of R. Let Y=N_G(x)∖W. Every xy with y∈Y is now in a block through x. Group Y by these blocks. No w∈W is adjacent in G to two members y,z of a group. Otherwise wyz is a triangle of R sharing yz with xyz, putting w and x in one clique block of R, impossible.

Let L have vertex set W∪Y and edges uv of G with at least one endpoint in W. Its edges correspond to the triangles in G outside R by adjoining x. Each such edge is either unsupported in R or belongs to a block K not through x. A block K not through x contains at most one point of Y, since a pair of those points in K would form a triangle together with x in R. Thus for Q=V(K)∩(W∪Y) all pairs in Q lie in L.

Make a subgraph D of L on the same vertices as follows. Keep every unsupported edge. For each such block K of order 3 keep all pairs on an arbitrary subset of Q of size min(2,|Q|). For K of order 4 or 5 keep all pairs on a subset of size min(3,|Q|). These choices are independent, and any individual prescribed L edge can be retained.

**Cover.** We have
\[
 \tau(G)\le\tau(R)+v(D),\qquad
 \tau(G)\le\tau(R)+v(D-y)\quad(y\in Y).
\]
Buy the spokes at a vertex cover of the indicated graph. In the second version buy xy inside an optimum of its block, at no extra cost. The remaining unpaid endpoints form an independent set in D (excluding y in the second version). They meet each order-3 or order-4 block not through x in at most two points of Q, and each order-5 block in at most three: at most one retained vertex and all omitted ones. All edges among these points can therefore be bought inside one block optimum. Use the required edge in K3, opposite edges in K4, or the within-part pairs of a 2+3 partition in K5. All unsupported edges of L were retained in D. This covers every new triangle.

**Forest.** For every permitted path partition of D of value j,
\[
                     a(G)\ \ge\ a(R)+j .
\]
Use the j triangles obtained by adjoining x to its edges. Their induced intersection graph is a union of paths. In any old block not through x at most two indicated edges occur, and if two then they are incident in a retained three-set. In K3 at most one occurs. Choose a maximum forest of the block meeting all these demands in at most one incidence in total. This uses the zero-and-one exposure for K4 and K5 from near.md. Thus each such block merely attaches once, if at all, to the new paths.

In each block through x choose a maximum forest with every edge through x used at most once. For K3 this is immediate. For K4 choose the common edge of two faces away from x. For K5 take the four faces 345,145,125,123 with x=3. Each new path makes at most one contact with this block, since its only possible contact is via a Y endpoint from the group. Only one path can contact two old blocks through x, and then these blocks are distinct. This gives a forest, since after contracting the new paths and old trees a cycle would need at least two paths each having two old contacts through x. All old pieces are independent in pair support, so the claimed size is attained.

As τ(G)=a(G) and R is tight, the endpoint calculation now excludes every Y edge of D. Each choice of D gave this conclusion. Thus L has no Y edge at all. Any old block through x would stay separate from all the new triangles, impossible in our connected G with new triangles. Hence Y is empty. This proves the reduction to deletion of the whole star at x.

## Completing the case Y empty

In each D the maximum number of edges of a path partition must equal v(D). Consequently D is a disjoint union of cliques. For a proof, a minimum path partition has α(D) paths, and endpoints from different paths cannot be adjacent. If two endpoints in one path are nonadjacent, using both with one endpoint per other path gives a larger independent set. Therefore each path on three or more vertices closes to a cycle, and all vertices can appear as endpoints by opening the cycle elsewhere. This is automatic for shorter paths. No two different paths have any cross-edge. A nonadjacent pair within a path would now contradict the independence number too.

Consider two incident edges of L. Unless they are from the same old block, we can retain both in D. The triangle then required in D would be a triangle of R putting both edges in a single old block after all. Hence each nontrivial component of L is a single bare edge or the full neighbor clique supplied by one block not through x. The old blocks together with their new triangles are separate from each other and from single bare-edge triangles. Every old block must support some new triangle by connectedness, unless R has no triangles. There is consequently only one bare-edge triangle, in which case G is K3, or one old clique K of order r with x joined to k of its vertices, 2≤k≤r. Unsupported extra edges are absent by the hypotheses on G.

If k<r, one can buy all pairs among min(k,ceil(r/2)) of the k neighbors inside an optimum K cover, and pay the other max(0,k−ceil(r/2)) spokes. This costs strictly less than the forest gain min(2,k)−1 for r=3 and min(3,k)−1 for r=4 or 5, a contradiction. If k=r then G is one of K4,K5,K6. Only the last could fail the proposed equality description. But K6 has a six-edge cover given by a 3+3 partition, and seven triangles inducing a tree, for example
\[
       012,\ 013,\ 024,\ 035,\ 125,\ 145,\ 234 .
\]
This finishes the proof.

The conclusion concerns the proposed forest induction, not all graph minima for Tuza. It offers a possible route by extending the splice from tight residuals to the old components with positive slack. The existence of any tight nonempty star deletion is **not** proved.
