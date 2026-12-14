# Freezing any bounded number of neighborhoods does not force a favorable residual

Ordinary argument, 14 December 2026. Uses the realization in [core.md](../../proof/PartialPivot/core.md) and the counting idea of [the Paley argument](../../proof/Free/eligible-obstruction.md).

## Statement

For every odd prime q ≥ 401 there is a finite four-clique-free graph F with the following property. Choose **any** nonempty set X of at most q/100 vertices of F. There is a finite simple graph G_X containing F as an induced subgraph and preserving the entire neighborhood of each vertex in X. For **every** nonempty edge-disjoint triangle packing P in G_X whose triangles all meet X, write S for the union of the edges in P. Then

    τ(G_X) − τ(G_X−S) ≥ (217/100)|P| > 2|P|.

One may take G_X four-clique-free, with every edge in at least (q−1)/2 triangles, with all triangles connected under sharing an edge, and satisfying Tuza. The conclusion concerns the actual cover-cost decrease, allowing arbitrary changes to the residual optimum.

This shows that no bounded number of chosen vertices, even with their complete neighborhoods and arbitrary additional induced data as in the graph F here, must force a packing through those vertices that passes the deletion test in every extension. The extension depends on X. In particular the result does not exhibit one graph where every choice of pivot fails.

## The graph

Work over the field with q elements. On a four-dimensional space use the symmetric bilinear form with diagonal (1,1,1,η), where η is any nonsquare. Write x⊥y for orthogonality. Use as vertices the one-dimensional subspaces of nonzero square norm, so each has exactly two representatives of norm one. Join orthogonal vertices. The first three coordinate axes give a triangle. Four mutually orthogonal vertices would give a basis with Gram determinant one after normalization, whereas change of basis preserves the nonsquare class of the determinant. Thus F has no four-clique.

We record the bounds needed below. A nondegenerate binary quadratic form has q±1 vectors of norm one. Indeed diagonalize it as ax²+by² with a,b nonzero. Writing χ for the quadratic character with χ(0)=0, the count is

    q + χ(−a/b) Σ_x χ(x²−1/a) = q − χ(−a/b).

For any c≠0, the sum Σ_x χ(x²−c) equals −1 by counting solutions of (x−y)(x+y)=c. These diagonalizations follow by splitting off nonzero-norm lines in odd characteristic. A nondegenerate ternary form has at most q²+3q vectors of norm one. After fixing the third coordinate in a diagonalization, at most two choices leave right side zero for the binary form and give at most 2q solutions each. Every other choice gives at most q+1 by the same binary count after scaling.

Thus every vertex has at most (q²+3q)/2 neighbors, by restricting to its nondegenerate orthogonal complement. Every vertex has neighbors since that complement contains a nondegenerate binary subspace. Each edge has at least d=(q−1)/2 common neighbors, since its endpoints span a nondegenerate plane whose orthogonal complement is a nondegenerate plane.

In the link of any vertex v, for disjoint vertex sets I,C we have

    e(I,C) ≤ |I||C|/q + √(q|I||C|).

Indeed on all q²+q+1 projective points of the three-dimensional orthogonal complement of v, use the symmetric matrix T of orthogonality, including loops where applicable. Every row sums to q+1. Two distinct rows have exactly one common 1 by nondegeneracy. Hence T²=q Id + J, with J all ones. On vectors perpendicular to the constant vector the norm multiplier is √q. Separating the constant terms in the two indicator vectors and using (q+1)/(q²+q+1)<1/q proves the bound.

## Exposing many private pages while avoiding triangles

Fix X, h=|X|≤q/100. Every packing whose triangles touch X is already in F since no vertex of X obtains a new neighbor. For such a packing P write r,s,t for the numbers of its triangles using exactly one, two, three vertices of X, respectively. Write A for edges incident to X, B for edges outside X and E_X for edges internal to X. Then

    |S∩B|=r,     |S∩E_X|=s+3t.

For each v∈X let P_v be those z outside X with vz∈S. Put p_v=|P_v|. Edge-disjointness gives Σ_v p_v=2(r+s).

For each v∈X and z∈P_v start with all common neighbors l of v,z. Discard l if any of the following occurs.

1. l belongs to X.
2. zl belongs to S.
3. Some w∈X adjacent to l is outside the linear span of v,z.

The first rule costs at most h choices. After it the second costs at most h because each packing triangle on a remaining zl must also use a distinct edge from z into X. The third costs at most h because the common orthogonal complement of three linearly independent directions v,z,w is a single projective point. Put all surviving edges zl into H_v and let H be their union. Each z∈P_v has degree at least d−3h in H_v.

Each edge of H lies in exactly one of the frozen links. Indeed if zl was chosen from v,z then any center w adjacent to both endpoints lies in the span of v,z and is orthogonal to z, forcing w=v.

