# A maximal set of realizable purchases can fall almost a factor three short

TUZA-29 ordinary argument, 14 December 2026. This is an obstruction to a proof method. It is not a counterexample to Tuza or to the existence of a suitable choice of two packings.

For a minimum edge cover C of the triangles of a graph G, call X⊆C realizable if one can choose a packing of |X| triangles each assigned a different label of X on that triangle. A sufficient way to prove Tuza would be to show that for a well-chosen C every inclusion-maximal realizable subset has size at least |C|/2.

**Theorem.** For any ε>0 and positive integer d, there is a finite simple graph G, with no four-clique and every edge in at least d triangles, with the following properties for a positive integer p.

* For **every** minimum triangle cover C, some X⊆C of size p is realizable. Every realization of that X is a maximal packing. Even in a fractional packing of triangles with distinguished assignments, representing every label of X with unit mass leaves no room for additional packing mass.
* τ(G)>(3−ε)p. The graphs satisfy Tuza. For one particular optimum the purchases actually have simultaneous representatives whose intersection graph is a forest, so they can be divided into two packings.

By a fractional packing with assignments we mean nonnegative masses indexed by a triangle and one of its labels, allowing also an unlabelled portion. The sum of all masses incident to any fixed graph edge is at most one. A unit demand must be assigned to that label, not merely incident to it.

The point of this example is to separate arbitrary maximal subsets, even when their representatives can be changed globally, from the need to find one large packing. The earlier obstruction in B/local was to bounded exchanges of triangles. We use the same device for realizing prescribed local graphs without unintended triangles. A new set of terminal blocks forces the label obstruction simultaneously for all minimum covers.

## An auxiliary graph and a relation

Fix 0<δ<min(1/8,ε/12). We use arbitrarily large n and r=ceil(δn). There is a triangle-free graph D on n points, with independence number α≤δn, and a relation J between those points and r indices, such that

1. the points related to any single index are independent in D,
2. every nonempty independent set I of D has strictly more than |I| neighbors in J.

To see this let each point choose four indices independently with replacement. For fixed s, the probability that any s points have at most s neighbors is at most

    binom(n,s) binom(r,s) (s/r)^(4s)
      ≤ [ (e²/δ)(s/r)² ]^s                   (1≤s≤r).

For a sufficiently small constant 0<γ<δ, the sum up to γn is o(1), by splitting at √n and making the bracket uniformly less than 1/2. Independently take D₀ with edge probability n^(−3/4). Expected triangle count is O(n^(3/4)) and expected edge count between pairs sharing an index is O(n^(1/4)), by the bound 16/r for a common index. With probability tending to one every subset of ceiling(γn) points spans more than n edges. For instance, in a fixed such set the probability of at most n edges is at most exp(n−(1−1/e) binom(ceil(γn),2)n^(−3/4)) by the exponential moment, which beats the 2^n possible sets. With positive probability all requirements coexist and the sum of both unwanted counts is less than n. Delete all edges joining points with a common index and one edge per remaining triangle. Then α<ceil(γn), hence α≤γn, and (1) supplies the strict expansion.

## Realizing the blocks

Take an incidence graph of girth greater than twelve covering the complete bipartite graph with parts of sizes 3,n. The vertices above the part of size three are called points of types A,B,C, each with n incident regular blocks. A regular block has one point a,b,c of each type. Such a finite cover exists by the binary edge-coordinate construction in review/Local/statement-first.md. To recall it, above each vertex use all binary vectors indexed by the edges, and crossing an edge toggles its coordinate. A cycle no longer than the old girth would project to a cyclically nonbacktracking walk, hence to a shortest cycle of that length, unable to close in the lifted coordinates. Iterate. Each type has the same number m of points by counting regular blocks, of which there are mn.

At each type A point a, add 2r terminal blocks each consisting of a and two completely new points b,c. Pair these blocks by the r indices. These pendant additions do not affect the girth. In every block put a red triangle abc, distinguishing its three red edges

    X = ab,     P = ac,     Q = bc.

