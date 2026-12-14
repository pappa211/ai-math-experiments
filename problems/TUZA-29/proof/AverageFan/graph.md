# A graph with a strict deficit at every full-link pivot

Ordinary argument, 14 December 2026.

For a finite simple graph G and vertex v write

    σ(G,v) = max_M [2|M| + τ(G−v−M) − τ(G)],

where M ranges over ordinary matchings in the graph induced on the neighbors of v, including the empty matching. Here τ is the minimum number of edges meeting all triangles, and ν is the maximum number of edge-disjoint triangles. If one nonisolated pivot with σ≥0 always existed in a graph with edges, Tuza would follow by induction on the number of vertices. The triangles through v corresponding to M can be added to a packing of G−v−M.

There are finite simple graphs G for which σ(G,v)<0 at **every** vertex. The proof first constructs a graph with one negative score, all other scores zero, and all triangles in one component under edge sharing. A second construction superposes copies and then joins their triangle components while keeping every score negative and every edge in at least three triangles. It also shows that the universal existence of a nonnegative pivot is equivalent to the universal nonnegativity of the sum of scores (ignoring isolated vertices). The constructed graphs satisfy Tuza, and deleting only the edges of a partial fan is a different test.

## 1. A system of four-sets

Use 41 groups indexed by the integers modulo 41. Each group consists of four disjoint classes of N points each. The first two classes in any group B are designated, and their union is denoted by B⁺. Thus there are L=164 classes in total, and n=164N points.

Use two ordered triples per group A,

    (A,A+1,A+3)    and    (A,A+4,A+9).

Call them templates. Any two distinct groups belong together to at most one template. Indeed the six positive differences 1,2,3,4,5,9 are distinct and distinct from their negatives. Every group shares a template with at most 12 other groups.

Associate to a template (A,B,C) the eight classes of

    U(A,B,C) = A ∪ B⁺ ∪ C⁺.

A triple of distinct classes is forbidden if no such U includes all three. To each forbidden triple attach a fourth class in a group sharing no template with any group in the triple and distinct from all those groups. This is possible since at most 3·13 groups are excluded. All four triples among these four classes are forbidden. In particular each of the three new triples contains the new group and one of the old groups.

A cap of a system of four-sets of points is a set of points meeting each four-set in at most two. We construct a system of blocks with the following properties for sufficiently large N.

1. Two different blocks share at most one point. There is no Berge triangle, meaning three distinct blocks with three distinct points witnessing their pairwise intersections.
2. In each group there is a partition into N **thin** blocks, each with one point of each class. Every other block is **thick** and uses four classes obtained from some forbidden triple as above. Hence each thick block meets each U in at most two points.
3. The largest cap has size 6N.

In particular, for any template (A,B,C), selecting two arbitrary points in each thin block in A and all of B⁺ and C⁺ gives a maximum cap. The choices in different thin blocks in A are independent.

### Construction and estimates

Fix a small constant ε>0 as specified below. For each forbidden triple X,Y,Z we want the following two properties after making the incidence system free of short cycles. Each property concerns just the surviving thick blocks made for this triple.

* For subsets of X,Y,Z each of size at least εN, more than 82N blocks each contain a point of each subset.
* For any ordering X,Y,Z, any S⊆X with 1≤s=|S|≤εN, and H⊆Y∪Z with |H|≤Ls, some block contains a point of S and misses H.

For each group choose one uniform random perfect transversal matching of its four classes to make the thin blocks. For each forbidden triple and its attached fourth class independently choose D perfect transversal matchings to make thick blocks. A matching is obtained by indexing by one class and applying independent uniform bijections to the other three. The distribution works with any of the four classes as index. All choices of matchings are independent. Keep occurrences distinct at this stage.

