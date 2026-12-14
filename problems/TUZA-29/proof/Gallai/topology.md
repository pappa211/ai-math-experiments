# A critical graph defeating a projected matching-complex bound

TUZA-29. Ordinary argument with one finite integer homology certificate. No disproof of either packing inequality is claimed.

## Projection and question

Fix a partition of the vertices of a finite simple graph into two triangle-free sets. Each triangle has exactly one internal side, called its color, and gives a link between its two crossing sides. Write L for the resulting graph on crossing sides. Each color class is a matching. Also L is triangle-free. Three pairwise incident crossing sides must form a star. The three links of a link triangle would then give a triangle among leaves in the same part. A triangle packing of the original graph is exactly a rainbow matching of L.

Write M(L) for the simplicial complex of matchings, with graph edges as vertices. Over a field let η be the least q with nonzero reduced homology in degree q−1 and use infinity for a complex with no such group. A natural topological Hall approach would try to lower bound η of the link graph on each palette by half the covering cost of its triangles. In particular the full palette would need 2η≥τ. Even this one test fails in every characteristic, under the following restrictions simultaneously.

* The underlying simple graph has 80 vertices, has no four-clique, and is connected through triangles sharing sides.
* Every single deletion from its triangle family reduces the covering number by one.
* Every color occurs twice. Each crossing side occurs twice or four times.
* The graph has τ=87 and ν=84. For the specified projection, η≤43.

Thus the defect survives repeated colors and deletion-criticality. The claim concerns this projection on the full list. It leaves open methods that select a different cut or discard some links while targeting the original packing budget.

## Construction

Use residues modulo 13. Let D be the 4-regular simple graph with steps ±1 and ±5. Its two Hamilton cycles are denoted by their positive step sizes. No two allowed steps sum to an allowed step, so D is triangle-free. In an Euler circuit v of length 26 put

    v_(2j)=6j,   v_(2j+1)=6j+1    modulo 13.

Thus the boundary edges B_i=v_i v_(i+1) run alternately by steps 1 and 5. Each edge occurs once. Indices i below are modulo 26 and j modulo 13.

Add distinct points w_i and one point h to the 13 original points. In this part of size 40 add the edges

    R_i=v_i w_i,    S_i=w_i w_(i+1),    U_j=h w_(2j).

The resulting graph is triangle-free. Consecutive w points have distinct neighbors among the v points, and h has independent neighbors. Use the following squares, recording their edges in cyclic order.

    O_i = (B_i, R_(i+1), S_i, R_i)
    I_j = (S_(2j), S_(2j+1), U_(j+1), U_j).

In the other part make 40 independent apexes. One apex joins exactly the vertices of D. Each square receives its own apex joined exactly to its four corners. These are all the edges. Each triangle consists of one apex and one rim edge in its assigned graph. This follows since the squares are induced and the first part is triangle-free. It also excludes four-cliques. The projection has the disjoint union of D and 39 four-cycles as its link graph. Each internal edge belongs to exactly two assigned graphs, hence is a color used twice. The triangles are connected by common spokes within each assigned graph and by common rims between them.

## The base cost

Pay one for a chosen spoke and split each paid rim cost into half for each of its two apexes. At the apex over D, let X be the set of endpoints of unpaid spokes. The edges of D[X] must all be paid. Their number e(X) gives a local charge at least

    13−|X|+e(X)/2 = 13−|δ(X)|/4,

where δ is the cut in D. For step d let m_d count edges of its Hamilton cycle with both ends on the same side of this cut, including edges entirely outside X. Both m values are odd. Multiplication by 5 interchanges the two cycle types because 25=−1 modulo 13.

If m_1=1 then m_5=5. Indeed a length-five window of consecutive step-one edges has ends of the same color exactly when it contains an odd number of same-color edges. Exactly five windows contain the unique such edge. If m_1=3 then m_5≥5. To see this, let a≤b≤c be the three cyclic gaps between those three exceptional step-one edges. Then c≥5 since the gaps sum to 13. A window containing at least two exceptions contains the pair separated by a or that separated by b. The number of such windows is

    (5−a)₊ + (5−b)₊ − (5−a−b)₊ ≤ 5.

The exceptions contribute 15 incidences in total. Each window containing two or three exceptions contributes two more incidences than its parity, proving the bound. These cases and the symmetry show m_1+m_5≥6, with equality only at (1,5) and (5,1). Consequently |δ(X)|≤20 and the local charge is at least eight.

Equality forces the paid B edges to be exactly D[X]. If b_d counts those paid edges of step d then m_d=13−2|X|+2b_d by counting around its Hamilton cycle. Hence equality implies |b_1−b_5|=2. Examples with exactly two paid edges of either prescribed step are available. Take X={0,2,4,6,8,10}, whose internal edges are 0–8 and 2–10 of step five. Multiply by 5 to interchange the steps. Translating makes one of the two edges equal any specified edge of that step.

## Square charges

Use each edge symbol also for the 0 or 1 flag that its rim is paid. In a square with cyclic flags p,q,r,s, the unpaid edges require spokes at a vertex cover of their subgraph. Its minimum size is the larger of 2−p−r and 2−q−s. Indeed two opposite unpaid edges require two spokes, while any nonempty set with no such pair is covered by one. Adding half the paid rim count gives the exact minimum local charge

    2 + |p−q+r−s|/2.

