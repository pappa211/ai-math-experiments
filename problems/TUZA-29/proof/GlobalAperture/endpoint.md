# One endpoint suffices for the topological star bound

Working argument, 14 December 2026. This is a reduction of a conditional sufficient bound and a finite control, not a proof of Tuza or of the bound. Fix a field. For graph J let vc(J) be minimum ordinary vertex-cover number. Write M(J) for the simplicial complex of subsets of its edges of maximum degree two and no odd cycle. Write M_a(J) when vertex a is constrained to have degree at most one. Write η for the smallest i+1 such that reduced homology in dimension i is nonzero, or infinity when none is. The complex with just the empty face has η=0. All graphs here are finite, simple and triangle-free.

## Conditional reduction

To obtain η(M(J))≥vc(J) it suffices to prove the following generation assertion for all smaller graphs U satisfying the one-terminal bound η(M_u(U))≥vc(U) for every vertex u, as well as this unmarked bound, and with the same two inequalities on all smaller graphs.

Let h=vc(U). Let N be a nonempty independent set inclusion-minimal among sets meeting every maximum independent set of U. Then
    ⊕_{u∈N} H̃_{h−1}(M_u(U)) → H̃_{h−1}(M(U))
is surjective under inclusion.

Here and below the cases with no graph vertices in U cause no problem. If h=0 and N is needed, M_u(U)=M(U) and reduced homology in degree −1 has its usual augmented convention.

Proof. Simultaneously induct on graph order to obtain the one-terminal and ordinary bounds. Start with the one-terminal assertion on J, with marked vertex a. Put U=J−a and h=vc(U), k=vc(J). On removing U's complex from M_a(J), the relative chain groups split over the individual edges au. For each such edge one has the augmented chains of M_u(U), shifted up by one, since au cannot lie on a cycle. The only possible low-dimensional obstruction therefore occurs when k=h+1, in dimension h−1. It is the cokernel of the displayed map with all neighbors of a in place of N. Indeed the connecting map at the chain level discards just the edge au. The relation k=h+1 says α(U)=α(J), so the neighbors of a meet every maximum independent set of U. They are independent by triangle-freeness. One may take any minimal such subset N, and the hypothesis gives the desired vanishing.

For the unmarked assertion, first use a helper on graphs B of smaller order. At two vertices u,v prescribe degree at most one, optionally forbidding paths of one fixed parity between them. This complex has η≥vc(B)−1. Induct on |V(B)| by splitting off the faces containing an edge at u. Without such an edge use the one-terminal inequality at v in B−u. For an edge uy with y distinct from v, the relative link is the two-terminal complex on B−u at y,v with the forbidden parity reversed, or no forbidden parity if initially none. The shift is one. For uv itself, if allowed, the relative link is M(B−u−v), again shifted by one. The smaller graph bounds and vc(B−S)≥vc(B)−|S| in each case give the helper.

Finally pass from M_a(J) to M(J). Relative chains split over pairs of edges au,av. Each pair contributes the chains of the two-terminal complex on J−a at u,v, with odd paths forbidden, shifted by two. Thus the first possible relative contribution is at homological index plus one at least vc(J−a)−1+2≥vc(J). This proves the reduction.

One sufficient case of generation occurs if some u∈N lies in every maximum independent set of U. Then vc(U−u)=h. Passing from M_u(U) to M(U) via the two-terminal helper gives relative vanishing through degree h−1, so that single image suffices. Also if any such u has degree at most one its image suffices immediately.

## Limits of a proposed proof of generation

One could try to replace the sum of images by the image of the union of the complexes M_u(U). Intersections require care. Even for two members v,w of a minimal independent transversal N, η(M_v(U)∩M_w(U)) can fall below h in the following exploratory computation.

Use the eleven vertices 0 through 10 and edges
    01,05,12,16,(1,10),23,35,49,45,56,68,(7,10),(9,10).
The set N={0,3,9} is a minimal independent transversal of the maximum independent sets. The diagnostic termwitness.py lists them and computes h=6. Holding 3 and 9 to capacity one gives reduced binary homology of rank one in degree four. Holding all three marked vertices to capacity one gives the same ranks. The full complex is acyclic in this example, so it is no obstruction to generation itself.

## Other diagnostics

The join of two ordinary matching complexes, one for each packing layer, would give another Hall argument if twice the η of the ordinary matching complex always reached vc. On the circulant graph on the residues modulo 13 with step sizes ±1 and ±5 this fails. It is triangle-free, vc=9, and match.py reports reduced binary homology of rank one in dimension three for its ordinary matching complex. The actual M still meets the target in the exploratory calculations. With input g2.txt, morse.cpp enumerates 1,810,446 faces, then successively pairs by toggling one edge, keeping only previously unmatched faces. Over the binary field it computes Morse boundaries by following the resulting gradient paths. These are exploratory tools, not independent certificates. The raw implementation uses at most 27 graph edges, and has a rough memory and gradient-depth cap. The random sampling script fuzzmorse.cpp used 20,000 trials including skipped cases and possible repeats, alternating between no terminal and a random terminal. It did not report a lower-bound failure. No inference at arbitrary order follows.
