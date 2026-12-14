# Private triangles can fall short even without two-purchase triangles

TUZA-29. Ordinary proof, 14 December 2026. This is a construction for **families** of triples of points. Some triples on supported pairs must be omitted.

For arbitrarily large examples there is a minimum pair cover C of a family in which each member contains either one or three pairs of C. The one-purchase members admit **no fractional packing of size |C|/2**. Thus even allowing the three-purchase members to enforce optimality does not suffice for a half-size packing of the private members. This refutes a strengthening of the cut-only rainbow matching proposal. It leaves open the ordinary graph version, the mixed packing plus residual red cost test, and Tuza's conjecture.

The idea is to give two prices to slots in nearly complete blocks. Core labels use one high and one low slot. Extra labels can use a high slot with a free pair, or two low slots. The second option protects the cover when a competing buyer takes nearly all the high slots.

## Parameters and chosen rows

Let ε tend to zero, put β = ε^(3/2) and ρ = β/100. For each ε take n sufficiently large. All asymptotics use this order of choices. Use two blocks X_i,Y_i (i=1,2), each shore of size n. All shores are disjoint except that Y_1 and Y_2 share a set W of floor(εn) points.

* On each shore retain a graph of density 1−ρ as **core labels**. A common pair in W has one retention decision. Independently retain a graph of density β between X_1 and X_2 as **extra labels**. Their union with the core labels is C.
* In block i use all n² pairs between X_i and Y_i as **slots**. Give each slot one sign, high or low, with probability 1/2 each. Use the pairs between X_i and Y_j minus W (i≠j) as **fresh pairs**.
* For a core label use as members all triples joining it to a point of the opposite shore in its block such that the two slots have opposite signs. Include options in both blocks for a label on W.
* For an extra label x_1 x_2 use every tip in Y_i minus W with slot x_i y high, and every tip y in W with both x_1 y and x_2 y low.
* Include all triples whose three pairs lie in C. These are called red. There are no other members.

Give each high slot price 2/3, each low slot and each extra label price 1/3, and all remaining pairs price zero. Every nonred member has price one. The total price and target, divided by n², are respectively

    1 + β/3 + o(β),         |C|/(2n²) = 1 − ρ + β/2 + o(β).

The overlap loss is O(ε²) = o(β). The first value is strictly smaller. Summing prices against any packing with loads at most one gives the desired upper bound.

## Uniform estimates

Use independent decisions with the probabilities above. For a sign matrix or a graph of density p we require on all rectangles of vertex subsets S,T that the count of ordered entries in S×T differs from p |S||T| by at most ηn². For graphs this includes overlapping subsets and absent diagonal entries. Choose η as small as necessary depending on ε, in particular η = o(β^4). All individual degrees in these arrays are within ηn of their expected values. Any two distinct vertices on one shore have opposite signs at at least 0.49n points of the other shore. Every x_1,x_2 has at least εn/5 common low tips in W.

These hold simultaneously for sufficiently large n. For the rectangle bounds, a sum over independent centered entries with coefficients at most two in absolute value has tail at ηn²/2 bounded by 2 exp(−c η² n²) for an absolute c>0, using at most n² summands. Indeed each exponential moment at parameter λ of absolute value at most 1/2 is at most exp(8λ²) by the power series, and one can use λ = η/32 on either tail. This absorbs the at most 4^n choices of sets and any diagonal error. The same calculation on individual rows, differences of signs and common low tips gives exponential decay in n against polynomially many tests.

## Cover test and normalization

Suppose another cover omits F⊆C and buys K outside C. We can discard unused kinds of pairs. F contains no triangle since all red rows occur. Write F_{i,X}, F_{i,Y} for its two core graphs in block i, and K_i for the slots bought in block i. Write

    f_i = (|F_{i,X}| + |F_{i,Y}|)/n²,       k_i = |K_i|/n²,
    b = |F ∩ extra labels|/n²,              k₀ = |K ∩ fresh pairs|/n².

Here and below graph sizes count edges. A common omission on W may be counted twice, which only makes the desired inequality harder. It suffices to prove

    b ≤ k₀ + (k₁−f₁) + (k₂−f₂).                                     (1)

We show there cannot be a sequence of failures with ε tending to zero and arrays satisfying the uniform bounds with sufficiently small η and sufficiently large n. All constants below are independent of this sequence.

## A block estimate

Drop the subscript i. Denote by H and L the free high and free low slots, those outside K_i. For any edge xx′ of F_X it is forbidden to have xy∈H, x′y∈L. The same holds in the other shore and with the signs reversed.

We use a finite partition to replace the two F graphs and two free matrices by binary supports A_X,A_Y,h,l with the following properties.