Use these letters with subscripts to specify individual edges. Different blocks have disjoint edge sets. At any point we can prescribe a graph on its red spokes, and implement a pair of those spokes by adding the edge between their opposite ends, called a chord. All pairs used below are from different blocks.

* At each regular point of type B put D on its n regular Q spokes, and at each regular point of type C put D on its regular P spokes.
* At each A point index its n regular blocks by the points of D. Put D on the regular X spokes. For a related pair (i,j) of J join the regular X of i to **each** of the two terminal P spokes in index j. Also join the two terminal X spokes in each index j. These are all the added pairs. In particular the two terminal X spokes of a pair are linked to each other, whereas the spokes linked to the regular X are the terminal P spokes.

At each center no two prescribed pairs use the same two blocks. The prescribed graph on spokes there has no triangle. For a terminal P its regular neighbors are independent by property 1 of J. Terminal X pairs form a separate matching.

The only triangles of the resulting graph F are the red blocks and the chord triangles at their prescribed centers. Indeed red edges correspond to length-two paths and chords to length-four paths in the point-block incidence graph. Girth ensures uniqueness, so no edge is duplicated. For any graph triangle the three paths together use at most twelve edges and are therefore in a tree. The arm lengths from their median for distances 2,2,2 give one red block. Distances 2,2,4 force the prescribed center and two spokes. Distances 2,4,4 give arm lengths 1,1,3, so two chords would join the same pair of blocks at a single center. Distances 4,4,4 give arm lengths 2,2,2 and a triangle on the prescribed spokes at some center. This proves the classification. Each chord occurs only once, so a four-clique could only use red edges, impossible since a red edge has just one all-red triangle. Every edge occurs in at least one triangle.

## All optimum covers

A chord can be replaced in any cover by either of its two red spokes. It suffices for computing cost to consider red covers. Their complements among the red edges are sets U of unpaid spokes satisfying two conditions. No prescribed pair is unpaid at both ends, and no block has all three edges unpaid.

The regular P and Q contribute at most 2mα to |U| by the separate graphs D. At each A point let I be the set of unpaid regular X edges. They form an independent set of D. Each terminal block contributes at most two unpaid edges. For every j neighboring I, both terminal P spokes of j must be paid, and at least one of its terminal X pair must be paid. Thus this pair of blocks contributes at most three unpaid edges, losing at least one. Consequently the combined contribution of its 2r terminal blocks and all regular X spokes at a is at most

    4r + |I| − |N_J(I)| ≤ 4r,

strictly if I is nonempty. All bounds are attained simultaneously by taking the terminal P,Q unpaid, all X paid, and choosing maximum independent sets on the regular P and Q separately. Thus

    p₀ = m(n+2r),          τ(F) = 3p₀ − m(4r+2α).

In every optimum red cover **all regular X** must be paid and each terminal block must have exactly one purchase. Both conclusions apply to any optimum, even one using chords. Indeed if a particular regular X were unpaid, replace each chosen chord by a red endpoint different from that X. This gives a red cover of at most the original cost still missing X. Also each terminal block must already have a purchase on its red triangle. Replacing all chords cannot eliminate any red purchase, so the bound one applies. In fact no chosen chord meets a terminal spoke, since one can replace it by that spoke, and it cannot already be paid by minimality.

## Every realization is trapped

Take the label set consisting of all regular X plus the single purchase on each terminal block. Its size is p₀. It is realizable by the red triangles. A terminal Q has only that triangle, and a terminal P has alternatives only with a regular X, which must already use its own unit of capacity. A terminal X has as its only alternative the chord page involving its mate's X. But that mate's X must be used either as its own label or by its forced terminal P or Q triangle. Thus all terminal triangles must be used in every realization. Now a regular X can use neither another regular X nor a terminal P as an additional side. Therefore every representative is red, exhausting all red sides.

