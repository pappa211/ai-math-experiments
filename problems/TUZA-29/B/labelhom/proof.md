# Short homology for every minimum cover

Private ordinary argument, 14 December 2026 UTC, for [the stated claim](claim.md). This uses the auxiliary relation of [facet.md](../colorcomplex/facet.md) and changes the graph. The new step is to create a homology cycle with a facet as one of its terms. A short facet by itself need not do this.

## Small independent neighborhoods

Take a triangle-free graph D with n vertices and a relation J between them and r indices, such that

1. the neighbors of every index are independent in D,
2. every nonempty independent set S of D has strictly more than |S| neighbors in J.

We may make r/n as small as desired. Here is the existence argument from facet.md. Start with N large, R=ceil(δN) for a fixed small δ>0. Each vertex chooses four indices independently uniformly with replacement. For any s the probability of some set of s vertices having at most s neighbors, for s≤R, is at most

    binom(N,s) binom(R,s) (s/R)^(4s) ≤ [e² N s² / R³]^s.

For a sufficiently small constant γ>0 this sums to o(1) for 1≤s≤γN by splitting at √N. Independently form a random graph with edge probability N^(−3/4). With probability tending to one every ceil(γN)-set spans more than N edges, by the exponential moment bound exp(N−(1−1/e) binom(ceil(γN),2) N^(−3/4)) for any one set. Expected counts of triangles and of edges whose ends share an index in J are respectively O(N^(3/4)) and O(N^(1/4)), using the probability bound 16/R for a common index. With positive probability removing one edge per triangle and all edges whose ends share an index removes fewer than N edges. No independent set then has size greater than γN and both conditions hold.

Also arrange that the two copies of each index can be assigned **distinct** neighboring vertices simultaneously. While some set of indices has fewer than twice as many neighboring vertices as indices, discard those indices and all of their neighbors. This preserves both conditions, since no remaining vertex lost a neighbor. At each step r/n decreases and n−2r stays positive. Thus at the end n>0, whence r>0 by condition 2. Hall's marriage theorem on the doubled index set gives the assignment. Use n,r for the final sizes.

## A graph with one central vertex

Around a common point a, take one triangle ab_i c_i for each of n regular positions (vertices i of D) and one for each of 2r terminal positions (the two copies of each index). All the b and c vertices are distinct. Call the sides

    X_i=a b_i,      P_i=a c_i,      Q_i=b_i c_i.

Refer to these triangles as red. Add the following edges between outer vertices, giving respectively triangles using the indicated spokes at a.

* For ij in D join b_i to b_j, pairing regular X_i,X_j.
* For a regular i related to an index and for either terminal t at that index, join b_i to c_t, pairing X_i,P_t.
* For terminals t,t' of the same index join b_t to b_t', pairing X_t,X_t'.

Finally, on **each** regular side P_i and Q_i put two further triangles, each with a fresh tip of degree two. These will be called leaf triangles.

The outer graph on the b and c vertices is triangle-free. A regular c has only its own b. A terminal b has its paired b and its own c as nonadjacent neighbors. A terminal c has its own b and an independent set of regular b vertices as neighbors, and the remaining graph on regular b vertices is D. Thus all triangles are exactly the red triangles, spoke pairings and leaf triangles. The graph is four-clique-free.

## Minimum covers before and after expansion

Every optimum buys each regular P_i and Q_i, since leaving one out requires two individual purchases on leaf triangles. Other purchases on leaf triangles are then redundant. Edges added between outer vertices for the spoke pairings can always be replaced by one of the two paired spokes. With only red purchases, suppose a set S of regular X spokes is unpaid. It is independent in D. Each terminal block needs at least one purchase. At every index neighboring S, both terminal P spokes have to be bought, and at least one of the two paired X spokes as well. Thus the total cost is at least

    3n+2r−|S|+|N_J(S)|.

Buying every regular side and each terminal X suffices, so the cost is 3n+2r and S must be empty. Every optimum, even allowing arbitrary edges, buys every regular X. Indeed, if a particular one were unpaid, the above replacements could avoid that spoke. In every optimum there is then exactly one purchase on each terminal red triangle and no others.

Replace each vertex by d independent copies and each original edge by the complete bipartite graph on the corresponding classes. Every edge has at least d triangle tips and no four-clique is created. Selecting one copy of each vertex independently uniformly restricts any cover to a cover of the old graph with expected size equal to its size divided by d². The matching upper bound is given by entire fibers of bought edges. Thus the new cost is (3n+2r)d², and every restriction of every optimum is optimal. Fix any optimum C in the expanded graph. It contains all regular red edges, exactly one edge per individual terminal red triangle, and no other purchases.

Index copies by residues modulo d. In each position i the d² triangles

    a_s b_(i,j) c_(i,s+j),       s,j mod d,

partition the three red edge fibers there. They will be called cells, with the three sides denoted X,P,Q as in the original position. In a terminal position each cell has a unique label T∈C, and these d² labels are exactly the purchases there.

## A maximal face

Let A consist of the X label of every regular cell and the T label of every terminal cell. These labels can be realized by the cells. Its size is p=(n+2r)d². In any realization all regular X edges must be occupied, so a terminal P label can use only a terminal red triangle. The same is true of a terminal Q label. In a terminal position with h bought X edges, its d²−h labels of type P or Q must therefore use d²−h distinct X edges. These avoid the h bought X edges because those labels must still be represented. Thus **every** unpaid terminal X edge is exhausted by these P or Q labels. A purchased X label cannot use a pairing with its mate's X, since the other X edge is either an exhausted unpaid edge or has a label demand of its own. All terminal labels must use red triangles. These occupy all their positions' red edges.

The regular X labels cannot be realized using pairings with other regular X or terminal P. They must all use regular red triangles, exhausting their positions' red edges too. Every triangle contains a red edge, so no larger face can contain A.

## A cycle with that face

Assign each terminal position t its own regular neighbor i by the doubled Hall assignment. Couple the terminal cell indexed by (s,j) with the regular cell indexed by (s,j) in this position i. Use the following disjoint lists of labels.

* For an unpaired regular cell take the two labels X,P. Either singleton can be realized by its red cell.
* For a coupled pair of cells take the three labels X,P of the regular cell and T of the terminal cell. Every two are realizable. For X,T or P,T use the two red cells. For X,P use the pairing on the regular X and terminal P together with a leaf triangle on the regular P. The pairing is a_s b_(i,j) c_(t,s+j). For the leaf on a_s c_(i,s+j) choose the copy indexed by j of the first of its two original fresh tips.

These choices work in all combinations. The pairings for distinct cells never reuse the edge between outer vertices, since j and s+j recover the cell. The leaf edges likewise do not collide, since s,j or s+j,j recover the cell. The remaining red edges used belong only to the specified cells. Thus K(C) contains the join of the boundaries of these simplices. This join is a sphere of dimension p−1, or equivalently one can take the join of the oriented boundary chains over any field. Its top cycle has coefficient ±1 on A. Since A is a facet of K(C), no p-dimensional simplicial boundary of K(C) can have nonzero coefficient there. This proves the claimed nonvanishing.

The ratio τ/p is (3n+2r)/(n+2r), arbitrarily close to three. Yet A and C minus A are both faces. For the latter set realize all regular P and Q by leaf triangles, using a separate original tip for each side and the cyclic indexing so that the d² copies of each side get disjoint legs. This proves the two-coloring assertion. ∎
