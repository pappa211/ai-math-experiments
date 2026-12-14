# A counterexample to the ordered triangle bound

Let θ be the maximum number of triangle choices over vertex orders. Each triangle has its last vertex as center and the opposite edge as rim. At one center the rims must form a matching, and each edge is a rim at most once. Write ν for edge-disjoint triangle packing and τ for minimum edge cover of triangles.

## What the bound would imply

Every edge can serve at most once as a spoke (its later endpoint would have to be the center), and once as a rim. Direct any adjacency of chosen triangles sharing an edge from its user as rim to its user as spoke. Each chosen triangle has outdegree at most one, and center rank strictly decreases along each arrow. An undirected cycle would have a highest-ranked center with two outgoing arrows. Hence the triangle adjacency graph on the selection is a forest. Its larger bipartition class gives ν ≥ ⌈θ/2⌉. In particular θ ≥ τ would imply Tuza's bound.

## Wheel calculation

Let W consist of a rim cycle of length five and a hub h adjacent to all five cycle vertices. Its triangles are the five sectors. Each edge hits at most two sectors and three hub edges suffice, so τ(W)=3. For an order σ let f(σ) be the maximum legal selection on W.

Two sectors meeting in a hub edge hv conflict exactly when both of the other cycle neighbors of v lie above max(h,v) or both lie below it in the order. In the first case they both use hv as a rim. In the second case they both use hv as a spoke. These are all conflicts. Thus the conflict graph on sectors is a subgraph of a five-cycle, with edges indexed by the conflicting vertices v of the rim cycle. Its independence number is f(σ).

Call cycle vertices lower than h low. Here are the numbers of orders by the number of low vertices.

| low vertices | f=2 | f=3 | f=4 |
| ---: | ---: | ---: | ---: |
| 0 | 0 | 110 | 10 |
| 1 | 0 | 110 | 10 |
| 2 | 0 | 80 | 40 |
| 3 | 0 | 120 | 0 |
| 4 | 0 | 120 | 0 |
| 5 | 120 | 0 | 0 |

For a direct check, when all vertices are low every vertex conflicts. Otherwise at least one vertex conflicts, namely the highest vertex. At least one vertex is free of conflict. Indeed a run of two or more low vertices has such endpoints. If there is no such run, orient each cycle edge towards its higher endpoint. Conflict is equivalent to even outdegree, so five edges preclude conflict at every vertex. This leaves f=3 except when all conflict indices lie in one adjacent pair, which gives f=4.

With 0 or 1 low vertex the conflicts are precisely the local minima and maxima on the cycle. For f=4 there must be just one minimum and maximum and they must be adjacent. There are ten oriented choices, each forcing the remaining path monotone. With 2 nonadjacent low vertices both are conflicting and f=3. For two adjacent low vertices, their two indices are free of conflict. On the three consecutive high vertices, exactly four of their six orders allow f=4. These are the two monotone orders and the two with a middle maximum. This gives 5·2·4=40 orders. With two nonadjacent high vertices both conflict. With one high or two adjacent high vertices, the highest vertex and a nonadjacent interior low vertex conflict. This proves the table, hence

    E f = (2·120 + 3·540 + 4·60)/720 = 35/12 < 3.

## Amplification

Take m=⌈n^(5/4)⌉ independent uniform injections of W into an n-element vertex set. For a fixed order of the full set the induced orders on these labeled copies are independent and uniform. Since 2 ≤ f ≤ 4, Hoeffding's inequality gives

    Pr[Σ f ≥ (3−1/24)m] ≤ exp(−m/1152).

Even after multiplying by n! this tends to zero. The expected number of pairs of copies intersecting in at least two vertices is O(m²/n²). The expected number of triples of distinct copies with three distinct vertices witnessing their three pairwise intersections is O(m³/n³). For the second estimate one may fix the three copies and three distinct witnesses, then require two prescribed vertices in each of three independent six-sets, with probability (30/(n(n−1)))³. Both expectations are o(m). By Markov's inequality there is a realization satisfying the simultaneous order bound with o(m) bad pairs and triples.

Delete one copy for each bad pair or triple. No new violations can arise. On the remaining r=m−o(m) copies all edge sets are disjoint and every triangle lies within a single copy. Indeed two edges from one copy would force the third edge's copy to overlap it in two vertices, while edges from three copies would give a bad triple. In the graph G formed by these copies we obtain

    θ(G) ≤ (3−1/24)m < 3r = τ(G)

for all sufficiently large n. The order restriction upper bound simply sums local optima. This construction only refutes the proposed strengthening. Each wheel has ν=2.

## Connected versions and the equality conjecture

Both θ and τ add on vertex-disjoint components. Since the deficit τ−θ is Ω(m) and m/n tends to infinity, one nontrivial connected component C has deficit larger than its number of vertices. Add one universal vertex adjacent to C. At most |V(C)| new triangles can be chosen, since each uses two new edges and each such edge has capacity two. The triangle cover number cannot drop. The resulting graph still has θ<τ and every edge lies in one triangle component. Indeed the triangles through the new vertex correspond to edges of a connected graph, and all old triangles share edges with them.

Starting at any edge x₀x₁ of this last graph, successively add a fresh vertex x_{i+1} adjacent just to x_{i−1},x_i for i=1,2,… . Each step creates one triangle, so θ can increase by at most one per step and τ is nondecreasing. After k steps the increase in τ is at most ⌈k/2⌉ by covering consecutive pairs of new triangles at their common edge. The increase in θ is at least k−1 by appending the new vertices in order and choosing every new triangle except the first. All those rims are distinct new edges. Consequently θ−τ eventually becomes positive and passes through zero at a noncomplete graph with a single triangle component.

## A relaxation

Let each triangle choose its rim freely subject to capacity one as rim and one as spoke for each graph edge. Require some total order of graph edges in which each chosen rim precedes both its spokes. This gives exactly the maximum size of an induced forest of the triangle adjacency graph. Indeed the same outdegree argument works since rim rank strictly decreases along arrows. Conversely, root every nontrivial tree at a leaf, let its root choose an unshared edge as rim, and let each other triangle use the common edge with its parent as rim. For singleton trees choose any rim. No graph edge lies in three selected triangles, so capacities hold. List each root rim, then its spokes, then the as-yet unlisted spokes of the other triangles in parent-first order. Appending unused edges produces the required total edge order.

Separate orders of incident edges at the graph vertices give no such implication without cycle control. On K5, with indices modulo five, select the five triangles {i,i+1,i+2} with rim {i,i+1}. At each v order its incident neighbors v−1, v+1, v+2, v−2 in that sequence. Each chosen rim precedes the spoke at either endpoint. All capacities hold but the selected triangles induce a five-cycle. Moreover ν(K5)=2. Three edge-disjoint triangles would leave just one edge, impossible because every vertex has even degree before and after triangle deletions.