Choose signs on these imbalances as follows.

    d(O_i) = (−1)^i (B_i + S_i − R_i − R_(i+1))
    d(I_j) = −S_(2j) + S_(2j+1) − U_(j+1) + U_j.

Their sum is b_1−b_5. Each nonboundary edge occurs with opposite coefficients at its two squares. Thus the cost is at least 8+39·2=86. Equality would require zero imbalance in every square and nonzero total imbalance at the boundary, impossible. Cost 87 is attained by buying only spokes. In D leave unpaid the independent set {0,2,4,6}, and in each square buy two opposite spokes.

## Every individual triangle deletion

For a triangle at the base apex delete its requirement and choose a six-element X as above for which the deleted rim is one of the two internal edges. Buy the seven spokes outside X and the other internal edge. Two spokes in each square suffice, giving 86.

For the other deletions use the directed graph on squares with one arc for each nonboundary rim, from its negative occurrence to its positive occurrence. It is strongly connected. The U edges give a directed cycle on the I squares. There is a walk from I_j to O_(2j) along S_(2j), then to O_(2j+1) along R_(2j+1), then back to I_j along S_(2j+1).

Suppose the deleted triangle belongs to square F and has rim e. Let σ be the opposite of the coefficient of e in d(F). Choose a six-element X as above whose two internal edges both have coefficient σ at the boundary. Buy these two boundary edges and the seven base spokes outside X. This gives base charge eight. Start at one of the two boundary squares with a paid edge. Take a simple directed path to F using the displayed directions if σ=1 and their reversals if σ=−1. A length-zero path is allowed. Pay each rim indexing a path arc. Its contribution moves one unit of signed imbalance σ from the tail to the head. Thus the final square imbalances consist of one unit σ at F and one at the second boundary square, with addition if they coincide. In particular their absolute values sum to two.

The missing rim e is unpaid. If it is a boundary edge its sign is wrong for selection. If it is an internal edge, it would point away from F in the path orientation. Paying minimum square spokes before the deletion would therefore give cost 87. At F one can now save one spoke. In the local vertex-cover formula the side of the maximum corresponding to e and its opposite is strictly larger because the sign of e is opposite the nonzero imbalance. Removing the requirement on unpaid e lowers that maximum by one. This gives 86 after deletion. Since one purchase always restores a deleted triangle, all these values are exact.

## Packing

Each triangle uses two spokes of one apex, giving the upper bound 6+39·2=84. At O_(2j) choose the two R edges, at O_(2j+1) choose its B and S edges, and at I_j choose S_(2j) and U_(j+1). These are opposite edges within each square and no rim is used twice. All step-one edges of D are still free, so choose six disjoint edges of that Hamilton cycle at the base apex. This attains 84.

## Integral homology witness

For an oriented matching [e₁,…,e_k] take the alternating deletion boundary and index graph edges by their lexicographically increasing endpoint pairs in {0,…,12}. A 3-cycle of M(D) is the join product of the following four reduced zero-cycles, where parentheses denote single graph edges.

    ((0,5) − (0,1))  *  ((2,7) − (2,3))
       *  ((4,12) − (4,9))  *  ((10,11) − (6,11)).

All four supports use disjoint sets of graph vertices. The file certificate.py constructs an integer cocycle on the 4-edge matchings with pairing 1 against this cycle. Its final verify function checks vanishing of the boundary of the cycle, vanishing of the coboundary on every 5-edge matching, and unit pairing. The calculation uses exact integers and fractions. The pair proves nonvanishing in degree three over every field.

Each M(C₄) consists of two disjoint intervals and has a reduced zero-cycle with integral pairing one, by choosing a point from each interval with opposite signs and the indicator of one interval as cocycle. For disjoint graph components the matching complexes join. Joining the cycles and multiplying the corresponding cochain evaluations on concatenated simplices gives an integral pairing one in degree 3+39=42. The resulting cochain is zero on tuples of component sizes other than (4,1,…,1). Its coboundary vanishes because a boundary contributing to the prescribed sizes can only delete one extra element in one factor, where the factor cocycle vanishes on the alternating sum. Thus η≤43 in every characteristic.

The checks run from the campaign root.

    python3 proof/Gallai/certificate.py
    python3 proof/Gallai/cap.py

Only the unit pairing uses computation in the argument. The auxiliary cap.py tabulates the base extremizers and searches for the deletion covers by circular dynamic programming. The cost and criticality proofs above do not depend on that search. No claim of Lean verification is made.

## Remaining question

For a partition as above let Ω be the full set of colors, and write L[Y] for the graph retaining only links of colors Y. A more flexible sufficient condition for a fixed graph is the existence of an admissible partition with

    |Ω∖Y| + η(M(L[Y])) ≥ ⌈τ/2⌉   for every Y⊆Ω.

The topological Hall theorem with deficiency would then give a rainbow matching of the required size. The given partition fails already at Y=Ω. In contrast to the stronger local bound, the displayed condition charges one full unit per discarded color, and the partition can vary. For instance in the present graph moving a single original D vertex into the apex part preserves admissibility because the apexes are independent. This changes the projection at multiple apexes simultaneously. The effect on the displayed minimum is unproved. Graphs without a partition into two triangle-free vertex sets still require a separate argument.
