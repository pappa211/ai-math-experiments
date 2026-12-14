# A counterexample to keeping all common edges

The graph below is private research for TUZA-29. It refutes the strengthened statement for every optimal pair. The ordinary cover bound holds for this graph.

## Construction

Take two copies of this graph, identifying exactly the vertices a and u and their edge au. In one copy the edges are the pairs in these eleven triples.

    stb sbc scd sda sta
    tfb fbg fgh fhu tuf
    tau

To see that this is the full triangle list, the vertices a,d,c,b,g,h,u induce a chordless seven-cycle in the given cyclic order. The other three vertices s,t,f induce the path s–t–f. Their neighbors on the seven-cycle are respectively {a,d,c,b}, {a,b,u} and {b,g,h,u}. The common cycle neighbors of s,t are a,b and of t,f are b,u. These pairs are nonadjacent. Thus no K4 occurs, and counting triangles by the number of vertices on the seven-cycle gives exactly the displayed list. A clique in the union lies inside one copy. The union has 18 vertices, 39 edges and 22 triangles. No edge lies in more than two triangles.

## Conflict graph and packing number

Let R have a vertex for each triangle, joining distinct triangles that share an edge. Each half consists of the two disjoint five-cycles given by the first two lines above, in the indicated order, the edge stb–tfb, and the vertex tau joined to sta and tuf. There is one further edge between the two copies of tau. Hence R has 27 edges. Its cubic vertices induce two five-cycles joined by this last edge, the cycle in each half being sta–stb–tfb–tuf–tau–sta.

The four disjoint outer five-cycles contribute at most eight vertices of any independent set. The two copies of tau contribute at most one. Delete stb and tuf in each half. What remains is a path of order ten through the two copies of tau and two paths of order four. Their two color classes have size nine each. Therefore the maximum triangle packing size is k=9.

## Every optimal pair

Let P,Q be maximum packings viewed as independent sets of R, t=|P∩Q|, and D=V(R)∖(P∪Q). Then |D|=4+t. A shared triangle contributes three common edges and is isolated in R[P∪Q]. Every other common edge corresponds to exactly one edge in R[P∪Q]. Consequently

    c = 3t + 27 − ∑_{v∈D} deg_R(v) + e_R(D)
      = 15 + ∑_{v∈D} (3 − deg_R(v)) + e_R(D) ≥ 15.

The two color classes constructed above attain equality. For every minimizer, D is an independent set of cubic vertices. Such a set has size at most four by the two cubic five-cycles. Thus t=0, and D contains two nonadjacent vertices of each cubic five-cycle. They dominate that cycle. Every surviving cubic vertex has lost at least one neighbor, so the induced degree of each surviving vertex is at most two. The count b of fully covered rows is zero for every minimizer.

Write C=E(P)∩E(Q). Every surviving vertex has a surviving neighbor, since an isolated vertex could be added to the opposite packing. Each triangle in D avoids C because an edge of C is already used by two triangles. The four triangles in D are edge-disjoint. Any cover containing C needs four further edges, and one edge from each of these triangles suffices. The exact restricted optimum for **every** minimizing pair is therefore 15+4=19, exceeding 2k=18.

## Ordinary optimum

At least 11 edges are required since each covers at most two of the 22 triangles. Use the shared edge of each pair in this perfect matching of R. Match the two tau vertices, match stb with tfb in each copy, and pair consecutive vertices of each remaining four-vertex path. Equivalently take au and, in each copy, tb, sc, sa, fg and fu. These 11 edges cover every triangle. Thus τ=11.

## Independent check

The accompanying script `verify.py` builds the graph from the triples, enumerates its cliques and maximum packings and checks each pair. It also verifies the ordinary cover and the restricted optima. It uses the Python standard library only.

