# Mixed packings, critical partitions and moving a missing purchase

Ordinary draft. These reductions do not prove the mixed packing assertion.

Let C be a minimum triangle cover, U its complement, q=|C|. For an edge set D write τ(D) for the cost on the graph with just those edges and a(D)=|D|−τ(D), its maximum number of edges in a triangle-free subgraph. For every D⊆C one has τ(U∪D)=|D| by restoring the other purchases. A triangle using both types is mixed. It is private if it uses one C edge and neutral if it uses two. A red triangle is contained in C.

## Partition form

Let r(B) be the maximum number of disjoint mixed triangles using only B⊆C among the purchases, with disjointness referring to graph edges. Write R(M)=C∩E(M) for the purchases used by a mixed packing M, p(M) for its number of private members. Define

    Φ(C) = max_M (2|M|+τ(C∖R(M))).

The question is whether Φ(C)≥q. Two exact forms are

    Φ(C) = max_{B⊆C} (2r(B)+τ(C∖B)),
    q−Φ(C) = min_M (a(C∖R(M))−p(M)).

In the partition form take B=R(M) in one direction and use monotonicity of τ for a maximum mixed packing in U∪B in the other. The second form follows since |R(M)|=2|M|−p(M). In particular the target for a single M is precisely that every triangle-free set Y⊆C has |Y∖R(M)|≤p(M). A mixed packing of size at least |Y|/2 using only U∪Y would meet the test for that particular Y. The tests must be met simultaneously.

The minimum-cover premise itself has a useful exact form. For **every** triangle-free Y⊆C, any set of U edges hitting every mixed triangle in U∪Y has size at least |Y|. Indeed one can replace Y by the set. Conversely an improving cover would omit some triangle-free subset Y of C and could not cover those mixed triangles cheaply enough. Projecting the private triangles to pairs in U and the neutral ones to singletons on U gives a graph vertex-cover problem with compulsory vertices. This observation only concerns covering, since projection forgets the collisions on C edges.

## Exact transfers

Suppose the mixed assertion fails for this C but holds for the inherited cover after deleting any one purchase. Then Φ(C)=q−1. Indeed any solution after deletion of c has value at least q−1 when lifted by monotonicity, and q is impossible. In a maximizing partition B,D=C∖B, for any X⊆D one has

    2(r(B∪X)−r(B)) ≤ τ(D)−τ(D∖X) ≤ |X|.

In particular adding any one withheld purchase leaves the mixed rank unchanged. For each c∈C there exists a maximizing B containing c with r(B∖{c})=r(B), by adjoining c to the used label set of a solution after its deletion.

Call a set X⊆D jointly mandatory if every maximum-size triangle-free set of D loses |X| in the following stronger numerical sense,

    a(D∖X)=a(D)−|X|,    equivalently τ(D∖X)=τ(D).

For clarity, mere simultaneous membership in all largest triangle-free sets need not be used in place of this equality. A singleton satisfies the equality exactly when it belongs to every such maximum.

For every c there is an optimal M with c∈D=C∖R(M) jointly mandatory as a singleton, by the same deletion argument. More generally let X⊆D be jointly mandatory and freeze H=D∖X. Then **every** mixed packing of cardinality |M| using only U∪(C∖H) is optimal, no larger such packing exists, and every purchase outside H which it leaves unused is jointly mandatory as part of the whole unused set outside H. This follows because the residual always contains H and τ(H)=τ(D). An increase of the residual cost or of the packing size is impossible by optimality.

Thus one may replace any t members of M by t mutually compatible mixed triangles avoiding the surviving members and using no new purchases beyond X. All freed purchases not immediately reused move into the jointly mandatory set. In particular a private triangle through a marked missing purchase meeting only one packed member on U allows a real exchange exposing all purchases of that packed member. There is no inference that an arbitrary missing purchase has such an exchange.

## Additional ordinary strict-failure information

Assume now an ordinary edge-minimal strict failure with packing number k and the mixed assertion on the inherited covers of its one-purchase deletions. Then q=2k+1 and Φ(C)=2k. In every maximizing partition B,D,

    τ(D)=2ν(D),       ν(U∪B)=r(B),       r(B)+ν(D)=k.

Indeed a mixed packing of r(B) extends by an optimum packing from D, which obeys the smaller-graph bound as D⊆C is proper. This forces tightness and equality of the sum. Any larger ordinary packing in U∪B would also extend by the same D packing. In particular each frozen H in the transfer above is tight of the same rank as D, and applies to all the maximum mixed packings in U∪(C∖H).

This paragraph requires the mixed hypothesis on the inherited covers. Ordinary edge minimality alone gives no such hypothesis.

## A tempting intermediate step is false

