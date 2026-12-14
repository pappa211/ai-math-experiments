# Independent audit of the full-link argument

14 December 2026. I read graph.md after recording the independent derivation. My review concerns the version in which the end of Section 2 uses 12N unmatched points.

## Verdict and correction

The strict score claim, including the strengthening to one component of triangles and at least three triangles per edge, checks out in ordinary mathematics. I found one arithmetic error in the supplementary proof of Tuza for the examples. At the end of Section 2, b+(n−12N)/2 is b+76N, but τ(G)/2 is b+79N. The proposed repair by the author works. Let U be the unmatched point set for an inclusion-maximal matching of pairs using at most one pair per block. Each used block meets U in at most two points. Each unused block meets U in at most one point, since two points could be added as a pair. Thus U is a cap, so |U|≤6N. In each block a triangle avoiding the selected edge, if any, is available. Those b triangles and the matched apex triangles are edge-disjoint, giving at least b+(n−6N)/2=τ(G)/2. The 82N threshold in the first subset property can now be reduced to one surviving hit if desired. Retaining the stronger estimate is valid.

## Probability and order of parameters

I verified the stronger estimates in the manuscript. For clarity, one admissible set of explicit parameters is

    L=164, d=334, ε=2^−16, D=2^60, N=2^640.

Each transversal matching can be re-indexed by X. Conditional on the initial bijection to X, the independent bijections to the remaining classes are still uniform after composition, and the inverse bijection to the initial index class is itself uniform. Hence the needed images in Y and Z have the asserted joint distribution, even when the index class changes. Different matchings stay independent. This remains true for distinct triples with the same four classes.

For fixed S and H, at most s of the ds occurrences at S can be deleted under the one-deletion-per-point rule. For any fixed list of (d−1)s hits, expose just those rows. At each step, the conditional chance of meeting H is at most |H|/(N−s)≤2Ls/N, by the union bound over Y and Z. Selecting all masks, and summing over S,H, gives the displayed estimate with

    K=e(L+1)(2e/L)^L 2^d (2L)^(d−1).

Indeed Ls+1≤(L+1)^s and the exponent of s/N is d−L−2=168. Since e<4, L+1<256, 2e/L<1/16 and 2L<512, K<2^2685. Thus Kε^168<1/8. For 1≤s≤√N the bound per s is at most (2^(2685−168·320))^s. Above √N it is at most 8^(−s). Summing geometrically over both ranges and multiplying by fewer than 2^23 ordered triples gives failure probability less than 1/8. This uniform event permits adversarial subsequent deletions that obey the incidence bound.

For the large sets, each trial is a simultaneous hit of two target subsets, so the conditional success probability is at least p=ε²/4. Independence of all trials is unnecessary. Conditional expectation of the exponential factor for each trial is at most 1−(1−1/e)p. Since floor(εN/2)≥εN/4, we have (1−1/e)pt≥Dε³N/32=128N. This makes the failure bound per choice at most exp(−45N), enough to sum over fewer than 2^(20+3N) choices with total less than 1/8. Deleted successes use distinct X points, hence at most N are lost.

For the short cycles, take all four points of each of the r≤6 block occurrences in a witness of overlapping cycles. Their full incidence graph is connected and has cycle rank at least two, so k≤3r−1 distinct points occur. There are fewer than 2^80 matching identifiers, including all thin matchings. Give each occurrence an ordered slot in the witness and an identifier. Partition its 4r class slots together with the others into k distinct points in at most 24^24<2^120 ways. An identifier fixes each class, so there are at most N^k assignments of actual points. Distinct occurrences from the same matching must be compatible and distinct, or their contribution is zero. The probability of the specified occurrences is at most (2/N)^(3r), using N−5≥N/2. Summing over r gives a bound less than 2^621/N<1/8. Counting all labelings of the blocks already covers every witness, without needing to mark a pair of cycles. This proves simultaneous existence. In particular no independence between the short-cycle event and the subset events is assumed. Short cycles cannot contain only thin blocks. Deleting one thick block on each such cycle removes at most one block through any given point.

## Deterministic checks

The positive differences of the two template types are disjoint and cannot equal any negative difference modulo 41. Every group excludes at most thirteen choices for a fourth group, counting itself. There are enough groups even for three distinct original groups. Every thick block meets each template union in at most two classes.

The heavy-class argument applies to any cap of size at least 6N. Choosing classes from three heavy groups forces the same template by uniqueness for a pair. If X lies outside its union, then X and designated classes from B,C form a forbidden triple even if X is an undesignated class of B or C. In the notation of the manuscript, h≤|W outside U|≤Ls allows application of the small-set property. It forces X to be empty in W. Hence the claimed exact maximum holds. The connectivity argument works as written. In the first step take a nonempty maximizing class in the component. Then |H|≤2s, and for the second step any two distinct groups admit a third forming no template with them.

The deletion formulas follow from trimming the retained spokes into a cap. After deleting an ordinary point, each reduced block costs at least one, with sufficient surcharge if all three points are retained. Every partial matching extends to one specified in the text. The cap choices realize the optimum for the full matching, including the spoke to its leftover endpoint. If that endpoint is also in A, the selected pair of the thin block already avoids it or another thin block can avoid it freely. Deleting a subset of the paid matching gives equality for every partial matching. This verifies the residual optimum used for the bridge proof.

For the transfer, the absence of incidence 4- and 6-cycles gives edge-disjoint copies and unique ownership of all triangles. These facts persist under deletions. At each vertex the score splits over copies since both matching membership and residual costs split. Isolates have score zero. Removing them where needed gives the equivalence of the two universal statements.

For the connected incidence graph, a first cancellation of opposite b letters in the substituted word would require a run of a letters of total exponent divisible by ten and length at most eight. The run must be empty since it is reduced and of exponent zero. Its neighboring b letters would then come from inverse labels. Omitting identity labels in an alternating cycle word cannot create inverse neighbors because the newly adjacent signs agree. The finite radius covers every substituted test. Labels 1,2,3 connect all copies since two-step walks implement the generators and their inverses.

The bridge classification is complete. The prescribed four-step path for each bridge excludes every other simple path of length at most four between its ends. Two bridges made at distinct points give a simple six-step path between the other two endpoints, since any further repetition would make two copies share two points. An old side would close a cycle of length at most eight. Three bridges made at three distinct points force a six-cycle. Thus all new triangles belong to the listed complete five-sets and the old components join through shared spokes. All edges have the required multiplicity.

The price 2m for apex-only triangles is independent of old triangles and other bridge sets. Choosing opposite bridge edges leaves only pages incident to the spokes of roles 1 or 2. Each copy is asked for just these two spokes. The exceptional groups consist of P and P−1, P−3, P−4, P−9. The count 20N+1 includes the apex copy. A matching must be split by the type of triangle through the pivot, since its opposite edge can be old even for a new triangle. The text does this correctly. The residual bound survives further deletions. The worst score is bounded above by −76N+20+40N+2=−36N+22, which is strictly negative.

The partial fan in the last section removes four base edges and two spokes. The only two remaining edges of the thin block meet the point whose spoke was removed together with that of the pivot. Consequently the other block costs are unchanged for retained sets avoiding those two points, and the deleted block imposes no extra cap constraint. In the strengthened graph the independent apex-only lower bound remains sufficient for this partial fan to pass. This limits the scope of the negative full-link result as stated.

No external resources or formal proof tools were used.