We will delete thick blocks, at most one incident with any point. First consider the second property, using only the first d=2L+6 matchings of each triple. For a fixed S,H as there, if the property could fail after deletions, at least (d−1)s of the ds occurrences through S would have to meet H. For any given list of such occurrences, reveal the images of points of S one at a time in each matching. At each step, even conditioning on all previously revealed images, the probability to hit H is at most Ls/(N−s)≤2Ls/N provided ε≤1/2. Thus, taking ε<1/(2L), for fixed s the union bound for possible failure is at most

    (eN/s)^s · (Ls+1)(2eN/(Ls))^(Ls) · 2^(ds) · (2Ls/N)^((d−1)s)
      ≤ [K (s/N)^(d−L−2)]^s

for a constant K depending only on L,d. This counts choices of S, H and the list of hits, using monotonicity of the binomial coefficients up to Ls≤N. Choose ε so small that K ε^(d−L−2)<1/2 and Lε<1/2. The bound sums to o(1) over s, by splitting at √N. There are only constantly many triples and orderings.

For the first property take any three subsets as there and expose the images in Y,Z of the first floor(εN/2) points of the first subset in each matching. Each exposure hits both other subsets with conditional probability at least p=ε²/4. If T counts hits and t=D floor(εN/2), then

    Pr(T≤83N) ≤ e^(83N) E[exp(−T)] ≤ exp(83N − (1−1/e)pt).

Choose D≥d sufficiently large in terms of ε to make this o(2^(−3N)). Union bound over the at most 2^(3N) choices and all forbidden triples. More than 83N such hits suffice since deleting at most one block at each point can destroy at most N of them by looking at X.

Finally consider cycles of length 4 or 6 in the bipartite incidence graph of points and block occurrences. With probability tending to one, no two distinct such cycles have overlapping unions of their blocks, where a union includes all points of those blocks. Indeed for any fixed pattern of r distinct occurrences and k distinct points in the union of two overlapping cycles, the full incidence graph of this pattern is connected and contains two distinct cycles. Its cycle rank is at least two, so

    4r − (k+r) + 1 ≥ 2,    i.e.    k ≤ 3r−1.

There are only finitely many patterns, since r≤6 and all template and matching counts are constant. The expected number of realizations of any one is O(N^k N^(−3r)). To see this, assign points and specify the matching for each occurrence. Within one matching, h prescribed distinct blocks are either incompatible or occur with probability [N(N−1)⋯(N−h+1)]^(−3). Multiply over independent matchings. This proves the claim by a union bound.

Choose an outcome with all these conclusions. Each short cycle uses at least one thick block since the thin blocks are disjoint. Delete one thick block per such cycle. Every point loses at most one incident block. This gives properties 1 and 2 of the block system and both subset properties above.

### Exact cap bound

Let W be a cap with |W|≥6N. A class is heavy if at least εN of its points are in W. The first subset property forbids any forbidden triple of heavy classes. At most 2N points of W lie in each group by the thin blocks, so W has heavy classes in at least three groups, since at most LεN points lie in all nonheavy classes combined.

Choose three distinct such groups. Taking a heavy class from each forces the three groups to form a template (A,B,C). A fourth group with a heavy class would contradict uniqueness of the template containing two given groups. Varying the chosen classes shows that every heavy class belongs to U(A,B,C), again by uniqueness.

Put h=|(B⁺∪C⁺)∖W|. Since |A∩W|≤2N, at least h points of W lie outside U. If any lie outside U, choose a class X outside U maximizing s=|W∩X| there. Then 1≤s≤εN and h≤Ls. Take one designated class Y of B and one designated class Z of C. The triple X,Y,Z is forbidden, since B,C determine the template and X is outside U. Apply the second subset property with S=W∩X and H=(Y∪Z)∖W. The resulting block meets W at least three times, a contradiction. Thus W lies in U, and |W|≤6N. The caps described above attain equality.

## 2. The graph and its scores

Place a clique of order four on every block and add an apex v joined to all n points. Write b for the number of blocks. Every triangle avoiding v lies in one block. If its edges belong to more than one block, they must belong to three distinct blocks and form a Berge triangle. This is impossible. Every edge belongs to at least three triangles.

