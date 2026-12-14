# Supported maximum forests

TUZA-29 working directory. No proof of the general support assertion or of Tuza's inequality. No computational claim here is a finite reduction.

## Results to check

* small.md records the direct order-two discharge, for arbitrary triple families and without tie-breaking.
* rotations.md proposes the unbounded graph-only discharge at a maximum forest first minimizing component count then singleton count. I have not obtained the unrooted induction for its surviving obligations. Earlier explorations incorrectly applied the degree-three cap to a row through a double side. Such a row can take an old degree-three vertex to four. The current argument uses the cap only for contacts on private sides.
* The maximum-forest support assertion immediately implies Tuza since a forest has a bipartition giving two packings. A potential residual strengthening is described below.

## Cost of projection

One cannot require each tree K on t rows to pay from its own sides for all rows blocked solely at K. Take G=K₇ minus 45 and

    F=012 013 024 134 125 035 236 046 156.

The singleton is 236 and the rest is one order-eight tree. This forest is largest and has as many components as possible since every forest of p members and d components uses 2p+d sides and here there are 20 available. The singleton never blocks outside rows. A K-only payment meeting all triangles except 236 would leave a graph on seven points with only that triangle. Each of the other four points has at most one edge to it, and those four span at most four edges. This leaves at most 11 unbought, costing at least nine. The missing unit can be found by using the singleton's sides.

Even paying from arbitrary S for every triangle blocked by K, independently of help from the other trees, can cost too much. In K₇ minus 16 use

    F=012 013 024 134 125 235 236 056 456.

The order-two tree is 056,456. The order-seven tree has obligations of cost at least eight in the probe global.cpp. Here the help from the other tree's payment 56,04 is relevant. This second example has no separate proof certificate.

## Exploratory code

Use a disposable copy of the campaign tree. Compile each indicated C++ source with clang++ -O3 -std=c++17 from that root.

    clang++ -O3 -std=c++17 -o proof/SupportedForest/fresh proof/SupportedForest/fresh.cpp
    proof/SupportedForest/fresh 7

The seven-point arbitrary-family search fresh.cpp enumerates forests with a fixed adjacent pair 012,013 (all other cases up to relabeling are edgeless). It grows them by tracking each component's closed neighborhood, discarding later choices closing a cycle. For each F let H be its rows and every outside row not addable to F. For any F ⊆ J ⊆ H we want a supported cover of cost ≤|F| or a forest of size |F|+1. A cover of H prunes by monotonicity. A larger forest in a forced lower subfamily prunes as well. Otherwise a larger forest of H forces at least one unforced row to be omitted. Branch according to the first omission. This includes points absent from F. A completed exploratory run gave 87,383 forests and 2,042,388 branching nodes with no counterexample. This is not an independently verified enumeration. The optional graph mode is not used for this result.

support.cpp and sif.cpp are earlier, weaker trial versions. project.cpp and global.cpp target stricter, false local projections. globalpaid.cpp is a limited projection after some small tree purchases. four.cpp, exterior.cpp and examples.cpp investigate an unrelated rank strengthening for a flexible four-clique A. Define R=G−E(A). If a(G)=a(R)+2, does some perfect matching M in A satisfy a(G−M)=a(R)? The probe four.cpp 8 found no obstruction through 4,194,304 labelled graphs on eight points with the first four a clique. The stronger demand that deleting the four internal faces alone (as a family) leaves rank a(R) also passed there, via exterior.cpp 8. Neither assertion was proved. The latter can fail abstractly if two oppositely labelled demands close intersecting paths; graph closure must be checked before using such an example.

## Independent transversal variant

If |F|=2ν then F has a perfect matching by the bipartite matching theorem. Write its edges x_i y_i using the two color classes. Orient i→j when x_i y_j is a nonmatching edge. An independent transversal takes x_i on an upward-closed set, y_i elsewhere. All such transversals are maximum packings. Any outside triangle must have contacts y_i and x_j with a directed path i→⋯→j, allowing i=j. Otherwise the upward closure of the indices of its y-contacts avoids all its x-contacts and defines a larger packing with the triangle adjoined. At a sink i, x_i is a leaf and deleting all triangles through its sides leaves the other matched pairs as a maximum forest. The deletion loses two units of budget. Triangles using the three sides of x_i can still have obstructions elsewhere. I have not justified charging those triangles either to a residual cover or to two new payments. The variant also does not address the slack cases |F|<2ν.
