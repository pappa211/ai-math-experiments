# A. Reconstruction of the incident-edge reduction

TUZA-29, 2026-12-13. Mathematical proof, not kernel checked. Reconstructed from the statements relayed by the coordinator. The coordinator supplied the distinction between the two initial seed rules after the reconstruction. All claims below are conditional on the listed hypotheses.

## The target and reduction

For a finite simple graph J write ν for the largest number of edge-disjoint triangles and τ for the least number of physical edges meeting all triangles. Tight means τ = 2ν. Consider the following assertion.

> In every tight graph L satisfying Tuza on all its edge-subgraphs, if ax,bx are distinct edges with ab absent, some maximum packing avoids both ax and bx.

If the assertion holds, ordinary Tuza follows. In an edge-minimal strict failure G, writing k = ν(G), deleting one edge z gives τ(G) ≤ τ(G−z)+1 ≤ 2ν(G−z)+1 ≤ 2k+1. Thus τ(G) = 2k+1, and G−z is tight of rank k. Take any triangle abx and z = ab. The asserted maximum in G−ab avoids the other two sides, so can be enlarged by abx, impossible.

Assume the assertion fails, choosing a failure L with as few edges as possible. Denote e = ax, f = bx, F = L−{e,f}, h = ν(L), m = h−1. Then ν(F) ≤ m and τ(F) ≥ 2h−2, so F is tight of rank m. A page on e has tip p and legs A = {ap,xp}, both present in F since ab is absent. A page on f has tip q and legs B = {bq,xq}. Every minimum cover C of F leaves at least one page unpaid on each mark, else C plus the other mark suffices to cover L. The unpaid tips can be chosen distinct, else there is just one common unpaid tip p on both marks and C plus xp suffices. In particular m ≥ 1, since otherwise the two distinct-tip pages could be packed in L with h = 1.

For every page on e, the two legs A can be avoided by a maximum packing M_A of F. Indeed they are incident at p with nonadjacent far endpoints in the smaller tight graph F. The corresponding statement holds for M_B. For any p ≠ q, no maximum of F avoids both pairs, because the two pages are edge-disjoint and could both be appended. These assertions hold for every available pair of distinct tips, independently of whether the corresponding pages are unpaid. In particular τ(F−A),τ(F−B) ≤ 2m−1, since otherwise a smaller tight graph of rank m avoids the opposite leg pair by the target's minimality.

## Defect of actual deletions

Every z of L satisfies ν(L−z) = h and τ(L−z) = 2h−1. The lower bound on τ follows by restoring z, and hence the rank by hereditary Tuza. If z is a mark the upper bound follows by covering F and the other mark. Otherwise equality at 2h would produce a smaller tight failure, since a maximum avoiding both marks still cannot exist.

For every nonempty packing W in F with w members,
    
    τ(L−E(W)) ≤ 2(h−w)−1.

Here E(W) is the union of its actual sides. A packing after deletion can be enlarged by W. If the displayed estimate fails, the residue is tight of rank h−w, and avoids the marks at this rank by minimality. Appending W contradicts the choice of L. For one member U the lower bound by buying U costs just three edges, so

    ν(L−E(U)) = h−1,    τ(L−E(U)) = 2h−3.

In particular the proposed defect-one assertion is true for every U in F, with no maximum-extension assumption. For a larger W one may conclude only the stated upper bound by this proof. Separately, for any U in F the analogous three-edge bound and hereditary Tuza in F give ν(F−E(U)) = m−1, so U does extend to a maximum there.

## Directed exchange

Fix distinct p,q and any M_A,M_B as above. Form the bipartite graph with left side M_A and right side M_B, joining triangles which share an actual edge. Common triangles give isolated paired vertices. For every set of right vertices its left neighborhood has size at least that set's size, since otherwise exchanging the neighborhood would enlarge the left maximum. Hence a perfect matching exists. Index its paired vertices (U_i,V_i), and draw i → j when V_i meets U_j in an edge.

A set I closed under outgoing arcs gives a legal maximum by taking V_i on I and U_j elsewhere. Set S = {i : U_i meets B} and T = {i : V_i meets A}. Both are nonempty. If no directed path from S to T existed, the forward closure of S would give a maximum avoiding both A and B. Thus there is such a path for every perfect matching of the intersection graph. In particular one undirected connected component contains both sorts of blockers. This does not imply both sorts lie in one strongly connected component. Reversing the two packings and their roles reverses the graph.