For a cover, let W be the points whose spokes to v are unpaid. Every pair of W inside any block must be bought. A complete four-set costs two, attained by any two opposite edges, so the base price still suffices if the block has at most two points in W. For three points the price is at least three, and for four it is six. Hence the total surcharge above 2b is at least the sum over blocks of max(0,|block∩W|−2). Deleting at most that many points from W leaves a cap. The cover cost is therefore at least 2b+n−6N. A maximum cap attains this, giving

    τ(G) = 2b+n−6N.

At the apex, a matching M in the link uses at most two edges per block. Any such edges in the same block are opposite. In a block with j=0,1,2 marked edges the residual triangles after deletion cost 2−j. Thus τ(G−v−M)=2b−|M|. A perfect matching exists by the thin blocks. It follows that

    σ(G,v) = n/2 − n + 6N = −76N.

Now fix an ordinary point u of group A. Write r for its number of incident blocks. Its link consists of r disjoint triangles together with v joined to every vertex of these triangles. Every matching extends to one with one pair selected in each of the r triangles and one spoke vx to a leftover point x. Enlarging a matching by one edge increases the expression being maximized by at least one, since deleting one graph edge lowers τ by at most one. It suffices to compute with such extended matchings.

For each such M we find a cap W of size 6N avoiding u,x, with the two endpoints of the selected pair in the thin block of u and at most one point of W in each other block through u.

* Choose one of the two templates (A,B,C) with x outside B and C, possible because their two pairs of target groups are disjoint.
* Take all of B⁺ and C⁺. In the thin block of u take precisely the pair selected by M. It cannot use x because vx is in M. In every other thin block of A take two arbitrary points avoiding x.
* This is a cap by construction. Moreover every thick block through u already has u in U(A,B,C), so it has at most one other point there.

In G−u each of the r incident blocks has become one triangle, costing one instead of two. The same surcharge lower bound continues to hold, since demanding all three edges of a triangle costs three. Thus τ(G−u)≥τ(G)−r−1. Equality is attained by buying the spokes outside W other than vu, taking the selected pair in every reduced block, and using two opposite edges in every other block to meet any demand from W. All of M is bought, including vx. Removing M gives a cover of G−u−M of cost τ(G)−2r−2, also a lower bound since any cover there can be supplemented by M for G−u. Consequently

    σ(G,u) = 2(r+1) − 2r − 2 = 0.

We also need the residual covers for an arbitrary matching I in the link of u. Extend I to an M as above. The constructed optimum of G−u contains M, hence I. Deleting only I from this optimum gives an optimum of G−u−I, because the reverse operation increases cost by at most |I|. In particular every spoke bought in the constructed optimum is still bought if it survives.

The triangles of G are connected under edge sharing. First, any two classes from distinct groups belong together to a forbidden triple, by choosing a third group so the three do not form a template. For any connected component of the block system and any class X that it meets in s≤εN points, take a forbidden triple X,Y,Z and let H be the points of the component in Y∪Z. If |H|≤Ls the second subset property gives a contradiction. Thus choosing X maximizing the intersection with the component shows some class is met in more than εN points. For any class Y in another group, use a forbidden triple X,Y,Z with X the maximizing class. The first subset property applied with the entire class Z forces all but fewer than εN points of Y into the component. This excludes two distinct components, by choosing a group different from the two maximizing groups. Connectivity of the triangles now follows via the spoke pages.

For completeness these graphs satisfy Tuza. Choose a maximal matching of base pairs subject to at most one selected pair per block. The unmatched point set is a cap. In each used block at least two points have been matched. In each unused block two unmatched points would allow adding another matching edge. Hence at most 6N points are unmatched. The corresponding apex triangles, together with one non-apex triangle per block avoiding any marked pair, give at least b+(n−6N)/2=τ(G)/2 triangles. This direct cap count replaces the weaker estimate in the first draft that had insufficient arithmetic margin. See the independent audit in review/FullLink.

## 3. Superposition in simple graphs

Let F be any finite graph on q≥2 vertices labelled 1 through q with negative score sum. We construct a finite q-regular bipartite graph of girth at least eight, with its edges labelled so that each vertex sees each label once.

