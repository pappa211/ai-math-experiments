# A uniform expectation is necessary for the graph cut criterion

Ordinary proof for independent review, 14 December 2026. This equivalence concerns a sufficient condition for Tuza. It does not assert that Tuza implies the criterion.

Let G be a finite simple graph and X a subset of vertices. Call a triangle split if exactly one or two of its vertices lie in X. Its base is the single edge internal to X or its complement. For a packing M of split triangles let B(M) be its set of bases. Write L for all split triangles and L−B(M) for those using none of the bases. Define

    d_G(X) = min_M [ τ(L−B(M)) − |M| ],

where τ is ordinary minimum edge-cover cost for the indicated triangles only. In particular d_G(X)=0 if no triangle is split. For 0≤p≤1 put F_G(p)=E[d_G(X)] when each vertex belongs to X independently with probability p. This is a polynomial with F_G(0)=0 and F_G(p)=F_G(1−p).

**Claim.** The following assertions are equivalent.

* For every graph G with a triangle, some X splits a triangle and has d_G(X)≤0.
* For every graph G, F_G(1/2)≤0.

Either assertion implies Tuza. Indeed a cut in the first assertion admits a packing M as above and purchases of cost at most 2|M| covering L, including every base of M. Apply induction inside the two parts after removing the purchased internal edges. All remaining packed triangles are compatible with M because their edges are internal and avoid its bases. The combined cover and packing therefore meet the desired inequality. This induction removes at least the two crossing edges of a split triangle.

The uniform expectation implies existence of a cut immediately, since every cut has positive probability and cuts splitting no triangles have score zero. To prove the reverse we amplify any positive uniform expectation into a graph with strictly positive score for every nontrivial cut. We need two ingredients.

## Cones on triangle-free graphs

For every ε>0 there exists a graph C, a cone over a triangle-free graph on n leaves, such that for all 0<p≤1/2,

    F_C(p)/(np) ≥ 1/2−p−ε.                                      (1)

First take a triangle-free graph Q on q vertices with no isolated vertex and independence number r, with r/q arbitrarily small. For completeness, on h vertices retain each pair independently with probability h^(−3/4). The expected triangle count is O(h^(3/4)), so with probability tending to one it is less than h^(7/8). For any fixed 0<δ<1/3, the probability of an independent set of ceiling(δh) vertices is at most 2^h exp(−h^(−3/4) binom(ceiling(δh),2)), tending to zero. Delete one vertex of every triangle and then all isolated vertices. The latter formed an independent set even before the deletions, so fewer than δh of them were removed. Taking δ sufficiently small proves the assertion.

Replace each vertex of Q by m independent copies with all prescribed cross edges to form J on n=qm leaves. Add a universal apex to get C. Exactly the triangles through this apex occur, by triangle-freeness. Write O for leaves opposite the apex in a cut, and b=|O|.

Each split triangle either uses two opposite spokes or uses one opposite spoke and one same-side spoke. In the former case its base is the leaf edge, in the latter it is the same-side spoke. A packing M of split triangles corresponds to a matching of leaf edges meeting O, so |M|≤min(b,n/2). The residual cost includes covering the triangles with both leaves in O except for the matching edges of J[O] used by M. For those triangles replace any purchased leaf edge by one incident spoke. Thus one needs at least b−2α(J[O]) purchases, since after deleting a matching the independence number can at most double. It follows that

    d_C(X) ≥ (b−n/2)_+ − 2α(J[O]).                              (2)

In addition, d_C(X)≥0 whenever b≤m/3. In fact each y in O has at least m−b neighbors on the apex side. Their distinct same-side spokes are the bases of that many split triangles on y. At most |M| of these bases were removed. Thus at least m−b−|M|≥b triangles remain there. If the opposite spoke at y is not bought then each such triangle needs its own purchase, and if every opposite spoke is bought the cost is already b. This proves the additional bound.

With probability p the apex lies in X. Conditional on this event, E b=n(1−p) and α(J[O])≤rm. Hence the conditional expected score is at least n(1/2−p−2r/q).

Otherwise each leaf belongs to O with probability p independently. If p≥1/(8q), let b_i count opposite leaves in class i. We have

    E α(J[O]) ≤ r E max_i b_i ≤ r(mp+√(qmp)) ≤ 2rmp

