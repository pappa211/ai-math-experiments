# A field-independent obstruction for the even two-matching complex

TUZA-29 proof note, 14 December 2026. This is an ordinary mathematical argument for checking, with no claim of Lean verification. It concerns a proposed sufficient topological lemma, not Tuza's conjecture itself.

Write M(G) for the simplicial complex of edge subsets with maximum degree at most two and no odd cycle, and Match(Y) for the ordinary matching complex. Over any field, η is the least i+1 with nonzero reduced homology in degree i, or infinity if none. Write vc and α for the ordinary vertex cover and independence numbers.

**Claim.** For arbitrarily large N there are finite simple triangle-free G with
    vc(G) − η(M(G)) > .03 N
simultaneously over every field.

By the exact transformation in ternary.md it suffices to give a triangle-free Y with
    |V(Y)| = 2q + N,   N even,   α(Y) < .47 N,   H̃_{q−1}(Match(Y), Q) ≠ 0.
Indeed, for r=q+N/2 the transformation gives vc(G)=2r+2q+N−α(Y) and η(M(G))≤3r+q. The rational Betti number lower bounds the Betti number over every field, since the integer boundary matrices have rank at most their rational rank after reduction modulo any prime. For clarity the transformation is recalled at the end.

## 1. A cocycle from labels

Let D be a simple graph with N vertices, called labels, and q edges. Give Y exactly d_D(i)+1 vertices of each label i. Allow edges in Y only between equal labels or adjacent labels of D. All vertex and edge orders used to compute signs may be fixed arbitrarily once and for all.

A matching of q edges supports our cochain if its edges project bijectively onto E(D). Such a matching leaves exactly one unused vertex per label. For an ordered such matching take the sign of the projected order of E(D), multiplied by the following signs for all labels i. At i order its incidences with D and one extra placeholder. The matching identifies these positions bijectively with the vertices of label i, using the unused vertex at the placeholder. Take the sign of this bijection. Call the product, including the projected edge sign, P. Set P to zero on all other matchings.

This is an integral cocycle of degree q−1. In a (q+1)-matching having one face of nonzero value, the additional edge joins unused vertices of distinct labels, hence a pair already present in the projection. Exactly two faces project bijectively, obtained by deleting one or the other duplicate. Order these duplicates consecutively. The two faces have identical projected order, and their incidence signs differ by one transposition at each of the two labels. Their contributions to the coboundary cancel.

## 2. A family of label graphs and the vertical cycle

Use a large odd prime p, set t=p−1, w=p^6 and h=tw−1. Let N be a sufficiently large multiple of t. Partition the N labels into groups B_g of t labels. Some groups are active. At each active group choose h distinct labels A_g disjoint from B_g. Take the union of all the complete bipartite graphs A_g × B_g as D, requiring that their edge sets be disjoint. We will arrange that D is triangle-free.

For each active g use t disjoint blocks b=1,…,t. Each block has h centers, one of each label in A_g, and h+1 leaves, w of each label in B_g. Add all edges between centers and leaves of this same block. Call these vertical edges. Give each label in an inactive B_g a single extra leaf with no vertical edge. These are the only vertices of Y. The centers of each label i account for all its D incidences as an A label. The leaves account for all incidences as a B label plus one. Thus the multiplicities in §1 hold.

In a block, fix an ordering of the centers and add a formal last position 0 after them. For each bijection from these h+1 positions to the leaves, take the oriented h-matching with edges in center order, omitting the last leaf. Sum these chains with signs of the bijections. This is a cycle, since each deletion of a center edge cancels by interchanging that leaf with the omitted leaf. Take the join product z over all blocks, concatenating oriented edges in block order. It is a cycle of degree q−1 since there are th vertical matching edges per active group and q counts the label edges. It remains a cycle when edges are added to Y.

## 3. Evaluation of P on z