Take the finite set of reduced words of length at most six in q formal letters and their inverses, including the empty word. Right multiplication by each letter, followed by cancellation, is a partial bijection when restricted to words staying within this set. Extend it to a permutation arbitrarily by matching unused domain and image points. Let Γ be the finite permutation group generated by these permutations g₁,…,g_q, acting on the right. No nonempty reduced word of length at most six gives the identity permutation, since it moves the empty word to that word (the inverse permutations also agree with partial multiplication wherever defined). Use two copies of Γ, joining left h to right h gᵢ with label i. This is simple and each vertex sees each label once. A cycle of length four or six would give a nonempty reduced identity word by reading edge labels with alternating exponents. Thus no such cycle exists.

On the right vertex set put one copy of F on the neighbors of each left vertex, using the incidence labels as roles. Absence of four-cycles ensures copies meet in at most one point. Absence of six-cycles ensures every triangle belongs to one copy, since three distinct copies containing the sides would give a six-cycle. Hence τ and ν add. The same is true of τ after vertex and edge deletions. At any vertex the link is the disjoint union of the links from the incident copies, since a cross-edge between distinct links would make a triangle not in one copy. The maximization of the score therefore splits over copies, with other copies cancelling. Each vertex plays every role exactly once. Its score is precisely the negative score sum of F.

Taking F=G constructed above gives score −76N at every vertex, and preserves Tuza by additivity. The final graph has independent triangle components from the copies. The next construction joins the components.

## 4. A single triangle component with all scores negative

We strengthen the construction so that all triangles are connected under edge sharing and every edge lies in at least three triangles. We first specify an incidence graph as in Section 3, now of girth at least ten and connected even if restricted to the first three labels. Here q=n+1.

### Choice of incidence graph

Work initially with reduced words in a,b and their inverses. Use the following q elements as incidence labels,

    g₁=1,    g₂=a,    g₃=b,    gᵢ=a^(10i) b a^(−10i) for i≥4.

Every nonempty reduced word of length at most eight on the formal labels g₂,…,g_q and their inverses evaluates to a nonidentity element. For a word using just a this is clear. Otherwise consider the occurrences of b or its inverse after substitution. Between successive such occurrences the total a exponent is −10i+r+10j, where i,j denote the conjugating indices (zero for plain b) and r is the exponent from the intervening run of a letters, with |r|≤8. Vanishing of this sum requires i=j and r=0. Opposite b letters could then cancel only if the original word had adjacent inverse letters. Thus there is no first cancellation of opposite b letters, proving the claim.

Apply the finite permutation construction in Section 3 to a,b with word radius 8(20q+1). The resulting finite group Γ is generated by a,b, and every nonidentity test above still holds since the substituted lengths are within this radius. Build the bipartite incidence graph with labels gᵢ as before. These elements are distinct. In a cycle of length at most eight the alternating label product would be the identity. Omitting occurrences of g₁ from this product gives a nonempty reduced formal word. Indeed consecutive labels on the cycle differ, and after removing one identity the two neighboring signs are equal, precluding cancellation there. This contradicts the test. Finally, following an edge of label 2 or 3 and then one of label 1, or reversing such steps, connects all left vertices since a,b generate Γ.

### Adding the edges

Take copies of G as in Section 3 with roles 1 through 4 assigned to four distinct ordinary points in a fixed group P. Call the graph before adding edges H₀. Write a_D for the apex of copy D. The apex role is distinct from the first four. Every right point is the apex of exactly one copy. For a right point t, let Dᵢ(t) be the incident copy where t plays role i. Add all six edges among the four apexes

    a_{D₁(t)}, a_{D₂(t)}, a_{D₃(t)}, a_{D₄(t)}.

Call them bridge edges, and write H for the resulting graph. Together with t these four apexes span a complete five-set.

Here are all possible new triangles.