## Hall allocation

Take any maximum M of F and any minimum cover C of F. Give each triangle of F an arbitrary label from its physical intersection with C. For X ⊆ C let R be the packed edges belonging to at least one triangle with label in X. Let D be the whole members of M contained in R and W = M ∖ D. The edges

    (C ∖ X) ∪ (R ∖ E(D))

cover every F triangle touching E(W). A triangle with a label in X touching W has its edge of contact in R ∖ E(D). All others meeting W have their label retained. The residue F−E(W) has rank at most |D|, by appending W. Thus

    2m ≤ 2m−|X|+|R|−3|D|+2|D|,
    |X| ≤ ∑ over U∈M of min(2, |R∩E(U)|).

This capacitated Hall condition gives an injection g from C to packed edges such that c is assigned to an edge belonging to a triangle labelled c, and each U has exactly two assigned edges. Explicitly use source to labels of capacity 1, label to each adjacent packed edge of capacity 2m+1, packed edge to its owner of capacity 1, owner to sink of capacity 2. For a cut with source-side labels X and no large arc crossing, the adjacent edges R must stay source-side. Each owner contributes at least the above minimum, and the source contributes 2m−|X|. Thus an integral flow of size 2m exists. Every owner receives two units. Denote its sole unassigned edge by u(U).

## Two closure rules

Fix any such labels and allocation. Given a set R of packed edges, put D = {U : E(U) ⊆ R}, W = M ∖ D and X_R = {c : g(c) ∈ R}. Close under the following basic implications.

* Whenever u(U) is reached, include all of U.
* Whenever g(c) is reached, include all packed edges on F triangles labelled c.

At a fixed point |X_R| = |R|−|D|. Also any c ∈ C on a packed edge belongs to R if g(c) belongs to R. Indeed minimality of C gives a private triangle paid only by c, whose label must be c.

First rule for the marks. Seed all packed edges outside C occurring on pages of either mark. If such a page touches W, take a packed leg on W. If unpaid as an individual edge, it was seeded. If it is a label in C, it either remains in C ∖ X_R or lies in R by the private-triangle observation. In each case the page is covered by (C ∖ X_R) ∪ (R ∖ E(D)).

Second rule for the marks. Seed only the packed edges on pages missing C altogether. Extend the labelling, choosing any C leg on every marked page meeting C. Extend the second basic implication to include these additional labelled triangles. No change is made to the allocation obtained from F. In particular a C edge on an unpacked spoke has its assignment in F even though the spoke itself can never enter R. A paid page meeting W either retains its chosen label or has its W contact in R by the extra implication. Unpaid pages touching W are covered by the seeds. This rule uses fewer seeds but extra arcs and is a separate closure.

In either case the same displayed purchases cover all triangles of L touching E(W). If W ≠ ∅, adding a cover of the remaining actual graph costs in total at most

    2m − |X_R| + |R| − 3|D| + 2(h−|W|)−1 = 2h−1.

Hence every closed superset of the seeds is the whole E(M), for either rule and every legal choice. These are reachability statements, not exchanges.

## A weaker propagation rule which still must fill M

The proof works with a choice of just one contact at a time. Start R empty. Close under the unassigned-edge implication. If a triangle of L touching W remains unpaid by (C ∖ X_R) ∪ (R ∖ E(D)), add **any one** of its edges on W and iterate. The new edge is outside R. No arcs for other contacts are needed. A contact paid during one iteration may be lost when its member enters D, so all lost triangles are tested again after each change. A terminal proper region is impossible by the same cost. The claim holds for every order, every contact choice and every C,M,g. Equivalently, fix any nonempty W ⊆ M and any set Y ⊆ E(W) containing all u(U) for U ∈ W. There must be a triangle T of L with

    ∅ ≠ E(T)∩E(W) ⊆ Y,   g(E(T)∩C)∩Y = ∅.

Otherwise take R = E(M) ∖ Y. The complement's full members are exactly M ∖ W, its unassigned-edge condition holds, and every lost triangle is paid, a contradiction. This form uses every actual C edge on T and does not require choosing a mark-page label.