The following computation gives a nonzero integer, so the class survives over Q. Work first at one active g, suppressing g. Index the centers in each block in the same order by a∈A, and use a=0 for the extra position. For a term in z to have nonzero value under P, for each actual center label a the leaf labels assigned to (b,a) as b runs through the blocks must form a permutation ψ_a of B. This also forces the unused labels, at a=0, to form a permutation ψ_0 since each label has tw=h+1 leaf occurrences. Thus the permutations satisfy
    #{a in A ∪ {0} : ψ_a(b)=j} = w
for every b,j. Conversely this condition on permutations permits exactly (w!)^(t²) choices of actual leaves, assigning the w leaves of label j within block b to the w specified positions.

Here is the sign check. Up to a fixed overall sign, the projected edge order contributes the product of the signs of ψ_a over actual centers a, by reordering the edges first by a, then by b. The center incidence signs give this same product again and cancel it. This can be done separately for each active g even when a label also occurs in other groups, because its center occurrences for each g correspond to a fixed part of its incidence list. All leaf occurrences of a given label come from its own group.

For the remaining signs, consider the bijection from positions (b,a), including a=0, to actual leaves. In block order its sign is the coefficient of the term in z. It also factors through the bijection
    (b,a) ↦ (a,ψ_a(b))
followed by the assignment of these pairs to leaves of the indicated labels. Up to a fixed sign the first sign is the product of sgn(ψ_a) over all a including 0. The second sign, again up to a fixed sign from regrouping positions, is precisely the product of the leaf incidence signs, using the placeholder for a=0. Multiplying by P cancels these latter signs. The resulting contribution is therefore a fixed sign times the product of sgn(ψ_a) over all a including 0.

Writing X for a t-by-t matrix of indeterminates, the evaluation, up to a single overall sign, is a product over active g of the integers
    (w!)^(t²) [∏_{b,j} X_{bj}^w] det(X)^(h+1).
The bracket is coefficient extraction. It is nonzero. In characteristic p, by Frobenius and h+1=tw, the coefficient reduces to the squarefree full coefficient of det(X)^t. This is the same as the squarefree full coefficient of det(I+X)^t by top degree. Since t=p−1, the formal series identity
    det(I+X)^t = det(I+X)^p / det(I+X)
shows that this coefficient equals that of 1/det(I+X) modulo p. Every nonconstant monomial of the numerator has an exponent at least p.

For completeness the squarefree full coefficient of 1/det(I−X) is (t!)^t. Over Q expand this series as
    exp(∑_{k≥1} tr(X^k)/k),
by the formal logarithm of the determinant, or by differentiating in a scalar parameter replacing X by sX. The squarefree coefficient counts decompositions of all directed arcs b→j, loops included, into unordered directed closed walks up to cyclic rotation, with each arc used once. In the trace expression each such length k walk has k rotations since no arc repeats. The exponential removes the ordering of the walks. Equivalently one chooses a bijection at each vertex from incoming arcs to outgoing arcs, yielding (t!)^t possibilities. The coefficient is integral so this calculation can be reduced modulo p. Replacing X by −X changes only a sign. As t=p−1, the coefficient is nonzero modulo p. The factorial prefactor in the evaluation need only be nonzero as an integer, which it is.

In particular P(z) ≠ 0 over Q. No assertion that this particular evaluation is nonzero modulo p or modulo two is needed.

## 4. Choosing a triangle-free D with small independence number

We show that the above edge-disjoint label decomposition can satisfy
    α(D) ≤ .40 N/w,   and each label occurs in at most 2w sets A_g.
Choose t sufficiently large as specified above, then take N arbitrarily large through multiples of t. Start with all M=N/t groups. Independently for each g choose A_g uniformly among h-subsets of all N labels, temporarily allowing overlap with B_g. Write K=Nt/h.

For a fixed set J of m≥1 groups, put u=mh/N and
    U_J = |(⋃_{g∈J} B_g) ∖ (⋃_{g∈J} A_g)|.
Any specified ℓ labels among the mt potential survivors are jointly missed with probability at most (1−h/N)^(mℓ) ≤ exp(−uℓ), by sampling without replacement independently in each group. Expanding the product of the moment generating factors gives, for s>0,
    E exp(s U_J) ≤ exp(K u exp(−u) (exp(s)−1)).
