# Buying what remains inside a cover

Let C be a minimum cover, U its complement. A private triangle has just one edge in C, a neutral one has two, and a red one is wholly in C. Call the first two types mixed. Write τ(D) for the cost on the triangles wholly in D.

Question. Can we choose a packing M of mixed triangles such that

    2|M| + τ(C∖E(M)) ≥ |C| ?

In graphs the second term concerns a proper edge-subgraph of the original, so induction gives a packing alongside M and settles Tuza. The corresponding stronger family target gives the same induction on families. Using just 2|M| on the left would also suffice. For the former question, each neutral member gained has two units of credit and can remove at most two units of residual cost. Adding private members gains strictly. The independently derived partition and missing-label argument is in [mixed.md](../../proof/HallCircuit/mixed.md).

*In particular*, for any least counterexample to this stronger question in which all deletions of one C edge pass, an optimal value is exactly |C|−1. For every c in C there is an optimum M avoiding c for which c belongs to no minimum cover of the remaining red graph R. If a private triangle through c hits just one of the M triangles on U, a one-for-one substitution is legal. It leaves the cost on R unchanged because removing c preserves it and restoring the released edges cannot improve the objective by maximality. Thus the released C edges can in turn be discarded simultaneously without losing any red cost. This does not establish existence of such a substitution, or an augmentation. In particular it is not automatic that all proper edge-subgraphs of an ordinary strict minimum pass the mixed test.

The positive-clause generator in make.py adapts B/forest/label.cpp. Compile red.cpp as scratch/red, nored.cpp as scratch/nored. Use run.py and nored.py with argument 6 or 7. The generator checks partial families by a monotone success test. Additional triangles preserve a mixed packing and cannot decrease its remaining red cost. The tests found no failure, even for the stronger version. Exploratory only, no certificate of exhaustive coverage.
