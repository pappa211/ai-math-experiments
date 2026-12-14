# A maximum packing spanning the ground vertices

Throughout, F is a finite family of three-element sets, its ground set is the union of its members, and a side is a two-element subset of a member. Packings have no repeated sides. Covers use sides. Write ν and τ for their respective optimum cardinalities. Distinct members are neighbors when they share a side. Components refer to this neighbor graph.

## Proposition

Assume every side occurs in at least two members, and no component consists of the four triples of a four-element set. Let M be any maximum packing that maximizes the number of ground vertices in its union. Write k = |M|. Then either M spans the ground set, or there is a nonempty side set X and a subpacking P of M with |P| = |X| such that every member containing a side of a member of P contains a side in X.

In the second case let R consist of all members containing no side of X. Then ν(R) = k − |X|. In particular, if τ(F) ≥ 2k and τ(A) ≤ 2ν(A) for every proper subfamily A of F, only the spanning case is possible.

## Proof

For any packing N of maximum size and maximum vertex support write d_N(v) for the number of its members using v. If v is absent from N and vxy belongs to F, maximality forces xy to occur in some xyz of N. Replacing xyz by vxy is a valid swap since no other packed member uses v. It follows that d_N(z) = 1, since a larger value would make the swap increase the support. In particular the swap preserves both optimality conditions.

We claim that d_N(x), d_N(y) ≥ 2. Suppose, by symmetry, that d_N(y) = 1. Any member yzt other than xyz meets no packed member except xyz, because y and z occur nowhere else in N. There is at least one such member. The two replacements yzt and vxy must share a side, for otherwise together they would replace xyz and increase the size of N. Hence t = v. Swapping xyz for yzv now gives d_N(x) = 1 by the preceding argument. All three vertices of xyz have degree one in N. The second member on xz must likewise be xzv, by comparison with vxy. Thus all four triples on x,y,z,v are present, and every member on a side of xyz lies in this four-set. Indeed any further member would be a private replacement incompatible with the second member on a different side. The same argument applies after replacing xyz by any of the other three triples, since each such triple has all its vertices of degree one in the new packing and admits the other three as replacements. Consequently those four triples form an entire component, excluded by hypothesis. This proves the claim.

From M allow any finite sequence of the swaps just described. Every reached packing has the same set B of vertices of degree at least two, with their degrees unchanged. Each swap fixes the base xy between vertices of B, and exchanges two vertices outside B. Let D be the set of vertices absent in at least one reached packing. Thus D is disjoint from B.

For any member vxy with v in D, consider a reached packing omitting v. Its side xy is packed and x,y are in B. Swapping at xy exposes its current opposite vertex, which therefore also belongs to D. The set of packed sides entirely in B is invariant under all swaps. For each such side the identity of the opposite vertex can change only at a swap using that side as base, in which case both old and new vertices belong to D. Hence xy was already paired in M with some vertex of D. In particular no member contains two vertices of D.

Let P consist of the members of M containing a vertex of D, and let X consist of their opposite sides. The preceding paragraph proves that every member using any vertex of D contains a side in X. The packing property gives |P| = |X|, and every member meeting P in a side either uses a vertex of D or contains a side of X. If M fails to span, D is nonempty. Since every ground vertex lies in a member, this implies X is nonempty.

Every packing of R extends by all of P, so ν(R) ≤ k − |X|. The remaining members of M attain equality. Since R is proper whenever X is nonempty, the cover inequality on proper subfamilies yields
τ(F) ≤ |X| + τ(R) ≤ |X| + 2(k − |X|) = 2k − |X| < 2k.
When M already spans, D and X are empty and no strict reduction is asserted. ∎

## Application to blocker-free critical families

A pair blocker is a set of at most two sides whose removal, with all incident members, reduces ν. If some side xy occurs only in xyz, its other two sides xz,yz form a pair blocker, since any packing avoiding both can be augmented by xyz. Thus absence of pair blockers implies the required minimum side multiplicity. If deleting each member lowers τ, the family has no isolated full tetrahedron component, as deleting one of its four members leaves the component cover number equal to two. This verifies both hypotheses in the blocker-free critical tight setting. The same argument applies to a family minimal under member deletion among strict counterexamples, because deletion of any two sides there cannot lower ν.

## Refinements

1. If M does not span, X contains the entire link of each initially absent vertex v. This link is the graph whose edges are the pairs xy with vxy in F. Each link vertex has degree at least two by side multiplicity, so |X| ≥ 3. Consequently τ(F) ≥ 2k − 2 suffices to force spanning under the same proper-subfamily inequality.

2. The starting maximum packing need only be locally optimal in the following sense. After any number of equal-support-cardinality swaps into absent vertices, there is no swap into an absent vertex increasing support. The proof above uses exactly this condition. Thus under the hypotheses of refinement 1, *every* maximum packing can be turned into a spanning one through such swaps, without ever decreasing the size of its vertex support. For the constructive existence argument, at any support size below the full size, failure of local optimality gives finitely many equal-size swaps followed by a strictly increasing swap. Repeat.

