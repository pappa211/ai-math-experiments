# A rank bound for simultaneous hub matchings fails

TUZA-29, 14 December 2026. Ordinary proof pending independent review.

Suppose X is independent and the outside graph Y is triangle-free, so every triangle consists of one hub $h\in X$ and a rim $e$ of Y. Write $L_h=Y[N(h)]$. A packing is a matching in each $L_h$ with no rim used at two hubs. Write $\mu$ for ordinary graph matching number. A sufficient estimate for this restricted case would be
\[
  \min_{A\subseteq E(Y)} |A|+2\sum_h \mu(L_h-A)\le 2\nu(G).
\]
Indeed one can pay all A and the spokes at both endpoints of residual maximum matchings in each hub. The use here was to attempt a reduction of simultaneous hub payments to a sum of single-hub matching estimates. This numerical estimate is false even for two hubs and a bipartite Y. Unrestricted purchases easily satisfy Tuza in this example. The obstruction concerns only this strong rank estimate.

## Two networks

Fix $n\ge 4$. On a square array of cells $(i,j)$ put one edge $u_{ij}v_{ij}$ per cell, all endpoints distinct. Put every u on the right of a bipartition and every v on the left. The first network uses the n rows as branches. The second uses the n columns. All vertices beyond the cell endpoints are private to one network.

For each network add $n-1$ start vertices on the left and $n-1$ end vertices on the right. Within each branch list its n cells in order. Add $n+1$ disjoint connectors as follows. A connector consists of a private $K_{n,n}$, with all vertices in a designated external left set adjacent to every private right vertex and all vertices in a designated external right set adjacent to every private left vertex. There are no other incident edges at the private vertices.

* The first connector has all start vertices and the first u as its external sets.
* Each intermediate connector has the preceding v and the following u.
* The last connector has the last v and all end vertices.

The outside Y is the union of these two networks. Add two nonadjacent hubs, each joined to all the vertices of its own network and no others. Thus the link of each hub is exactly the corresponding network. Indeed, all non-cell edges in a network have at least one private endpoint. Y is bipartite, hence the description of the triangles above is exact.

## Matchings

In a perfect matching of one network, each connector consumes either one external vertex on each side or none at all, by balance and the singleton on at least one side. In a branch, at every cell the consecutive connectors must agree on whether they consume external vertices. If neither does, the cell edge is selected. If both do, neither endpoint of the cell edge is available. The starts therefore force exactly $n-1$ branches to consume external vertices throughout. The remaining branch contributes its full line of cell edges. Conversely any one line can be chosen in this way, assigning the starts and ends bijectively to the other branches and matching each connector internally after its external assignments.

Write $m=\sum_h\mu(L_h)$, the sum of the two perfect matching sizes. The two perfect matchings would use both a full row and a full column, intersecting in a cell edge. Deleting one occurrence of this edge suffices for disjointness. Thus $\nu(G)=m-1$.

## Price of deleting rims

In each network choose a perfect matching by choosing the selected line uniformly, then making the assignments of starts and ends uniformly, and matching inside each connector uniformly among the possibilities. A cell edge is used with probability $1/n$ in each network. Every other edge is used with probability at most $1/n$ in its own network. For an external edge this follows from symmetry of the opposite private class. For an internal edge, given whether the connector consumes external vertices, all $n^2$ internal edges are symmetric, of which at most n are selected. Thus deleting A loses in expectation at most $2|A|/n$ edges summed over both matchings. It follows that
\[
 |A|+2\sum_h\mu(L_h-A)\ \ge\ 2m+(1-4/n)|A|\ \ge\ 2m.
\]
Equality holds for empty A. The displayed sufficient estimate therefore fails by precisely two. Disjoint copies have unbounded additive failure. On the other hand the spokes from each hub to one side of its bipartition give $\tau(G)\le m$. Using actual vertex covers in the local estimates is essential here.

## Scope

This uses lists induced by genuine physical neighborhoods, even with only two hubs. The known TUZA-28 strict inequality for two independent hubs when every triangle meets them still holds. The example also has a simple perfect matching and deletion estimate without any unproved optimization assumption. It does not obstruct a bound charging each hub by its actual vertex cover number, or a joint choice using an edge cover of mixed obligations.