1. The A graphs on the original shores are triangle-free. The h,l matrices on X×Y satisfy the same forbidden patterns with A as H,L do with F, but h and l are allowed to overlap.
2. All except o(β³)n² entries of each original graph or matrix lie in its support. On every rectangle S×T the number of original entries there is at most p times the number of supported entries there, plus o(β³)n². Use p=1−ρ for the graphs and p=1/2 for the matrices.

Here is the partition argument to specify the error and avoid any assumptions about the adversarial choices F,K. Choose a tolerance γ=β^5. Partition each shore initially into boundedly many parts of size at most γn. For the four arrays refine the parts so that the total weight |P||Q| of irregular ordered part pairs, summed over all arrays, is at most γn². Regular means that restrictions to subsets of each part of relative size at least γ change the density by at most γ. To obtain the refinement, for each irregular pair choose witnessing subsets and split all parts simultaneously along all witnesses. The sum of the squared densities weighted by |P||Q|/n², summed over the four arrays, never decreases by averaging. Each irregular pair contributes an increment at least γ^4 |P||Q|/n² by the variance formula on the witness rectangle. Since the total is at most four, at most 1+4/γ^5 rounds are required. The number of parts has a bound M(γ) independent of n since each step splits along a bounded list per part.

Make a support by taking whole regular part pairs of density at least 3γ, omitting diagonal parts for a shore graph. The omitted entries have total O(γ)n² in each array. Three complete supported part pairs forming a forbidden triangle would force an original such triangle. In one part all but at most 2γ of its fraction have at least γ fractions of neighbors in each of the other two prescribed relations. Regularity on the remaining pair puts an edge between these two neighbor sets. This applies also to triangles in either F graph. The two matrices may occupy the same part pair since the two required F endpoints of a forbidden pattern are in distinct parts. Finally sum the ambient discrepancy estimates over the intersections of an arbitrary rectangle with the retained part pairs. Take η so small that M(γ)² η ≤ γ. This proves both assertions.

Let a_X=|A_X|/n² and likewise a_Y. Put s=(|h|+|l|)/(2n²). We claim

    a_X + a_Y + s ≤ 1.                                                (2)

Two elementary facts about a triangle-free graph A on n vertices will be useful. Write nt for its maximum fractional matching size with vertex capacities one. Then 0≤t≤1/2 and

    |A|/n² ≤ t(1−t).

Indeed the dual fractional vertex cover has a half-integral optimum. By linear programming duality and truncation start with an optimum in [0,1]. Round entries below a uniform threshold in (0,1/2) to zero, those above one minus that threshold to one, and all others to 1/2. The expectation is preserved and edges remain covered. Write u,v,w for the fractions of ones, halves and zeros. Thus t=u+v/2, w≥u. Zeros only see ones. The graph on the ones and zeros has at most uw n² edges. Each zero misses at least the vertex cover number of the graph on the ones, since its neighbors form an independent set there. These missing incidences pay for every edge on the ones since their number is at most un times that same cover number. The halves contribute at most v²n²/4 internally by the triangle-free edge bound, and at most uv n² to the ones. Hence

    |A|/n² ≤ uw + uv + v²/4 = t(1−t) − v(w−u)/2.                     (3)

For completeness, a triangle-free graph with maximum degree d has an independent set of size d consisting of the neighbors of a maximum-degree vertex. The sum of degrees outside that set is at most d(n−d), giving the bound n²/4. If its deficit from n²/4 is m n², there is a bipartition with sizes n/2 ± √m n, at most m n² internal edges and at most 2m n² missing crossing edges, by the same calculation.

The second fact is that near equality |A|/n²=t(1−t)+o(1) with t tending to t_* in (0,1/2] forces A to differ by o(n²) edges from a complete bipartite graph with part fractions tending to t_*,1−t_*. For t_*=1/2 this follows from the preceding deficit estimate. Otherwise w−u=1−2t stays positive so v=o(1) by (3). The omitted incidences on the ones and zeros exceed the edges on the ones by at least (w−u)n times the vertex cover number on the ones. Thus that cover number is o(n), proving the claim.

To prove (2), on the n² cells join cells sharing y with their x endpoints adjacent in A_X, and likewise for the other axis. This graph has a fractional matching of normalized size

    t_X+(1−2t_X)t_Y.

Use a maximum fractional matching of A_X in each column, then use a maximum fractional matching of A_Y in each row scaled by the unused capacity of its x vertex. For adjacent cells v,v′ one has h(v)+l(v′)≤1 and l(v)+h(v′)≤1. Thus 1−(h+l)/2 is a fractional cover on the cells. It follows that

    1−s ≥ t_X + t_Y − 2 t_X t_Y
        = t_X(1−t_X)+t_Y(1−t_Y)+(t_X−t_Y)² ≥ a_X+a_Y,

