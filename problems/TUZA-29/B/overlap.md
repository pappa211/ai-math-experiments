# Three overlapping tight graphs

Let G be an ordinary edge-minimal strict failure with k=ν(G). For every nonempty set Z of graph edges,

    2k+1 ≤ τ(G) ≤ |Z|+τ(G−Z) ≤ |Z|+2ν(G−Z) ≤ |Z|+2k.

The singleton case forces τ(G)=2k+1 and all graphs G−e tight of rank k. Any two edges can be avoided simultaneously by some maximum. Every triangle T=abc can be appended to a packing of H=G−E(T). Thus ν(H)=m=k−1, τ(H)=2m, and every minimum H cover extends by buying T to a minimum of G. For S⊆E(T), just the two cover inequalities between H and G force τ(H+S)=2m+|S|. For nonempty S, ν(H+S)=m+1 by proper-subgraph Tuza or S=E(T). This proves the three tight overlap identities. The three graphs keeping two bases each realize a failed incident-avoidance requirement, all on the same H.

For C a cover of H, let d(C) count bases with an exterior page missing C on both spokes. A cover of G restricting to C must buy each such base and at least one base in total. These purchases suffice. For P a packing of H, form the bipartite incidence graph from the three bases to admissible exterior tips whose two spokes are unused. Write r(P) for its maximum matching size. Any appended packing consists of T alone, or pages of distinct bases and distinct tips. Conversely any such matching works since any two bases share a vertex and all tips are external. Hence

    τ(G)=min_C |C|+max(1,d(C)),      ν(G)=max_P |P|+max(1,r(P)).

The contradiction targets are exactly |C|=2m with d≤2, |C|=2m+1 with d≤1, |P|=m with r≥2, or |P|=m−1 with r=3. In particular, any two given edge-disjoint triangles can simultaneously be extended to a maximum in G since deleting six edges leaves rank at least k−2. No inference for a prescribed triple follows. If a particular triple does fail to extend, deletion of its nine edges leaves a tight graph of rank k−4 by the displayed bound.

These are baseline deductions. The matching and cover characterizations compare with [Gao](https://github.com/Leo66Gao/solved-conjectures/blob/f4be4d3ad39326829a9529ac4cf95e6390627079/17-tuza-line-graphs/tight-core.tex), and the single- and two-tip analysis in the TUZA-28 critical wedge descent argument. For every e=ab and tip p, some q≠p has a maximum packing of G−E(abp) avoiding aq,bq. Indeed delete ap,bp from G. Rank k remains but omitting ab as well would leave k−1. Removing the required ab-page gives the desired size k−1 packing. This guarantees a change of tip on one base. Distinct-base compatibility or one of the two cover choices is missing.