Since u exp(−u) ≤ 1/e < c = .39, taking s=log(c/(u exp(−u))) shows
    Prob(U_J ≥ c K) ≤ exp(−K f(u)),
    f(u)=c log(c/(u exp(−u))) − c + u exp(−u).
There is an absolute a>0 with f(u)≥a(1+u) for u>0. This follows by positivity, continuity, divergence at zero and f(u)/u tending to c at infinity. On the other hand
    log binom(M,m) ≤ (K/t) u log(e h/(u t)).
For u≤1 use u log(1/u)≤1/e, and for u≥1 drop that term. Since log h=O(log t), for sufficiently large t this entropy is at most (a/2)K(1+u). Summing over m, with probability tending to one as N tends to infinity every U_J is less than .39 K.

It remains to deactivate a small number of groups. On the M groups draw a directed arc g→g' whenever A_g meets B_{g'}. Mark all groups on loops, mutual pairs or triangles of the underlying undirected group graph. For fixed t the expected number marked is bounded independently of N. Indeed each specified arc has probability at most h/M and two specified arcs with distinct targets from one source have joint probability at most (h/M)², by sampling the h positions without replacement. Different sources are independent. Thus the expected numbers of loops, mutual pairs and oriented choices of three arcs on the three pairs of a triple are O(h), O(h²), O(h³) respectively.