as claimed. By the support estimates, 1−k ≤ s+o(β³) and f ≤ (1−ρ)(a_X+a_Y)+o(β³). In particular

    k−f ≥ ρ k − o(β³).                                               (4)

## Small purchases

In fact for every block

    k−f ≥ ρ k / 20.                                                   (5)

By (4) only k ≤ ρ/10000 needs checking. Call a vertex heavy if it has at least n/5 bought slots. Every F edge has a heavy endpoint by the 0.49n opposite-sign bound. The number t of heavy vertices is at most 10kn. Each heavy vertex has bought degree exceeding its F degree by at least ρn/4. This is immediate when the F degree is less than n/6. Otherwise if the vertex has at least ρn/4 free slots, one sign occurs freely on a set of size at least ρn/8. On the rectangle of those tips against the F neighbors all opposite signs must be bought. Discrepancy gives more than ρn²/10000 purchases, impossible. The ambient core degree is at most (1−ρ/2)n, proving the degree difference. Summing over heavy vertices only double-counts at most t² bought slots. Hence

    (k−f)n² ≥ tρn/4−t² ≥ tρn/5.

If f≥k/2 then t≥kn/2 since every F edge touches a heavy vertex. If f<k/2 the result is immediate.

Put k'=k₁+k₂. We next exclude a sequence failing (1) with k' tending to zero. The extra graph has maximum degree at most 2βn. Extra edges touching an endpoint with at least n/5 bought fresh pairs total at most 10β k₀ n². Every remaining omitted extra edge has **both** endpoints heavy in their respective blocks. Indeed each endpoint has at least 0.45n high slots outside W. All its free high choices require bought fresh pairs at the other endpoint. Let T_i be the heavy sets in X_i and t_i=|T_i|/n. Then t₁+t₂≤5k'. Discrepancy bounds the normalized count of these remaining edges by β t₁t₂+η. If k'≥β² this is o(ρ k') since k' tends to zero. If 0<k'<β² even the bound t₁t₂ suffices. For k'=0 there are none. This and (5) prove (1) in this regime.

## Nearly tight blocks

Pass to a subsequence of alleged failures with k' bounded away from zero. By (5) and b≤2β, one has k₀=O(β), k_i−f_i=O(β) in each block, and b≥cβ for some fixed c>0. Moreover **a positive fraction of X_i has free high degree o(n)** in each block. Indeed set θ=√ε. Extra edges touching an endpoint with at least θn bought fresh pairs have normalized count at most 2β k₀/θ=o(β). Every other omitted extra edge has at most (θ+ε)n free high choices at either endpoint since its high choices outside W force fresh purchases at the other endpoint. Use the maximum degree 2βn to get the positive fraction.

In either block the high degree property forces k bounded away from zero. By (2), (4) and the estimates giving (4), near equality holds throughout the chain proving (2), with

    1−k = s+o(1),       f = a_X+a_Y+o(1).

On any sequence of rectangles the original free high count divided by n² equals half the normalized h count up to o(1), and similarly for low. The one-sided support estimates give this because the total errors sum to o(1) and the complement of a rectangle is a union of at most two rectangles. In particular on a positive fraction of X the normalized h count over those rows is o(1).

Passing to a further subsequence, t_X and t_Y have a common limit t∈(0,1/2]. It is positive since f is bounded below. By the near equality statement after (3), both supports differ by o(n²) edges from complete bipartite graphs with part fractions tending to t and 1−t. Index these parts by 1 and 2, respectively. Let z_{ij} be the limiting average of (h+l)/2 on the corresponding X by Y rectangles, taking convergent subsequences. Adjacent rectangles, differing in just one index, have averages summing to at most one, by averaging the inequalities on cells across the almost complete graph in that axis. Their weighted total s tends to 1−2t(1−t).

If t<1/2, the diagonal rectangles have total mass p=t²+(1−t)², strictly greater than the other mass 1−p. Each diagonal average is at most one minus the larger off-diagonal average. Therefore attaining p forces both diagonal averages equal to one, both off-diagonal averages zero. This contradicts the shortage of h in a positive fraction of rows, since every row part has a positive-size diagonal rectangle.

Thus t=1/2. All four adjacent-sum inequalities are tight in the limit since the four masses are equal and s tends to 1/2. For adjacent cells this means the deficits of both oriented inequalities h(v)+l(v′)≤1 and l(v)+h(v′)≤1 have mean o(1), disregarding the o(1) fraction of missing adjacencies. This holds also after restricting the relevant X part to any subset of positive limiting fraction. In some X part i a positive fraction of rows has average h tending to zero, across each Y part. Comparing across the X axis forces l to have average tending to one in both rectangles in the other X part. Comparing back across X forces h to have average tending to zero throughout part i. Comparing across the Y axis in the other X part forces h to have average tending to zero there too. In summary for each block

    |H|/n²=o(1),       |K_i ∩ low|/n²=o(1),       f=1/2+o(1).         (6)

## Enlarging the precision on low slots

An o(1) loss does not suffice since W has shrinking relative size. In one block put

    M=|H|/n²,     D=|K_i ∩ low|/n²,      m=1/2−f ≥ 0.

These tend to zero. Since k−f=O(β), we have D+m=M+O(β). We prove M=O(β).

In each shore take the bipartition of its **actual** F graph given by the triangle-free deficit estimate following (3). The parts have sizes n/2+o(n) and there are at most 2mn² missing crossing edges per shore. At most 80mn vertices per shore miss n/20 or more neighbors in the opposite part of that shore, accounting for both endpoints of each missing edge. By discrepancy, apart from o(β)n exceptional tips in the other shore, each part has at least n/5 low slots to that tip. Indeed the set of exceptional tips for a part gives a discrepancy proportional to its size times n.

Consider a free high slot xy. If x has fewer than n/20 missing crossing neighbors in F_X and y is nonexceptional for those parts, y has at least n/8 bought low slots. These are forced by the F_X neighbors of x. The same rule applies interchanging shores.

Fix λ=10^(−5). Call a vertex large if it has at least λn free high slots and let r n be the number of large vertices across both shores, with r=o(1) by (6). All but o(β)n large vertices have at least n/8 bought low slots. For a large x nonexceptional for the F_Y parts, choose a free high tip y with fewer than n/20 missing crossing neighbors in F_Y. Such a y exists since m=o(1). The reverse test forces those purchases at x. Interchange shores for the other case.

Every large vertex has F degree at most n/100 for sufficiently small ε. Otherwise consider the rectangle formed by its free high tips and its F neighbors. All low entries on that rectangle must be bought, contradicting D=o(1) by discrepancy. Deleting all large vertices in the two F graphs and applying the triangle-free bound to each gives

    m ≥ (1/2−1/100)r−O(r²),         D ≥ r/8−O(r²)−o(β).

For the second inequality sum the bought low degrees, discounting possible double counting. The normalized number of high slots touching large vertices is at most (1/2+o(1))r by the individual sign degrees. Each remaining free high slot xy has either x among the at most 80mn vertices with many missing crossing neighbors, or y exceptional, or y of bought low degree at least n/8. These sets contain at most (80m+8D+o(β))n vertices in total. Each endpoint under consideration has free high degree below λn. Consequently

    M ≤ (1/2+o(1))r + λ(80m+8D) + o(β) ≤ 0.9(m+D) + o(β).

This proves M=O(β) and D=O(β).

## Extra labels cannot be omitted in sufficient numbers

Any omitted extra edge has at least εn/5 common low tips in W. For each such tip one of its two low slots must be bought. Thus some endpoint has at least εn/10 bought low slots. By D=O(β) there are O(β/ε)n such endpoints overall, giving b=O(β²/ε)=o(β) by the degree bound on the extra graph. This contradicts b≥cβ and proves (1). Therefore C is minimum as claimed.

## Consequence for the proposed reduction

For every triangle-free X⊆C, every set of unbought pairs hitting the private rows on X has size at least |X| by replacing X in C. For a bipartite X, project those rows to pairs of unbought resources. This projection is bipartite, split by whether a resource crosses a point cut containing X. Consequently its ordinary matching number is at least |X| by König's theorem. The example satisfies all these tests but there is no rainbow matching of half the colors, even fractionally. The pure lemma assumes the cover test for **all** X, which cannot be inferred here. The example uses no neutral rows and all red rows on C. The estimate does not charge any price for covering red members. Nothing here obstructs using red members in an actual packing.

### A refinement passing the mixed plus residual cost test

Take even n and in each X shore partition all pairs into n−1 perfect matchings assigned to distinct Y tips. Use cyclic translates on n−1 points of the matching pairing opposite residues and pairing zero to an extra point. In each assigned matching give the two slots of each pair opposite signs in an independent fair order. This preserves the uniform estimates. Rectangle counts are still sums of independent terms with bounded coefficients, and each pair on X has independent opposite-sign tests across columns with at most one forced success. For two columns condition on the first and count disagreements using independent bounded terms from the second. Common low tips across blocks are unchanged in distribution. Packing all retained X pairs at their assigned tips now gives (1−o(1))n² private members in total. Even one Y shore retains its entire core graph, with red cost at least (1/4−o(1))n² by the triangle-free bound. Thus twice the packing size plus the residual red cost exceeds |C|.
