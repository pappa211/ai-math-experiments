# The proposed even two-matching connectivity bound fails over characteristic three

TUZA-29 ordinary argument, 14 December 2026. This disproves a homological sufficient condition over one characteristic. It gives no violation of the rainbow matching statement and no Tuza counterexample.

For a finite simple graph G write M(G) for the complex of subgraphs of maximum degree two with no odd cycle. For a field k write η for the least i+1 with nonzero reduced homology in degree i over k. Write Match(Y) for the ordinary matching complex of a graph Y, and vc for ordinary vertex cover.

## An exact transformation

Let Y have an even number n=2r of vertices. Pair its vertices arbitrarily. At each pair u,v add a path of length three u,a,b,v using new vertices a,b. Add one new leaf at each of a,b. All added vertices across these paths and leaves are distinct. Retain all edges of Y. Let G be the resulting graph. If Y is triangle-free so is G, even when paired vertices are adjacent in Y.

The 2r pendant edges form a matching with endpoints outside Y, so
    vc(G)=2r+vc(Y)
by buying all a,b together with an optimal cover of Y.

Let F be the 3r path edges. The subcomplex K of M(G) formed by faces missing at least one edge of F is acyclic. Indeed filter its chains by the number of nonpendant edges present, as in fractional.md. For each fixed nonpendant subset missing a path edge, at least one of a,b at an end of a missing edge has degree at most one in this subset. Its pendant edge can be added freely to any compatible subset of the pendant edges. The resulting complex is a cone, proving acyclicity.

In the relative chains modulo K, each face includes F. It uses no pendant edge and its remaining edges form a matching in Y. Conversely any such matching is allowed. The additional cycles alternate edges of that matching with paths of length three, so have even length. Deleting a path edge vanishes modulo K. Thus the relative chains are the augmented chains of Match(Y) shifted up by 3r, up to the conventional boundary sign. The relative long exact sequence gives
    H̃_i(M(G)) ≅ H̃_{i−3r}(Match(Y))
over any field. Consequently a universal η(M(G))≥vc(G) on triangle-free graphs would imply
    η(Match(Y)) ≥ n/2 − α(Y)
for all triangle-free Y of even order.

## Nonzero classes in characteristic three

Let m≥2 be even. Let B be triangle-free on m vertices with α(B)<m/6. Such graphs exist for arbitrarily large m. For example on 2N vertices include edges independently with probability N^(−3/4). The expected number of triangles is O(N^(3/4)), and the probability of an independent set of size ceil(N/8) is at most
    2^(2N) exp(−N^(−3/4) binom(ceil(N/8),2)),
which tends to zero. Choose a realization with fewer than N/2 triangles and no such independent set, remove one vertex from each remaining triangle successively and, if needed, one more for even order. The surviving order m≥3N/2−1 and independence number have the desired relation.

Take Y to be the Cartesian product of B and a path on three vertices. It consists of three copies of B, connected by m disjoint three-vertex paths across corresponding positions. It is triangle-free and α(Y)≤3α(B)<m/2. In particular n=3m=2r.

In the ordinary matching complex of Y, take the join product z of the m zero-cycles given by the differences of the two edges of each of these three-vertex paths. It has degree m−1. Under inclusion into the matching complex of the complete graph on 3m+1 points (one unused extra point), it is the cycle γ_{3m} of [Jakob Jonsson, Exact Sequences for the Homology of the Matching Complex, §4.1, formula (4) and Theorem 4.2](https://arxiv.org/pdf/1203.5641#page=13). There the integral reduced homology in degree m−1 is cyclic of order three by Bouc's theorem, and the permutations of this cycle generate it by the paragraph just before Theorem 4.2. Thus this particular cycle generates it too, since all the permutations are automorphisms. Its reduction modulo three is nonzero. Indeed, if the reduced cycle bounded, lifting a bounding chain integrally would express the integral cycle as a boundary plus three times an integral cycle, impossible. The class of z in Match(Y) is therefore nonzero over the field with three elements.

The transformation gives
    η(M(G)) ≤ 3r+m < 2r+3m−α(Y)=vc(G).
The excess of vc over this upper bound is m/2−α(Y), unbounded by the construction. The same conclusion holds over fields of characteristic three by scalar extension.

The use of a characteristic-three class in the larger matching complex matters. It does not certify nonvanishing over characteristic two or zero. The graph has leaves, and the proof says nothing about a bound restricted to projected color systems with extra constraints or the use of a different field.