The mixed triangles alone need not have covering cost q, even in the complete absence of neutral triangles. Take a cycle of odd length n≥5 and add adjacent apexes a,b joined to all its vertices. Buy one spoke at each rim vertex, alternating between the apexes with a single monochromatic adjacency at a. Buy the one rim edge at that adjacency. These n+1 purchases cover every triangle.

If the apex edge ab is omitted from a cover, at least n spokes are needed. Equality would require exactly one per rim vertex and no rim purchases, forcing alternation around the odd cycle. If ab is bought and r rim edges are bought, each of the n−r remaining rim edges requires a spoke at each apex and any spoke handles at most two such requirements. Thus at least n−r spokes are needed and the given cover is optimal.

Exactly one triangle is red, consisting of the special rim edge with a. Every other triangle is private and is covered by the n opposite spokes. In fact the mixed covering cost is exactly n. Omitting ab still needs n spokes. Buying ab requires at least 2(n−r)−1 residual spoke incidences and hence at least n−r spokes. The mixed packing criterion itself passes. Cone a maximum matching of the path obtained by omitting the special rim edge to a, then add the special edge coned to b, obtaining (n+1)/2 disjoint mixed triangles.

## Small probe

The local exploratory script mixed.py scanned connected graph-atlas representatives through seven vertices, skipping graphs with unsupported edges and considering just those minimum covers which contain a red triangle. The reported failures of Φ(C)≥q numbered zero. The script branches on a still uncovered triangle to list the optimum covers, and extends mixed packings until inclusion-maximal. This suffices since adding one mixed triangle increases the packing term by two and can decrease residual cost by at most two. This is a finite diagnostic using the installed atlas, without a separate audit.

## Balanced subsystems in the least mixed failure

Choose a failure of Φ(C)≥|C| of least total graph edge count, with C minimum. This is a different minimum from the ordinary strict failure in the preceding discussion. Each u∈U belongs to some other minimum cover C′. Otherwise deleting u would preserve C as an optimum and any mixed solution of the deletion would still work in G, since the induced graph on C is unchanged.

Put X=C∖C′ and K=C′∖C. These are triangle-free sets of equal positive cardinality. Every triangle in U∪X meets both of them, so is mixed with respect to both covers. Both X and K are minimum covers in this subgraph by τ(U∪X)=|X|. In particular if X≠C there is a packing of size at least |X|/2 in this subgraph by the minimal choice. The obstruction to simply appending another packing for C∖X is that the first packing may also use U edges outside K. If some X=C, C itself is triangle-free.

Here is a related endpoint count when there are no neutral triangles. For any Y⊆C, even containing red triangles, let N(Y) be the union of all U legs of private triangles on Y. Then |N(Y)|≥|Y|. At each graph vertex v and for any set S of purchases from Y incident with v, one can unbuy S and buy all U legs at v of their private triangles. A red triangle always retains the edge opposite v and neutral triangles were excluded. Thus there are at least |S| such U legs. Hall's theorem gives distinct incident U legs for the incidences of Y at v. Counting over all v gives 2|Y|≤2|N(Y)|. The legs chosen at the two ends of a purchased edge need not have a common tip. This is not a simultaneous choice of triangle witnesses.

## Why one cannot freely change the minimum-cover hypothesis

The variant asking for Φ(C)≥τ(G) for an arbitrary cover C is false. Take the complete graph on seven vertices and let U consist of a single edge x. All other edges form C. The only possible mixed triangles contain x, so at most one can be packed. For the empty packing the residual costs at most eight by putting the ends of x together in a part of a three-plus-four partition and buying all other internal edges. After one mixed triangle, put its three vertices together in the three-part. The six pairs of the four-part suffice for the residual. Thus Φ(C)≤8. Yet τ(G)=9, since a triangle-free graph on seven vertices has at most twelve edges and the balanced complete bipartite graph realizes that bound. For the upper bound on the number of edges, each edge of a triangle-free graph has endpoint degree sum at most seven. Summing and applying the sum-of-squares inequality gives at most 49/4 edges.

## A necessary loss for every nonempty mixed partial packing

In a least mixed failure as above, let W be any nonempty mixed packing and write C₀=C∖E(W). If C₀ remained minimum in G−E(W), the smaller mixed assertion would give a solution in this graph for C₀. Prepending W would work since it pays 2|W| and removes at most that many purchases. Consequently

    τ(G−E(W)) ≤ |C₀|−1 = |C|−|R(W)|−1.

In particular deletion of a private triangle costs at least two units. Deletion of a neutral triangle costs exactly three by restoration. So the three edges of any neutral triangle lie together in an optimum, which may differ from the cover C under test. In an ordinary strict edge-minimum every triangle already has the three-unit loss, hence this deduction alone is not an exclusion of that case.
