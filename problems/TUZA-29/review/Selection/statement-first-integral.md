# Statement-first tests for integral selection

The supplied stronger question asks, for unit costs and any minimum pair cover C, for one incident triple per c in C and one of two layers per such choice. Within a layer no two choices may share a pair. Reuse of the same triple across layers is allowed. The conflict graph has one vertex per row choice, including multiplicities, with an adjacency whenever their pair sets intersect. A valid assignment of layers is precisely a proper bipartite coloring of that graph. Either layer gives a packing and the larger has size at least the ceiling of |C|/2. Thus a universal positive answer would imply the packing bound for arbitrary subfamilies of triples and in particular the graph-triangle version. The weighted fractional proof does not supply that answer. I have no unrestricted proof or counterexample as of this first freeze.

## Small families

The independent search in search.cpp and search.py ran on six and seven underlying vertices. The output atlas7.log records the larger run. No counterexample appeared. Isolated vertices preserve the question, so the seven-vertex search also covers smaller families. This is computational evidence, contingent on the implementation and NetworkX graph atlas, without formal verification.

For reproducibility, from the campaign root the commands for the larger run are

    clang++ -O3 -std=c++17 review/Selection/search.cpp -o review/Selection/search
    python3 review/Selection/search.py 7

The driver enumerates C up to relabeling, using each atlas graph on n vertices of size k at most n(n−1)/2 minus floor(n²/4). Any balanced bipartition supplies a cover of that size using all same-side pairs. The empty case is immediate.

With fixed C let F be all triples containing some c in C. The target family H lies inside F. For every D of k−1 pairs among all pairs, form the clause of triples in F containing no pair in D. Then C is minimum for H exactly when H meets every clause. A smaller cover extends to one of size k−1 and unsupported pairs have no effect. Thus it is safe to discard supersets of clauses, and a row with no supported member cannot appear in a minimum cover.

The partial search keeps required triples A and allowed triples B with A ⊆ H ⊆ B, initially empty and F. Each clause unhit by A forces at least one member of its intersection with B. An empty intersection refutes that node and a singleton is mandatory. At each stage try assigning all C-rows using only A. The recursion chooses the row with fewest remaining choices across both layers, tries each available triple on each layer, and deletes all its conflicts from that layer only. Equal layer sets are interchangeable. Success rules out a counterexample in all extensions. On failure, if every clause is met, A itself is a counterexample. Otherwise branch on the first included triple of a shortest unhit clause, forbidding earlier alternatives. This partitions all feasible extensions. No assumptions of graph closure, linear ordering of choices, or distinctness across layers enter the search.

## A small structural observation

Suppose each c has exactly one private triple (containing no other pair of C). If two such triples share an outside pair, their labels must be adjacent pairs and a third triple meeting C in exactly those labels must belong to H. Otherwise replacing the two labels by that outside pair would be a smaller cover. The third triple is uniquely the union of the two labels. This observation does not apply to labels with several private options.
