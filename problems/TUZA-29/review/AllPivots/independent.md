# All-pivots independent reconstruction

Written before opening the candidate proof. Date 2026-12-14 UTC. This is a mathematical reconstruction with public results, not a mechanized verification.

I find the assertion true. The difficulty is that taking the complete graph fails badly when Z removes both parts of a balanced bipartition internally. Instead take a quasirandom Cayley graph of small fixed positive density.

## Public inputs

I checked [Barber–Glock–Kühn–Lo–Montgomery–Osthus, Minimalist designs, arXiv version](https://arxiv.org/pdf/1808.06956), Theorem 1.3, Corollary 4.1 and the shifter in the proof of Lemma 4.2. [Journal record](https://doi.org/10.1002/rsa.20915).

* Theorem 1.3 gives a constant tolerance ξ>0 for each fixed density p>0. A sufficiently large graph with all degrees even, edge count divisible by 3, and every set of at most four vertices having common neighbourhood size within relative error ξ of p to the power of the set size times the order, decomposes into triangles.
* Corollary 4.1 implies that if a selected triangle family has every edge in (1+o(1))q²N selected triangles, uniformly for fixed q>0 and graph order N, an edge-disjoint packing leaves o(N²) edges. Indeed fix any γ>0, choose a sufficiently small fixed relative error for γ,q, then take N large. The actual bound on the leftover maximum degree is γN.
* I use the K5 correction coefficients directly and sharpen the upper bound for the number of K5s per triangle. The stated hypothesis of Lemma 4.2 would not directly apply to the large deletions.

## Graphs

Fix p=1/100. For n=2^m let the vertices be the elementary abelian group of order n and choose each nonzero difference independently with probability p. This gives a simple undirected vertex-transitive graph G. For every set U of 1≤r≤5 vertices the expectation of its common-neighbour count is (n−r)p^r. Each generator determines membership of at most r candidate vertices in that count. Bounded differences gives failure probability exp(−Ω(n^1/3)) for error n^2/3 up to a constant factor, sufficient by a union bound over at most 5n^5 sets. Flip one generator if needed to make the degree d odd. Every count changes by ≤5. In particular d=(p+o(1))n.

Any graph obtained by deleting o(n) vertices and o(n²) edges still has independence number o(n). Indeed for S⊆V(G), summing the degrees into S gives (p+o(1))n|S| and summing their squares via codegrees gives p²n|S|²+o(n³), uniformly. Thus the sum of squares of their deviations from p|S| is o(n³). Cauchy–Schwarz implies 2e_G(S)=p|S|²+o(n²).

Write L(H)=e(H)−3ν(H) for the minimum leave. If F is obtained by deleting o(n) vertices and at most ηn+o(n) edges at each remaining vertex, for sufficiently small fixed η>0, and o(n²) edges globally, then
L(F)=odd(F)/2+o(n),
where odd counts odd-degree vertices. Parity gives ≥. Take a maximal matching on the induced odd-vertex graph, leaving o(n) unmatched vertices by independence. Pair them arbitrarily via paths of length two with distinct intermediate vertices outside the unmatched set. This is possible by linear common-neighbour counts and the paths are disjoint in edges from the matching. Removing these edges costs odd(F)/2+o(n) and leaves even degrees. Remove zero, one, or two edge-disjoint 4-cycles to make edge count divisible by three, possible by the same common-neighbour bound. Maximum added loss per vertex is bounded. Theorem 1.3 applies since for r≤4 the common-neighbour error is at most rηn+o(n), so choose η<ξp^4/10 and also η<p^4/100. This proves the claim, in particular L(G)=n/2+o(n).

## Subquadratic deletions

Let A=N_G(x), J=G[A], H=G−x−Z, z=|Z| with Z⊆E(J). Suppose z=o(n²). Then vc(J−Z)=d−o(n) by independence. There are at most k≤2z/(ηn)=o(n) vertices incident with more than ηn deleted edges. Put them in a set S of size k. At each s in S sequentially, take a maximal matching among its neighbours outside S using remaining edges, and pack corresponding triangles through s. The unused edges to outside S number o(n) at each step, uniformly, since only o(n²) edges have been deleted or consumed, and the unmatched neighbours are independent in the current induced graph. The edges internal to S are ignored. Thus b, the number of unpacked edges touching S, is o(z+n) by k²=o(z+n) and k·o(n)=o(z+n).

The remaining outside graph F loses at most ηn+k edges per vertex beyond deleting S and x, and o(n²) globally. Triangle removal preserves parity. Dropping the b additional edges changes at most 2b parities, so odd(F)≤odd(H)+2b. The previous result yields
L(H)≤b+L(F)≤odd(H)/2+o(n+z).
Here odd(H)≤n−1−d+min(2z,d), since only A had even degrees after removing x and only A is touched by Z.

Consequently the expression in the question is at least
(2d+1+z−min(2z,d))/3−o(n+z).
For z=O(n) this is ≥d/2−o(n). When z/n tends to infinity this is much larger than d. To obtain the reverse bound choose Z a maximal matching of J, so z=d/2−o(n), odd(H)=n−1−d+2z. The parity lower bound on L(H), L(G)=n/2+o(n), and vc≤d give ≤d/2+o(n).

## Quadratic deletions

It remains to exclude a purported countersequence with z=Ω(n²). Put N=n−1 and a=2p. Every U⊆V(H) of size 1≤r≤4 has common-neighbour count (1±a)p^r N in H, since all losses lie in {x}∪N_G(x) and hence are at most 1+|Γ_G(U∪{x})|. This holds independently of Z.

Write t_e for the number of triangles through an edge e, b_e for the number of K5s through it, b_T for the number through a triangle T. Sequential extensions give
|t_e−p²N|≤ap²N, b_e≥(1−a)^3 p^9 N³/6, b_T≤(1+a)^2 p^7 N²/2.
Start every triangle at weight 1/2. For each edge e and K5 B containing it add to each triangle T⊆B the quantity
(p²N−t_e)/(2b_e) times h_e(T),
where h is 1/3 when T meets e in 0 or 2 vertices and −1/6 when it meets e in one. Inside B these h-values sum to 1 on e and 0 on every other edge, by checking the three possibilities. Thus each edge has final weight sum p²N/2. For any triangle its weight changes by at most
10 b_T·ap²N/(6 min_e b_e) ≤ 5a(1+a)^2/(1−a)^3 < 1/2.
Hence all weights are probabilities. Select triangles independently at those probabilities. Chernoff bounds with additive error N^2/3 and a union bound over the edges give a family to which Corollary 4.1 applies with q=p/√2. Therefore L(H)=o(n²). The expression is at least z/3−2d/3−o(n²), so this regime cannot give a minimum near or below d/2.

The dichotomies are justified by passing to subsequences of any proposed failing sequence, first for z/n² and then z/n. Vertex transitivity makes the minima identical at all vertices. This concerns the cost of a specified local strategy and gives no counterexample to Tuza's conjecture.
