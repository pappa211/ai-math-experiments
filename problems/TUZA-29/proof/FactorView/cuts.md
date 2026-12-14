# Paying for a cut by a packing across it

Ordinary argument, 14 December 2026. This is a sufficient test for Tuza. The obstruction below concerns arbitrary families of triples, leaving the graph case open.

Let F be a finite family of triples, with unordered pairs as resources. For a cut X of its points let L consist of the split triples. Each has two crossing pairs and one internal base. Equivalently regard L as a graph on crossing pairs, with each split triple joining its crossing pairs and taking its internal pair as a color. Each color class is a matching. A packing of L is a rainbow matching, a cover of L can use both vertices and colors. Write B(M) for colors in a rainbow matching M. Define

    d_F(X) = min_M [τ(L−B(M)) − |M|],

where deleting colors deletes all edges of those colors. Equivalently this is the minimum of |C|−2|M| over covers C of L which buy every color in M.

If L is nonempty and d_F(X)≤0, first buy all |M| bases of a witnessing M. Then cover the rest of L by at most |M| more purchases. Apply induction to the two internal families after deleting the bought bases. Neither internal packing can conflict with M because their available pairs are internal and exclude its bases. Thus the criterion is sufficient. For a graph instance the internal problems are genuine subgraphs. A single-point cut gives exactly a matching M in that point's link with ordinary vertex cover number of the link minus M at most |M|. Indeed each color is then unique and can be replaced by one of its endpoints.

## No such cut in some arbitrary triple families

Fix m≥1600 and consider a cone with apex and 2m+1 leaves, consisting of all triples containing the apex. For a cut, write a for the number of leaves on the apex side and b=2m+1−a. Its projected graph has a clique on the b opposite spokes with distinct colors. In addition, for each of the a same-side spokes there is a matching of edges all of this color, one pendant edge at each of the b clique vertices, with all pendant endpoints distinct. A packing uses t pendant edges and r clique edges, with t≤a and t+2r≤b.

After its colors are deleted the clique is missing only a matching. Its ordinary vertex cover number is at least b−2, and at least b−1 if r=0. Clique colors are singletons. When t<a, the residual cost is at least the minimum of b and one more than this vertex-cover number. Indeed a residual cover omitting any one spoke must also buy at least one surviving pendant endpoint or pendant color, none of which can pay for an edge of the clique. It follows that

* if a>b then d≥0. In fact if r=0 then t<a, so the residual costs at least b. If r≥1 it costs at least b−1 and t+r≤b−1.
* if a<b then d≥ceil((b−a)/2)−2 by the residual clique bound and t+r≤(b+a)/2.

Truncate this to a score Z equal to +1 when b≥m+3, −1 when b=m+1, and 0 otherwise. Then d≥Z in every case.

## Uniformly positive score across all cuts

Take N points and write K=2m+2. Sample ⌈N^(6/5)⌉ independent ordered K-tuples of distinct points uniformly, the first point the apex of that cone. For a fixed cut with smaller side of size s and p=s/N≤1/2, the expected Z per trial is at least p/5 when N is sufficiently large depending only on m.

To verify this first sample with replacement. The positive event includes an apex in the smaller class followed by at least m+3 points in the larger class. Its probability is at least p(1/2−3/√(m+1)), by examining just the first 2m leaves, since the largest fair binomial atom on 2m draws is at most 1/√(m+1). This last bound follows by multiplying 1−1/(2j) for 1≤j≤m and using the logarithmic bound on the product. A negative event requires a split m+1 against m+1. Its probability is

    binom(2m+2,m+1)[p(1−p)]^(m+1) ≤ 4p/√(m+2).

Use p(1−p)≤1/4 for m factors. This gives a net expectation greater than 0.32p. Conditioning on distinct draws changes the expectation by O_m(p/N). Indeed a collision has probability O_m(1/N), and its intersection with any draw in the smaller class has probability O_m(p/N), by the union bound over the collision pair and the small-class position. A nonzero score requires at least one draw in the smaller class.

Moreover E Z²≤Kp. Since |Z|≤1, taking λ=1/(10K) gives E exp(−λZ)≤1−λp/5+λ²Kp≤1−λp/10. Markov's inequality bounds the probability that the total score of the sampled cones is at most s by

    exp(λs−λsN^(1/5)/10).

Summing over s from 1 to floor(N/2) and at most N^s choices of the smaller side shows that with probability tending to one every nontrivial cut has score greater than s.

Finally, call a pair of cones bad if their point sets intersect in two or more points. The probability of any three cones with the first in two bad pairs is O_m(N^(18/5−4))=o(1), by conditioning on the first. The probability of two bad pairs on four distinct cones with some common point between the two unions is O_m(N^(24/5−5))=o(1), by conditioning first on one bad pair and then on which of the two other cones meets its union. Thus one may take a sample with all the score inequalities and with the point unions of distinct bad pairs disjoint. Discard one cone of each bad pair. At most s discarded cones meet the smaller class, so every nontrivial cut still has positive total score.

In the remaining family all pair resource sets of cones are disjoint. Packings and covers, including the prescribed purchases in d, separate over the cones. Thus d_F(X)>0 for every nontrivial cut. On the other hand the family obeys τ=2ν by additivity, as a cone has packing m and cost 2m. Indeed a cover omitting j spokes must buy the binomial(j,2) bases on their leaves, and these purchases suffice. The family is also member-critical since deleting one triple lets the cover omit the corresponding two spokes. This is not asserted to be the full triangle family on its shadow. The structure of the cone relies on omitting all triples of leaves, and the obstruction uses pair-disjoint components.

## Open

The same cut criterion for full graph triangle families is unresolved. A failure on a prescribed cut alone or a test that requires all crossing pairs to be purchased would not refute it.