Also mark every group g whose A_g contains a label belonging to more than 2w sets A. For each label its count is binomial with mean h/t < w. The expectation of this count times the indicator that it exceeds 2w is at most w exp(−c' w) for an absolute c'>0. This follows by distinguishing one success and applying the binomial exponential moment bound to the remaining trials. The expected number of these additional marks is at most N w exp(−c' w).

For sufficiently large t and then N, Markov's inequality and the preceding high-probability event allow a realization with all U_J < .39 K and at most .005 K/t marked groups. Deactivate the marked groups, retaining only bicliques generated by unmarked groups. There are no loops within a group or duplicated edges since mutual pairs were marked. Any triangle of D would project to a triangle among the groups, all three of which were deactivated. Every retained label count is at most 2w.

Given an independent set of D, discard its vertices in inactive B groups, at cost at most .005 K. If J consists of the groups meeting the remaining set, this set avoids every A_g for g∈J, so has size at most U_J (or zero if J is empty). This proves α(D)≤.395 K≤.40 N/w for t large, as required.

## 5. Adding edges while preserving triangle-freeness

We add edges only between two leaves or two centers. Treat each role separately. The fiber of a label i in a role is its collection of vertices of this role. At each active leaf label the fiber has tw vertices in t parts of w, one part per block. At inactive leaf labels there is just one leaf. Center fibers have at most 2tw vertices.

We can put triangle-free graphs inside these fibers with maximum degree at most Δ=ceil(5000 t log t) and with independence number at most
    1.02 w in each leaf fiber and .02 w in each center fiber.
In the leaf fibers put no edge inside a part. To see existence, independently include every allowed pair with probability 1000 log(t)/w, allowing all pairs in the center case on 2tw vertices. For the leaf case, a subset of s=ceil(1.01w) vertices has at least s(s−w)/2 allowed pairs. In the center case use s=ceil(.01w) and binom(s,2) pairs. The union bound over at most (2etw/s)^s subsets shows that the probability of an independent subset of that size tends to zero in both cases. The maximum degree bound holds with probability tending to one by the binomial exponential moment bound and union over vertices. The expected number of triangles is O(t³ log³ t)=o(w). Delete one edge per surviving triangle, increasing the independence number by at most the number of deletions, which can be made less than .005 w. Restrict the center graph to fewer vertices as needed and use the singleton graph at inactive leaf labels.

For each role and pair of adjacent labels i,j, independently do the following. Each vertex x of fiber i chooses an independent set I_{x,j} of the graph inside fiber j. Each vertex y of fiber j likewise chooses I_{y,i}. All choices are independent, and on a fiber H a set I is chosen with probability proportional to λ^|I| among its independent sets, with λ=1/Δ. Join x,y exactly when y∈I_{x,j} and x∈I_{y,i}. Add no other edges.

There is no triangle within a role. Three distinct labels would make a triangle in D, two equal labels would violate the independence of a chosen neighborhood, and a single label has a triangle-free fiber. A mixed triangle would need two vertical edges, so its same-role pair is in one block. Two distinct labels there both belong to A_g or both to B_g, hence are nonadjacent in triangle-free D since they share a neighbor. Two equal labels there must be leaves of one part and have no edge by construction. Thus Y is simple and triangle-free.

## 6. Bounding the independence number after the additions

For any set T in a fiber H, the random independent set I avoids T with probability at most exp(−ρ|T|), where ρ=1/(4Δ). Indeed for a single vertex v the inclusion probability is at least
    λ/(1+λ)^(Δ+1) ≥ ρ,
by comparing the total weight in H with that in H minus the closed neighborhood of v. Each independent set outside the closed neighborhood has extensions of total relative weight at most (1+λ)^(Δ+1). Conditioning on avoiding previous vertices gives the same model on the induced remaining graph, proving the avoidance bound successively.

Fix subsets S_i,S_j of the two fibers of a given adjacent pair and role, with sizes x_i,x_j. Conditional on all first-direction choices from S_i, the probability of no mutual edge is at most
    exp(−ρ ∑_{x∈S_i} |I_{x,j} ∩ S_j|),
by applying the avoidance bound at each y∈S_j. To average one factor exp(−ρ|I∩S_j|), take a random T⊆S_j including each vertex independently with probability 1−exp(−ρ). The factor is the conditional probability that I avoids T. Averaging first over I gives an upper bound
    (1−(1−exp(−ρ))²)^{x_j} ≤ exp(−ρ² x_j/4).
By independence of first-direction choices and of different label pairs, the probability of no cross edge in a fixed set with fiber sizes x_i is at most
    exp(−∑_{ij∈E(D)} x_i x_j / (64 Δ²)).

For the leaf role put b=1.02, σ=.43, and for centers put b=.02, σ=.03. Consider a candidate independent set of size s=ceil(σ N) in that role. If it is independent within each fiber, x_i ≤ b w. In D select each label independently with probability x_i/(bw). The number of selected labels minus the number of selected induced edges is always at most α(D), by discarding at most one label per induced edge. Taking expectations yields
    ∑_{ij∈E(D)} x_i x_j ≥ b w s − b² w² α(D)
                            ≥ b(σ−.40 b) N w.
The last coefficient is positive for both roles. There are at most binom(2Ntw,s)=exp(O(N log t)) candidates per role. Since w/Δ² grows faster than log t, the probability that any candidate in either role succeeds is less than one for t sufficiently large. Some realization therefore has α(Y)<.43 N+.03 N=.46 N.

Sections 1–3 apply because every added edge was allowed by the labels. This proves the stated properties of Y and the rational nonvanishing.

## 7. Passing back to the even two-matching complex

Pair the 2r vertices of Y arbitrarily. For each pair u,v add a fresh path u,a,b,v of length three and a fresh pendant edge at each a,b. Call the resulting triangle-free graph G and let F be the 3r path edges. The 2r pendant edges form a matching disjoint from Y, and choosing the 2r interior path vertices covers all added edges. Thus vc(G)=2r+vc(Y).

In M(G) the subcomplex of faces missing at least one path edge is acyclic. Filter its augmented chains by the number of nonpendant edges. At fixed nonpendant face missing a path edge, some interior path vertex has degree at most one, so its pendant is a free cone vertex in the available pendant choices. The associated graded complexes are acyclic and hence so is the filtered complex. In relative chains every face contains F, excludes the pendants and uses an ordinary matching on Y. Every such matching is allowed because cycles alternate matching edges with length-three paths and are even. Relative chains consequently identify with the augmented chains of Match(Y) shifted by 3r, up to the boundary sign. This gives η(M(G))≤3r+q over every field and
    vc(G) − η(M(G)) ≥ N/2 − α(Y) > .04 N.

This disproves the proposed universal connectivity estimate. It says nothing against a rainbow theorem using color restrictions or a different complex, and provides no violation of the packing inequality.