for m≥8q². For the middle bound use the square root of the expected sum of squared deviations from mp. For p<1/(8q), use (2) and the small-b bound to estimate the conditional expected score from below by

    −2 E[b 1_{b>m/3}] = −2np Pr[Bin(n−1,p) ≥ floor(m/3)].

The probability is O(1/m) uniformly since the mean and variance are at most m/8, by Chebyshev's inequality. Choose m sufficiently large that this probability is at most 2r/q. In both regimes the conditional expectation is at least −4np r/q. Combining the two apex positions proves (1) on choosing 6r/q≤ε.

## A mixture with strictly positive expectation at every density

Suppose F_H(1/2)>0 for some graph H. The function F_H(p)/p extends continuously to p=0. Choose β>0 and 0<δ<1/2 so that this ratio is at least 2β on [1/2−δ,1/2]. Let −A be a lower bound on [0,1/2] with A≥0. Fix λ>0 with λδ≥A+2β and take the cone C in (1) for ε≤β/λ. Then

    F_H(p) + (λ/n) F_C(p) ≥ βp                (0≤p≤1/2).

Thus for a random block graph B which is H or C with respective probabilities proportional to 1 and λ/n, we have E F_B(p)≥c p for some c>0 throughout this interval.

## Realizing the mixture with no unintended triangles

Take N ground vertices and sample ⌈N^(11/10)⌉ independent blocks. In each trial choose B from this mixture and place its vertices uniformly on distinct ground vertices. Write K for the maximum of the two block orders and D≥1 for a constant bounding the absolute score of every cut of either block.

Fix a ground cut with smaller side of size s and p=s/N in (0,1/2]. Let Z be the score d of a single block at that cut. If its vertices were sampled with replacement, the expected score would be at least cp, using the induced cut on the abstract vertices of the block. Conditioning on distinct images for each block type separately changes this by O(p/N). Indeed the collision probability is O(1/N), and the probability of both a collision and a sampled point in the smaller class is O(p/N) by summing over a collision pair and the position in that class. A nonzero score requires a sampled point in the smaller class. The orders and D are fixed. Thus E Z≥cp/2 for sufficiently large N and E Z²≤D²Kp by the union bound.

Choose a fixed positive t with tD≤1 and tD²K≤c/4. Using exp(u)≤1+u+u² for |u|≤1 gives E exp(−tZ)≤1−tcp/4. By Markov's inequality the probability of total score at most Ds is at most

    exp(tDs−tc s N^(1/10)/4).

Even after summing over at most N^s cuts of smaller side s and all 1≤s≤N/2, the probability tends to zero.

Consider the bipartite incidence graph on sampled blocks and ground vertices, including all placed vertices of each block. A cycle of length four or six is called short. With probability tending to one, distinct short cycles have disjoint unions of the ground point sets of their participating blocks. For if two such unions overlap, the two cycles, together with a path of length at most two through a shared point if necessary, form a connected incidence pattern with two distinct cycles, hence at least one more edge than its number of vertices. The pattern has b≤6 block vertices, say v ground vertices and l≥b+v+1 incidences. Its expected number of occurrences is at most

    O(N^((11/10)b+v−l)) = O(N^(b/10−1)) = o(1).

Indeed the choices of block and point indices number O(N^((11/10)b+v)), and requiring k specified distinct ground points in any one block has probability O(N^(−k)). Different blocks are independent. There are only finitely many relevant patterns. This proves the disjointness assertion.

Fix a sample satisfying both conclusions. Delete one block from each short cycle. At most s deleted blocks meet the smaller side of any one cut, since the unions of these cycle blocks' point sets are disjoint. Deleting them lowers the score sum by at most Ds. Every nontrivial cut still has strictly positive total score.

Take the union G of the remaining placed graphs. No two blocks share a pair, by absence of four-cycles. Every graph triangle is a block triangle, since three different blocks supplying the three edges would form a six-cycle, and two edges in one block force the third to be there if present. All split packings and covers therefore separate by blocks, including the removal of the selected bases. Consequently d_G(X) equals the total block score, strictly positive at every nontrivial cut. In particular G has a triangle and contradicts the first assertion. This proves the equivalence.

## Scope

This is an ordinary argument. The sign of F_G(1/2) for arbitrary graphs is **open** here. A graph with positive uniform expectation would refute the universal cut criterion, not Tuza itself. The construction uses graphs with pair-disjoint triangle components. The converse proof does not apply to a criterion restricted to a single component, to a smallest strict failure, or to a cut chosen independently on each triangle component.