* A bridge joins apexes a_D,a_E of two copies meeting at t, where t is distinct from both apexes. Its endpoints have the simple length-four incidence path a_D,D,t,E,a_E. By girth at least ten this is the unique simple path of length at most four between them. In particular the bridge is new, occurs for only one t, and the only triangle on it with two old sides uses t. Indeed an old two-edge path through a common neighbor gives another incidence path of length four, or one of length two if both sides came from a single copy.
* Two bridges a_D a_E and a_E a_F cannot close a triangle with an old side. If they were made at the same t, the third side is a bridge there. Otherwise, letting their respective shared points be t,s, the path a_D,D,t,E,s,F,a_F has length six and is simple. The only potential further repetitions are t=a_F or s=a_D, which would make two copies share two points. An old side would give a second path of length two, again contradicting girth.
* For three bridges forming a triangle, the three shared points are all the same. Two equal ones force the third by uniqueness of the intersection of the two other copies. Three distinct ones would give an incidence six-cycle.

Hence every new triangle belongs to one of the stated five-sets. All edges are in at least three triangles, since each old base edge had two triangles in its block and one at its apex, each old spoke had at least three pages, and each bridge is in a five-set. The old triangle components are joined by the five-sets, which share a spoke with each of their four copies, and the incidence graph on the first three labels is connected.

### Cover, packing and scores

There are m=|Γ| right points. The triangles on the four apexes alone cost two bridge edges for each t, independently of all old triangles and of one another. Thus τ(H)≥τ(H₀)+2m. Equality holds. Each copy can use an optimum cover buying all spokes to points of P, by choosing a cap in some U avoiding P. At each t buy bridge edges 12 and 34, using the local numbering of the four apexes. They cover the apex-only triangles. The other four bridge edges are between {1,2} and {3,4}, so their pages through t are covered by the spokes from t to apexes 1 and 2. This proves equality. A packing of H₀ can also be supplemented with one apex-only triangle per t, so H satisfies Tuza.

Fix any vertex z and matching M of its link in H. Split M into M₀ from old triangles and the rest from new triangles, of number k. The vertex z belongs to at most five of the constructed five-sets, once as t and four times as the apex of its unique copy. Within each five-set at most two triangles through z can participate in one matching. Thus k≤5·2=10.

Choose an optimum cover of H₀−z−M₀ copy by copy. In any copy not containing z use an optimum as above, buying the spokes to roles 1 and 2. In a copy containing z as an ordinary point u of group A, use the residual optimum for arbitrary matchings from Section 2. If A≠P and neither template sourced at A uses P, both choices of template avoid P. Hence our chosen residual optimum pays the spokes to roles 1 and 2 whenever these spokes remain. There are at most five exceptional groups A, namely P and the at most four groups with P as a target. Since z plays each role once, at most 20N+1 copies are exceptional, including the one where z is the apex.

For exceptional copies add the at most two required spokes whenever present. Then buy the opposite bridge edges at each t as before, always skipping absent edges. This covers H−z−M₀, since any surviving new triangle still has all its sides available. Restrict the cover further to H−z−M. We obtain

    τ(H−z−M) ≤ τ(H₀−z−M₀) + 2(20N+1) + 2m.

By Section 3 the score of z in H₀ is −76N. Using τ(H)=τ(H₀)+2m gives

    2|M| + τ(H−z−M) − τ(H)
      ≤ −76N + 2k + 40N + 2
      ≤ −36N + 22 < 0

for N sufficiently large. Thus the full-link induction fails at every pivot even under triangle connectivity and minimum edge multiplicity three.

## 5. Partial fans

This construction does not rule out keeping the unselected spokes and their surviving pages. In one thin block {u,x,y,z}, take the two triangles uyz and vux. Deleting their six edges destroys all triangles of that block together with its apex, and leaves all other non-apex blocks intact. The surviving spokes outside u,x have the same demands except within the deleted block, where any unpaid set avoiding u,x already meets that block in at most two points. The same cap calculation gives cost 2(b−1)+(n−2)−6N=τ(G)−4. A maximum cap avoiding u,x exists by the ordinary-pivot construction. Thus this partial fan succeeds, including in the superposition since the other copies are unaffected. In H the additional lower bound of two per bridge four-set still applies, as this deletion does not touch any bridge edge. Hence the same partial fan passes there as well.