3. Split each ground vertex v into a separate copy for each connected component of its link. In a triple vxy the copy of v is the component containing xy. All occurrences of the pair vx use the same copies of v and x, since all their link edges at v share x and all their link edges at x share v. Thus sides correspond bijectively under splitting, with incidence unchanged. An isolated full tetrahedron after splitting would also be an isolated full tetrahedron before splitting, since its projected vertices are distinct. The spanning theorem therefore gives one maximum packing meeting *every component of every vertex link simultaneously*. In particular the packing degree of v is at least the number of components of its link.

## Connectivity of a maximum packing

For any nonempty F connected under shared sides, choose a maximum packing M maximizing the number of vertices in its largest connected component S, where connectivity now uses the graph of all packed sides. There is no member vxy of F with v in S and x,y outside S. Otherwise its only possible packed side is xy, and replacing the packed triangle there by vxy strictly grows S. Thus members entirely outside S share no side with any member meeting S, contradicting connectedness if any such member exists. Every packed triangle therefore belongs to S. This gives a maximum packing connected on its own vertex set, of size at most 2|M| + 1 vertices. This packing may differ from a spanning maximum packing.

## A weighted exchange observation

For arbitrary nonnegative integer demands b(v), let M maximize ∑ᵥ min(d_M(v), b(v)) among maximum packings. If d_M(v) < b(v), a member vxy using neither packed spoke vx nor vy must have a packed base xy in xyz. The opposite vertex z satisfies d_M(z) ≤ b(z), since otherwise replacement would strictly increase the objective. It follows that every such replacement preserves the objective. Unlike the spanning proof, for b(v) > 1 the incident members using packed spokes are outside this argument. No assertion of demand feasibility is made.

## Simultaneous prescribed support after side deletions

Let F have minimum side multiplicity at least two, no full tetrahedron component, ν(F) = k, and τ(F) ≥ 2k. Assume the inequality τ(A) ≤ 2ν(A) on every proper subfamily A. For a set Y of sides, let B be their ground endpoints, G the members avoiding Y, and h = ν(G). Define the deficit δ = 2h − τ(G). Then
δ ≤ |Y| − 2(k − h),
since any cover of G extends by adding Y.

There is a maximum packing of G simultaneously meeting every connected component having more than δ edges in the surviving link of every v outside B. More precisely, the union of the base edges of all missed components has size at most δ, provided at least one component is missed.

To prove this, split each vertex outside B into its G-link components, as above. Vertices of B need no splitting. Optimize the number of covered copies outside B among maximum packings in the split family. Any side both of whose endpoints lie outside B still has multiplicity at least two. Indeed any original triple containing that side has no pair in Y, and all such triples still use the same copies of the two endpoints. An isolated full tetrahedron entirely outside B in the split family would project to one in F, since none of the original triples meeting its sides could have been deleted.

Apply the preceding exchange argument with exposure restricted to vertices outside B. The opposite vertex z of a packed base xy admitting an absent exterior tip v outside B must have degree one and lie outside B, or the replacement would improve the objective. If y were also of degree one outside B, the side yz would still have multiplicity at least two. The tetrahedron argument would force x also to have degree one outside B and then force a forbidden full tetrahedron outside B. Hence both endpoints of the base are in B or have degree at least two. This set of allowed base endpoints is invariant under the swaps. Consequently all remaining steps producing D, P, X go through. When any exterior copy is missed, X is nonempty, contains the full bases of all missed links, and its removal leaves rank h − |X|. The residual is proper in F. The inherited cover inequality gives τ(G) ≤ 2h − |X|, proving the claim. If no exterior copy is missed, no bound on the empty set is needed.

### Consequences

* A single side deletion can be avoided by a maximum packing meeting every surviving link component outside its endpoints, provided the deleted side is not a singleton packing blocker. In fact δ ≤ 1, and a surviving edge of a link cannot have both endpoints in B. Its endpoint outside B retains link degree at least two.
* If no two sides block maximum packings, then avoiding any two specified sides is compatible with simultaneously meeting each exterior link component having at least three surviving edges.
* For every T in F, deleting the three sides of T leaves rank k − 1. The upper bound follows by adjoining T. The lower bound follows from τ(G) ≥ 2k − 3 and proper-subfamily Tuza. Here δ ≤ 1. Each surviving link edge at a vertex outside T has an endpoint outside T, whose link degree remains at least two. Thus **all surviving link components outside T are covered simultaneously**. If every ground vertex has at least four neighbors in the shadow, then none of the exterior links can vanish, so every individual T extends to a spanning maximum packing. This degree bound holds when every T has a minimum cover containing its three sides. Indeed a degree-three vertex v with neighbors a,b,c has link a triangle by minimum side multiplicity. The minimum cover containing the three sides of vab can be shortened by replacing them with ab and vc, a contradiction.
* More generally, if Q is any packing of t members, deleting their 3t sides leaves rank at most k − t, so δ ≤ t. Whenever Q extends to a maximum packing, it extends to one simultaneously meeting every surviving exterior link component with more than t edges.