Also H is triangle-free. Suppose zl was chosen from v,z and belongs to a triangle zlu in H. The edge lu belongs to the link of some w∈X. Since w is adjacent to l, it lies in the span of v,z. Its v coefficient is nonzero as w≠z. The point u is orthogonal to w and z, hence to v. This gives a four-clique v,z,l,u, impossible. The three rim vertices lie outside X, so they are all distinct from v.

Set D=B∖H. This contains S∩B and covers every triangle of F−X. In F−S buying D∖S and the surviving edges of E_X suffices. A triangle with exactly one center whose rim survived unpaid would use an edge zl chosen at its unique center v, but vz was deleted. In the notation of core.md,

    q_S(D) ≤ |E_X| − s − 3t.

## Cost of restoration

For each v the vertex-cover number of H_v is at least 3p_v/5. Otherwise for p_v>0 let C be a cover of size at most 3p_v/5 inside the link, and set I=P_v∖C. Then |I|≥2p_v/5 and every H_v neighbor of each vertex of I lies in C. The link estimate gives

    d−3h ≤ |C|/q + √(q|C|/|I|)
          ≤ 3(q+3)/10 + √(3q/2).

This is impossible for q≥401, since the left side is greater than 0.46q and the right side is less than 0.37q.

Consider any restoration as allowed in h(D) of core.md. Write Y for the number of purchased edges from X to its exterior, Z for additional purchases from H, and U for the number of unbought edges of E_X. Uniqueness of the center of each H-edge gives

    Y + Z ≥ Σ_v vc(H_v) ≥ (6/5)(r+s).

In fact the purchased spokes at v, augmented by one endpoint per purchased edge of H_v, give a vertex cover of H_v.

Each unbought edge of E_X has at least d−h triangular pages with third vertex outside X, requiring a purchased spoke in each. Each such spoke can serve at most h such pages. Thus U ≤ hY/(d−h) ≤ Y/40. It follows that

    h(D) ≥ |E_X| + (39/40)(6/5)(r+s).

By the simultaneous realization in core.md, applied to the finite list of all packing deletion sets under consideration, the same extension attains for each S a drop of at least

    |S∩B| + h(D) − q_S(D)
      ≥ r+s+3t + (117/100)(r+s)
      ≥ (217/100)|P|.

## Optional properties of the realization

First, each link of F is connected. Otherwise its smallest component W has size at most (q²+3q)/4. Applying the same incidence estimate with both indicators equal to that of W, its average degree is at most |W|/q + √q < d. Similarly F is connected. The ternary count above gives vertex degrees at least (q−2)(q−1)/2 by retaining the nonzero right sides. Also |F|≤(q³+5q²)/2. To see this, in the four-dimensional norm-one equation, fix the last coordinate. Each nonzero remaining right side gives at most q²+3q solutions by the ternary estimate after scaling. At most two zero right sides give at most 2q² solutions each. On all q³+q²+q+1 projective points the orthogonality matrix has row sum q²+q+1, and distinct rows have q+1 common ones. Thus the norm multiplier off the constants is q. If F were disconnected, its smallest component W would have average degree at most |W|/q + q ≤ (q²+5q)/4 + q, contradicting the lower bound.

Connectivity of F and of each link puts all its edges into one component under joining two edges of a common triangle. Indeed consecutive edges at a vertex can be connected via a path in its link. The graph F−X still has a triangle, as every link retains positive minimum degree after losing X and some vertex survives. Consequently each group in core.md has at least one labelled mark, since each D_i covers this triangle. The list of packing deletion sets has at least two members, by taking single triangles through a fixed vertex in X. Each labelled mark is connected to F by its path, and every unlabelled mark is connected to a labelled mark of another group. Each path has all its triangles connected by edge sharing, so the realization preserves triangle connectivity. It is also four-clique-free since it only adds marked edges and path squares.

To enforce both minimum edge multiplicity d and Tuza, use the tripartite attachments of [exterior.md](../../proof/PartialPivot/exterior.md) on every edge avoiding X, taking the common size parameter m≥d so large that m² exceeds the number of edges before attachment. At least one such attachment exists. These attachments preserve triangle connectivity and exclusion of four-cliques. They contribute identical constants to the cover before and after every deletion. The edges incident with X already have the required multiplicities. Each attachment adds m² to the cover cost and supplies m² edge-disjoint triangles avoiding its old shared edge. Thus the sum of the added costs alone dominates the original cover cost, proving Tuza for the padded graph.

## Scope relative to the Paley example

The Paley blow-ups obstruct paying separately for all triangles touching a bounded-center packing, in one fixed graph for every choice of centers. The present statement obstructs an actual residual decrease test, with one fixed extension for all packings through each prescribed X. It allows different extensions for different X. It supplies no failure of a global choice of centers made after the whole extension is known, and uses no critical numerical or packing hypotheses.
