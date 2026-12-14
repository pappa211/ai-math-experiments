# Simultaneous paths through two packings

TUZA-29 working argument, 14 December 2026. No conjecture resolution asserted.

Take disjoint lists P and Q of triangles in a graph (or members of a triple family). Each list is a packing on pair resources. Suppose P has k entries X_i and each entry Y_j of Q is matched to an entry X_j of P on a common side, with distinct matched indices j in J. Here the two lists have no triangle in common, apart from the intersections in edges that we shall explicitly track. In particular such a matching exists for any packing Q avoiding the rows of a maximum packing P, by Hall and replacement. The sides of the matched links form B. In a digraph D on [k] use arcs i→j for each nonmatched side contact X_i,Y_j. The indices U=[k]∖J have no incoming arcs. For a family W of rows outside the lists use Y(W) for the indices of the second list hit by some row of W on a side and X(W) for the indices hit in the first list.

## The cut calculation

For any packing W outside the two lists, write λ(W) for the largest size of a family of vertex-disjoint directed paths in D from U∪Y(W) to X(W), with trivial paths allowed. Then the largest size of a packing containing W and using no further rows outside the lists is exactly

    |W| + k − λ(W).

Indeed at most one row can be used per index. Delete indices where neither row is used. At a surviving source we must take X, while all surviving targets must take Y. A choice of X propagates forward on arcs between surviving indices. Hence the deletions separate sources and targets. Conversely, choose X at indices reachable from surviving sources after a separating deletion, Y elsewhere on the remaining indices. The resulting pack is legal. A least deletion has size λ(W) by vertex Menger (split each vertex into an input and output with a unit capacity edge between, and put capacity k+1 on all other arcs including source and sink arcs).

Thus P is maximum if and only if λ(W)≥|W| for every external packing W. This checks simultaneous contacts including nonmatched double contacts. When Q also has size k, there is stronger endpoint control. For every such W there are |W| vertex-disjoint paths, each starting at a Y contact of a different member of W and ending at an X contact of a different member of W. Indeed augment the network by separate input and output copies of each member, with unit capacity on its supply and demand and large capacity connections of its input to its Y contacts and its X contacts to its output. For a finite cut of value below |W|, let I be the members whose input supply edge is cut, and O those whose output demand edge is cut. Its vertex deletions separate Y(W∖(I∪O)) and X(W∖(I∪O)), costing at least |W|−|I|−|O|, impossible. Integral flow gives the paths. A path from a particular member need not end at the same member.

## A possible use and a limitation

In a four-clique-free graph, for every set L of exterior triangles simultaneously missed by a choice of k−1 compatible rows from the lists, ν(L)≤1 and one graph edge suffices to cover L. Thus if k such choices together miss each triangle avoiding B at least once and |Q|=k, buying B plus one edge per choice suffices. The equivalent condition for a fixed L is a single vertex meeting all directed paths from Y(L) to X(L). The ordered polygon argument in proof/Lift/polygons.md has no need of this test. When D is a forest it can still happen that the two contacts at a common point occur in different copies of that point in an abstract polygon. A path linking them need not consist of triangles at that point. In particular one cannot use the fan of the polygon without an extra proof. Existence of the choices or any implication forcing two perfect lists remains open.

A weaker target is τ(G−B)≤k for some matched B (two disjoint maxima assumed). This is distinct from prescribing all common edges of the two maxima, an already refuted demand. Even a proof of this target would require a treatment of graphs without disjoint maxima. The diagnostics in test.py use B/pairs.py from the campaign root. They are sample searches only. The forest variant checks pairs whose bipartite conflict graph is acyclic.

## A directly usable special case

If each matched choice in a set A of indices can be made freely and independently while using fixed rows on all the other indices, buy all k matched sides when q=k, plus both nonmatched sides of each fixed row. In a four-clique-free graph this covers. A triangle avoiding the bought sides cannot use sides from both alternatives in one index, since a cross pair belonging to a triangle would require the edge between the alternate tips. Thus orient all free indices to avoid it, a contradiction. Total cost is 3k−2|A|. An antichain of singleton strongly connected components of D works for A. Choose Y on their strict ancestors and X elsewhere off A. This is one manifestation of the disjoint-diamond criterion in ../switches.md.

See ../../proof/AfterBalanced/README.md for an independent investigation assuming the balanced forest case solved. With unequal lists a deletion of the unmatched rows is safe only after accounting for their contacts, and can wipe out the whole matched forest. No such transfer is established.

Filenames real*.log and trees*.log are exploratory random probes from real.cpp and trees.cpp, respectively. The latter constructs only separate single-row admissibility, and cannot certify maximal cardinality of the initial packing. Realizability tests in the former are heuristic explorations. No sample search is used as a proof.