Here and below the argument applies unchanged to fractional assignments. Any resource with its own unit label demand can have no positive mass assigned to a different label or left unlabelled on that resource. This is why a chord triangle on two selected labels is unavailable.

## Arbitrary minimum multiplicity and all minimum covers after expansion

Replace each point of F by d independent copies, using all edges between two corresponding groups when the original edge is present. Call the resulting simple graph G. Projection preserves cliques, so G is four-clique-free and every edge now has at least d triangles. Selecting one copy independently and uniformly at each original point restricts every cover to a cover of F with expected size the original cost divided by d². Conversely buying whole fibers over a cover works. Thus τ(G)=d²τ(F), and **every** such section of an optimum cover is optimum in F. In particular all edges over regular X are in every optimum. In each expanded terminal block every individual triangle has exactly one paid edge. There are d³ such triangles and each red edge there occurs in d of them, so exactly d² purchases lie in the block.

Take as labels all edges over the regular X together with all purchases on expanded terminal blocks. Put p=d²p₀. Use in every block the d² red triangles with copy indices summing to zero modulo d. These partition the red sides, have one selected label per triangle, and give a realization.

The independent review gives a short way to check that terminal X edges cannot become available through mixing different copies. In a terminal block let h be the number of its paid X edges. The other d²−h labels are P or Q and must use red triangles. Their required mass uses d²−h units of X capacity in that block. The h purchased X edges have their own unit demands, so this saturates every unpaid X edge. The same argument works over the reals.

Paid terminal X edges are saturated by their own demands. Thus no terminal X label can use a chord page involving any X of the other block. Every terminal's d² labels are realized on red triangles, exhausting all its sides. All regular X labels are now also forced to use red triangles, exhausting all remaining red sides. Every triangle contains a red side, so no further mass can fit. In particular no larger realizable subset of the optimum contains this label set.

As α≤δn and r≤δn+1 we have (4r+2α)/(n+2r)≤6δ+4/n<ε for sufficiently large n. This proves the claimed ratio.

## Checking the other direction

For the particular optimum red cover above, the representatives can be chosen to induce a forest. At each A point consider the graph of the prescribed pairs of its spokes, with the additional pair X,P of each terminal triangle. Its minimum vertex cover has size n+2r and is given by all its X spokes. Indeed an independent set uses I regular X, at most one spoke of each terminal block, and zero from at least one block at each neighbor of I (both terminal P excluded, their two X adjacent). Its size is at most 2r. At each regular point of type B or C the prescribed D has as a minimum cover the chosen complement of a maximum independent set. Summing these vertex cover costs gives τ(F).

In any finite graph, given a minimum vertex cover S and independent complement W, order S arbitrarily before W. One may choose a distinct adjacent successor for each point of S, later in the order. For a subset T⊆S and its later neighbors N, the set (T minus N) together with (W minus N) is independent. Its size is at most |W|, giving |N|≥|T| and the assertion by Hall. The chosen edges form disjoint paths. For each of the local graphs above, select its page for each successor edge. Each chord is unique, and the terminal triangle has a Q edge used nowhere else. No spoke is used at different centers in these local graphs. The selected triangles therefore induce a forest of order τ(F), one assigned to each purchase in the chosen optimum.

Lift each selected page by all copy triples of index sum zero. Each occurrence of an original side maps bijectively to its d² copies, so the new adjacency graph has each original forest edge replaced by a matching between its two fibers, producing a forest. For instance, any cycle would project to a closed walk in an original tree with no immediate reversal. The assignment lifts as well. This gives the required forest for G, and by bipartition proves Tuza for this example.

The graph is not edge-critical. Delete one chord joining a regular X to a terminal P. The upper bound on unpaid edges weakens by at most one when I is nonempty, absorbed by the strict integer surplus in the expansion inequality. It is unchanged when I is empty. Thus the cost is unchanged in F, and by sections even removal of the entire corresponding fiber in G preserves cost. The same question for critically chosen graphs remains open here.
