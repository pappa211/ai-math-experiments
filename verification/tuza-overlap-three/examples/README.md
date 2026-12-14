# Examples and limits of two reductions

[Paper](../../../papers/tuza-overlap-three/main.md) · [Code](check.py) · [Witnesses](witnesses.json) · [Guide](../README.md)

Run `python3 -B check.py` here. This standard-library program recomputes every record, verifies the displayed witnesses and compares with the saved JSON. Integers label vertices starting at zero. A triple denotes the three sides of the clique on those vertices. Edge linkage always means connectivity of the graph on triangles joined when they share an edge. Isolated edges of the original graph do not enter that graph.

These are finite calculations, separate from the general Lean proofs. The comparisons concern the stated hypotheses and the value of a particular upper bound. A poor numerical estimate does not exclude a sharper use of the same source.

## Paying for a transversal of four-cliques

Assume the [bound stated by Zhou](https://github.com/denudatamour/tuza-book-three/blob/628ca7ac6e784e7208df7ef4f79888443fe62f18/paper/main.tex#L42-L49). In a graph of book size at most three, let $S$ consist of $t$ edges meeting every four-clique. Write $k=\nu(G)$ and $r=\nu(G-S)$. The residual is four-clique-free and inherits the cap. Adjoining $S$ to a residual cover and using integrality gives

$$
\tau(G)\le t+\lfloor353r/177\rfloor=t+2r-\lceil r/177\rceil.
$$

It suffices that $t\le 2(k-r)+\lceil r/177\rceil$. For $t=1$ this holds if $r>0$ or $k>0$. If $k=0$ the empty cover works directly. For $t=0$ the residual is the original graph. No theorem in the formal project takes Zhou's bound as an input.

## Two cliques and a wheel construction

For each small graph `small` lists all independent subsets of its triangle conflict graph incrementally. Each old subset is retained, and its extension by the next triangle is included exactly when disjoint in edges. This proves exhaustiveness by induction. For the cover, states are sets of triangles already hit. From any state add the triangles containing any one edge. Equal incidence columns may be identified. Breadth-first search reaches the full state at distance $\tau$, since any cover yields a path of at most its size and any path yields a cover. The file records one packing and one cover, the number of feasible packings, and the numbers of new states at each distance strictly below the optimum. The tests cover the original graphs and every residual described below.

* **Two cliques.** Take the cliques on $0123$ and $0456$. Join $0$ to $10$. For $1\le i\le3$ join $6+i$ to $0,i,i+3,10$. These are the only edges. The only four-cliques are the two specified, with disjoint edge sets. Every minimum transversal therefore chooses one of six edges from each. The graph has 25 edges, 17 triangles and $(\nu,\tau)=(5,7)$. All 36 residuals are four-clique-free and edge-linked with $(5,5)$. The displayed estimate gives $2+\lfloor353\cdot5/177\rfloor=11>10$. The actual residual cover plus the two edges costs seven.
* **Wheel attachment.** Start with the clique on $0123$. For $(p,u)=(1,4),(2,10)$ use the five-cycle on $u,\ldots,u+4$ in that order with hub $u+5$, and add $0u$, $0(u+1)$ and $pu$ (juxtaposition denotes a pair). The graph has 32 edges, 18 triangles and one four-clique. Deleting all six edges of this clique changes $(7,9)$ to $(6,6)$. The increase on adjoining them back is three in cover size and one in packing size. Thus the proposed inequality $\Delta\tau\le2\Delta\nu$ fails for this operation. Both original graphs satisfy Theorem A.

## A common modular construction

Use $A_i=i$, $B_i=17+i$, $C_i=34+i$ for $i$ modulo 17. Join two vertices in different parts when their subscript difference is a nonzero square modulo 17, in $S=\{1,2,4,8,9,13,15,16\}$. The 408 edges partition into

$$
T(i,d)=(A_i,B_{i+d},C_{i+2d}),\qquad d\in S.
$$

Indeed the three cross-pair differences are $d,2d,d$, and doubling permutes $S$. There are 136 triples and each pair occurs once. The code constructs the edges by differences and separately checks this partition. It enumerates all vertex triples and quadruples in each modified graph. For the following three graphs every edge lies in a triangle and the triangles are edge-linked. In each case the first 51 vertices have minimum degree at least five among internal edges of original multiplicity at least three. They therefore lie in the initial 4-core of that edge subgraph. The internal edge counts below give lower bounds for the maximum average degree of the graph induced by that core, all strictly above $25/2+2/56775$.

### Two four-cliques, 51 vertices

Remove the following pairs and their translates by one within each part.

$$
(18,50),(21,36),(0,19),(0,21),(3,35),(0,38),(0,50),(33,49).
$$

Add $(0,3),(1,4)$. There are 394 edges and 372 triangles. The two four-cliques are $(0,3,18,36)$ and $(1,4,19,37)$. The numbers of edges of multiplicities one, two and three are $6,54,334$, respectively. Every edge of either four-clique has multiplicity three.

As a further check, $\nu=126$. The JSON gives a packing. Here is the exhaustive upper test in `large_packing`. For each added same-part edge try every possible packed triangle through it, or none. No triangle uses both. Discard intersecting choices and all triangles conflicting with the chosen ones. The rest are tripartite. For a remaining target $k$, compute at each vertex the largest compatible subfamily among incident available triangles and the intersection of all such largest subfamilies. In `link` a first triangle is either excluded or included with its conflicts removed. Take the larger cardinality, intersecting the two compulsory sets on ties. For any one part the sum of the local maxima bounds the remaining packing since each triangle visits that part exactly once. If the sum equals $k$, all local optima in this part must be attained, so all their compulsory triangles must be taken. Conflicting compulsory triangles exclude the branch. When nothing is forced, branch on one remaining edge, trying each triangle on it and the option of leaving it unused. The available family strictly decreases. Failure at 127 excludes every larger packing by taking subsets.

### Three heavy edges, 64 vertices

For each $i=0,1,2$ delete the four edges $A_i B_{i+d}$ for $d=1,2,4,8$, discarding the corresponding partition triples. For $d=1,2,8$ in that order take fresh vertices $p=51+3i,52+3i,53+3i$ respectively, and add the two triangles
$(A_i,p,C_{i+8})$ and $(A_i,p,C_{i+2d})$. Pack the second. Add the wheel on rim $18,36,60,61,62$ with hub 63 and pack $(36,60,63),(61,62,63)$.

There are 432 edges, 396 internal to the original parts, 395 triangles and no four-clique. The only edges of multiplicity above three are $(0,42),(1,43),(2,44)$, each in five triangles. The displayed packing avoids all three. Every non-wheel triangle uses exactly one of the 124 remaining $AB$ edges or the nine fresh $A_i p$ edges. Each wheel triangle consumes two of the five spokes. Thus at most $124+9+2=135$ triangles can be packed, attained by the construction. The wheel prevents tripartiteness since its rim needs three colors in addition to the hub color.

Deleting all three heavy edges leaves 429 edges, nine now in no triangle, and one edge-linked family of 380 triangles. The same packing is still maximum. Applying the conditional bound to this residual and paying three gives $3+\lfloor353\cdot135/177\rfloor=272$, whereas $2\nu=270$. This use of the bound concerns a residual of a graph outside the global cap. The residual itself satisfies both conditions of Zhou's statement.

### One heavy edge, 61 vertices

Delete $(18,36)$ and discard $T(0,1)$. For $u=51,53,55$ add $(0,18,u)$ and $(0,u,u+1)$ and pack the latter. Add a wheel on rim $0,36,57,58,59$ with hub 60 and pack $(36,57,60),(58,59,60)$. The resulting 428 edges (407 old) support 416 triangles and no four-clique. Only $(0,18)$ has multiplicity five, all other multiplicities are at most three. The old edges allow at most $\lfloor407/3\rfloor=135$ old triangles, the new pairs at most three through their respective common sides, and the wheel at most two. The packing attains 140 and avoids the heavy edge. This example also follows from the short corollary.

## Smaller comparisons

The four-page book has packing and covering numbers one. Every maximum uses the spine. By contrast, for $i=1,\ldots,k$ take triangles $xyz_i,xz_i a_i$ with distinct new vertices. These are exactly the triangles. Packing the latter and covering by all $xz_i$ proves $\nu=\tau=k$. Replacing one by its mate gives a maximum that uses $xy$. For $k\ge4$ the choice of maximum matters. The code checks $1$ through $8$.

Finally use triples $(A_i,B_{i+d},C_{i+2d})$ modulo seven for $d=0,1,3$. Replace each vertex by three independent copies with complete bipartite replacement of each old edge. For each original triple, select copy indices $(x,y,x+y\bmod 3)$ for all nine pairs. This partitions 567 edges into 189 triangles, attaining the edge-count upper bound. The program checks order 63, degree 18, 567 triangles and uniform multiplicity three. The graph is tripartite, so Zhou's stated class already includes it.
