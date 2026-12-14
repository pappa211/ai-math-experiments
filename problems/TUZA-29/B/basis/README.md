# Hitting sets inside triangle forest supports

Let F be a maximum induced forest of the edge-sharing graph on triangles. Its order p is at most twice the packing number. Put S equal to the sides in F and W equal to the remaining edges of the original graph. Seek a cover of size at most p in S. The same question for any one maximum F in each graph suffices. If this is true we can retain W in the unbought triangle-free graph. Writing d for the number of forest components, |S|=2p+d. Any unretained triangle has at least two incidences with members of one F component or we could adjoin it to F. When it has just two incidences in total, maximizing d at fixed p ensures its incidences go to opposite ends of a path component, by the exchange argument in ../forest/target.md.

## A stronger basis test is false

Over the field with two elements take the incidence matrix with rows F and columns S. A column on a side used twice is a forest edge. A singly used side is represented by a new edge to a common root. The column matroid is thus graphic of rank p. Taking an independent hitting set in this matroid is equivalent to choosing at most one purchase per triangle in F, with each purchase assigned to a triangle in F containing it. Indeed in every component of selected internal edges of the forest, there is capacity for exactly one extra purchase, a boundary edge to the root. Any such component can orient assignments away from the root of its chosen boundary edge, or an arbitrary vertex if no boundary edge was chosen. A cover independent in the matroid can always be enlarged to a basis.

This fails already on the complete graph on eight points. For tie-breaking by maximum d, then maximum sum of squares, take the following 13 triangles.

    012 016 027 034 056 134 145 157 167 236 245 357 467

The forest has component orders 12 and 1. For minimum d use instead

    014 016 023 045 067 127 135 136 147 236 246 347 567.

The latter forest is a single tree. Both are largest by 2p+d≤28, and d=2 and d=1 are its extreme possible counts. If a basis covered all triangles, its complement would be a triangle-free graph on 15 edges. Such a graph is bipartite. A shortest odd cycle would be chordless with length l=5 or 7. Every outside vertex has at most floor(l/2) neighbors on it. Even allowing all possible edges on the remaining vertices gives at most 5+6+3=14 edges for l=5 and 7+3=10 for l=7. Thus it suffices to try all 15-edge subgraphs of complete bipartite graphs with parts 3+5 or 4+4. There are 56+35·16=616 choices counted with multiplicity. The script exact.py checks by elementary elimination that the ranks are only 10 through 12, with counts (40,333,243) and (97,338,181). It also verifies the two forests. The weaker support assertion holds in these cases by choosing a 4+4 cut crossing any missing side. These graphs satisfy Tuza.

check.cpp is a separate exploratory search. Compile with C++17, invoking for example with 8 2 1 110000 0. Parameters are point count ≤8, tie rule (2 for maximizing d then sum of squares), purchase condition (0 independent basis, 1 supported, 2 unrestricted), rounds, and graph mode 0 for arbitrary families. A preliminary executable had a too-small pivot array above six points. Its outputs are discarded. The corrected search found both basis failures, verified separately with exact.py. No supported failure appeared in the 110000 trials at rule 2 or rule 0 testing arbitrary families on eight points. The completion heuristic is incomplete even for its sampled forests. No general positive conclusion follows.
