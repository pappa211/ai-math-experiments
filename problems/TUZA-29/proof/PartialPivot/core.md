# Several prescribed neighborhoods

Private extension of [the one-link result](exterior.md). This is an exact finite test for fixed partial data. It supplies no bound on the necessary size of the data for unrestricted Tuza.

Fix a finite induced graph F and a set X of its vertices. Allow arbitrary extensions G containing F as an induced subgraph in which the vertices of X have no neighbors outside F. Partition E(F) into A, the edges with at least one endpoint in X, and B, the remaining edges. Take any nonempty finite list of subsets S of E(F), for example all edge sets of nonempty fans centered in X.

For each S, allow D ⊆ B containing S∩B and covering all triangles of F−X. Write q(D) for the fewest edges of A needed in addition to D to cover F. Write q_S(D) for the fewest edges of A∖S needed in addition to D∖S to cover F−S. Both are finite by the condition on D.

Allow additional edges of B to be purchased when restoring S. Put

    h(D) = min_{D ⊆ Z ⊆ B} [ |Z∖D| + q(Z) ].

The distinction matters because one extra B edge can pay for pages at several vertices of X.

**Claim.** The simultaneous worst decreases are

    max_G [τ(G)−τ(G−S)] = |S∩B| + max_D [h(D)−q_S(D)].

One extension G attains every maximum at once.

For the upper bound use any minimum cover of G−S. Let D be its purchases from B together with S∩B. The old purchases in A cost at least q_S(D). Buy S∩B and Z∖D for a minimizing Z, and replace the A purchases by an optimum for q(Z). No triangle outside F uses an A edge, so the new cover works.

For attainment index the list by i, take maximizing D_i and use the marked-edge and five-triangle path construction in exterior.md, applied to the old edges B. Attach the same groups, with D_i as their labels and h(D_i) unlabelled marks per group. This preserves all prescribed neighborhoods. For purchased D ⊆ B, the extra cost of covering the paths is exactly

    K − max_i [h(D_i) + |D∩D_i|],

with K as there. For every D covering F−X one has h(D_i) ≤ q(D)+|D∖D_i| by choosing Z=D_i∪D and using monotonicity of q. Thus τ(G) ≥ K.

To cover G−S_i use D_i∖S_i, an optimum for q_{S_i}(D_i), and the group i path choices that would apply with all D_i bought. A deleted B edge removes every triangle on it, so the surviving path triangles remain covered. The total cost is at most

    K − |S_i∩B| − h(D_i) + q_{S_i}(D_i).

This attains the upper bound for each i.
