# Boundedly many partial stars cannot suffice without equality

Ordinary proof for mathematical review. A star on a side means all triples using that pair. Partial stars may keep or omit the individual members arbitrarily.

Let r≥3 be an integer, t=2ʳ−1, n=6t+4=2m, and H all triples on n points. Write h for the maximum packing size and τ for minimum pair-cover cost. Then

* H is maximal at its rank, and every two sides are avoidable together by a maximum.
* There is a J⊆H with ν(J)=h−1 and τ(J)=τ(H)−2.
* Every J⊆H with ν(J)<h and τ(J)≥τ(H)−2 satisfies τ(H∖J)>⌊r/3⌋.

Thus even among saturated families which admit the desired restriction, the omitted set cannot in general consist of partial stars on a bounded number of sides. This is a control for the proposed induction. Here h=(2m(m−1)−1)/3 and τ(H)=m(m−1), so the equality hypothesis fails by (m(m−1)−2)/3.

## Packing with a prescribed part and prescribed unused sides

Every packing leaves odd degree at every point in the graph of unused pairs. It therefore leaves at least m edges, and exactly m is impossible, since binom(2m,2)−m=2m(m−1) is 1 modulo 3. A leave of m+1 edges necessarily has one vertex of degree three and every other degree one. It is a three-edge star and a disjoint matching.

We construct a packing with this leave also satisfying the following conditions. Prescribe any packing Q and a set L of at most two distinct sides, none used by Q. If the union of their ground points has size at most r, there is a maximum packing containing Q and using no side in L.

Take four special points X and t groups of size six indexed by nonzero vectors in the binary vector space of dimension r. Each group has labels 0 through 5. Within a group factor the complete graph into five perfect matchings. One explicit factorization uses points ∞ and residues modulo five, with matching c joining ∞ to c and c+i to c−i for i=1,2. We can prescribe the fifth matching by relabeling. Assign the first four matchings bijectively to the four points of X. For each matching join every one of its edges to that matching’s assigned point. This uses all pairs from the group to X and leaves just the fifth matching within the group. Use a triangle on three points of X. On any three groups a,b,a+b for distinct nonzero a,b, use all triples with one point per group whose labels sum to zero modulo six. Each group pair determines one such group triple, and each cross pair has a unique third label. This accounts for all pairs except the required m+1 leave edges.

Put each prescribed ground point in its own basis-vector group, at label zero. For disjoint prescribed unused pairs choose a free partner within each endpoint's group, giving the partners of the two endpoints labels 1 and 5 respectively. If L consists of xy,xz, arrange instead that x has free partners of labels 1 and 2 in its group, while y,z have free partners of labels 5,4 respectively in their own groups. To arrange this, replace just the packing on the ten points formed by the group of x and X by a permutation of itself. Its unused pairs on those ten points were a three-edge star and three matching edges. Move the star center to x and its leaves to labels 1,2,3 of that group. No other part of the construction uses a pair within these ten points.

For each uv in L denote the assigned free partners by u′,v′. The two triangles uvw and u′v′w occur with w the point labeled zero in the group indexed by the sum of the two endpoint indices. Replace them by uu′w and vv′w. This leaves uv and u′v′ unused in place of uu′ and vv′. The two possible moves have different sum groups and use distinct free edges even when an endpoint is common.

Finally for a prescribed triangle ijk of Q write p,q,s for the zero labels of the sum groups of ij,ik,jk respectively. The four triangles

    ijp, ikq, jks, pqs

are all present since the three sum-group indices themselves sum to zero. Replace them by

    ijk, ipq, jps, kqs.

The same twelve pairs are used. No earlier move interferes. Different unordered pairs of basis indices have distinct sum groups, none itself a basis group. The packing Q never repeats a pair and avoids L. Thus all these trades are available and the resulting packing realizes the prescription. Taking Q,L empty proves the claimed rank. Arbitrary two-side avoidance follows also by permuting the leave. No new triple outside the ground set can be added at unchanged rank, as it uses at most one old pair.

## Why few partial stars fail

The cost of all triples on N points is binom(N,2)−floor(N²/4). The unpaid pairs must form a triangle-free graph. With e edges its endpoint degree sums on edges are at most N, so 4e²/N≤∑dᵢ²≤Ne. A balanced complete bipartite graph realizes the bound.

Suppose the omissions H∖J are covered by d≤⌊r/3⌋ sides D. Take an inclusion-maximal packing Q among *retained* triples using a side of D. Let L be the sides in D not used by Q. Then |Q|+|L|≤d, so all points of Q and D together number at most 3d≤r. Put all of them into one part of a balanced bipartition. Its internal pairs give an optimum H cover containing D and all sides of Q.

Drop L from this cover. Any retained triple using a dropped side is among the candidates defining Q, so shares a side with Q by maximality. That side is still bought. Consequently τ(J)≤τ(H)−|L|. If τ(J)≥τ(H)−2, the preceding construction supplies an H maximum containing Q and avoiding L. Every other member of this maximum avoids D entirely and is therefore retained. This proves ν(J)=h.

## A successful unrestricted deletion

Fix a point v and a set A of m−3 other points. Keep every triple avoiding v and those through v using a point of A. A maximum for H uses at least m−2 triples at v by the leave formula, while the retained family permits at most m−3. Realize equality one rank lower by taking a maximum with v at the star center of its leave, removing one of its m−2 triples through v, and relabeling so one endpoint from each remaining v-base fills A.

The internal cover cost on the 2m−1 points other than v is (m−1)². Adding the m−3 pairs from v to A costs m(m−1)−2 in total. For the reverse bound suppose s<m−3 pairs at v are bought. Pick a∈A with va unpaid. At least 2m−2−s pairs from a to points other than v must be bought, by the retained triples at v. The other 2m−2 points still require (m−1)(m−2) purchases. With s this totals m(m−1). If s≥m−3 the internal cost already gives the desired bound. This proves the witness claims.
