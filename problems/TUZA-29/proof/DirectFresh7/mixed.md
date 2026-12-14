# Separating simultaneous representation from the size of a mixed packing

A refinement of [the obstruction](obstruction.md) has, for its unique optimum C, a packing of **more than |C|/2 nonred triangles**, each having one purchase. This is compatible with the failure of simultaneous fractional representation using nonred triangles. The statement here is about examples constructed with the extra choices below. For arbitrary realizations of the four auxiliary conditions alone no mixed packing bound is asserted.

## Additional choices

Choose b and k to be powers of two and use identical lists of partitions on X_i and Y_i under any fixed bijection. Each shore still has the required marginal distribution. After taking the graphs J_W in the construction, add one further perfect matching of previously absent pairs to each J_{X_i}. Such a matching exists by splitting X_i into equal halves and taking across them the pairs absent from J_{X_i}. Their bipartite minimum degree is at least k/4, so Hall applies. Indeed small nonempty sets have at least k/4 neighbors, while sets of size over k/4 see every vertex opposite.

This removes a matching from the core purchases per block, with

    |J_{X_i}| = |J_{Y_i}| + k/2.

All triangle descriptions, the auxiliary properties and the optimality proof still apply. The upper bound on degrees in the J graphs becomes d(b−1)+1 ≤ db, exactly adequate for the bad vertex estimate in (1). The initial estimate on |S|−|B| uses 2+d(b−1) in place of 1+d(b−1), and r > 4(2+d(b−1)) still holds.

## A factorization and swaps

Orient the index graph from one part to the other. A source block i accounts for all rk of its incident matching purchases, a sink for none. In each block label both shores by elements of the binary vector space of size k. Color the pairs yz of Y_i by the nonzero sum y+z, a perfect matching per color. Each pair yz of color x will give the triangle xyz centered at x in X_i, unless yz is missing or we discard it. Any proper edge coloring by nonzero colors gives a packing in this way.

At a source block, for each nonzero center x and each neighbor j of i, the matching purchase e from x to X_j has a batch Q_i(e) in Y_i. Choose one y from that batch uniformly and independently conditional on the matchings. This proposes to reserve the high edge xy for the interblock triangle on e and y. Partition the r neighbors into fixed pairs. At each nonzero x, the two choices y,z in a neighbor pair constitute one trial.

A trial with y≠z and y+z≠x gives a four-cycle with edges

    yz,   (y+x)(z+x),   y(y+x),   z(z+x).

The first two have color y+z and the last two have color x. Interchanging these colors on the four edges makes yz have color x while keeping the coloring proper. We can do this simultaneously on any collection of pairwise edge-disjoint trial cycles. Indeed at every vertex of a cycle the two colors are exchanged and their multiset is unchanged, even if other cycles use that vertex.

## Few conflicts

With probability tending to one all but o(k) trials per source block give pairwise edge-disjoint valid cycles after discarding conflicts. To see this, condition on the partitions and batch bijections, before exposing the random perfect matchings. For each trial the two choices are independent uniform points of Y_i, so the expected number of invalid trials in the block is at most r. Conditional on the two choices of one trial, the two choices of any distinct trial are independent, each having point probabilities at most 1/(k−1). In fact the matchings to different neighbors are independent. For another center using the same neighbor, the new matched partner must avoid the first matched vertex. The new batch sample has at most b possible partner preimages of any point, each giving that point with probability 1/b. At the same center, distinct trials use disjoint neighbors.

Fix a valid first trial and an edge uv of its cycle. For another trial at x' with choices y',z', the chance that either y'z' or (y'+x')(z'+x') equals uv is at most 4/(k−1)². Either of the other two edges can equal uv only at the single center x'=u+v. At that center the chance is at most 4/(k−1). Summing over centers, at most r/2 trials per center, and four edges gives O(r/k) expected conflicts for the first trial. Thus there are O(r²) expected conflicting pairs in the whole block. Discard all invalid trials and both trials from every conflicting pair. Since r is fixed, Markov's inequality makes the number discarded at most √k with probability tending to one, simultaneously in all source blocks. The four main auxiliary conditions also hold with probability tending to one, so the choices can be made together.

## Counting

Perform the swaps in all retained trials. At a given x, the pairs yz forced to have color x are disjoint because the final coloring is proper. For each such trial, discard its core triangle if present and instead take the two proposed interblock triangles. Their high edges are distinct and no retained core triangle uses them. The low edges cannot coincide since they each belong to a single triangle, and every matching purchase is used at most once.

Every block contributes at least

    binom(k,2) − |J_{Y_i}| = |B_i|/2 + k/4

core triangles before the replacements, where B_i denotes the core purchases in that block. Each retained trial adds at least one to the count. There are at least r(k−1)/2 − √k such trials per source block. Hence the total number of triangles is strictly above (|B|+|A|)/2 for sufficiently large k, and every selected triangle has exactly one purchase. The clone extension at the end of the main proof preserves this strict inequality by cyclic addition.
