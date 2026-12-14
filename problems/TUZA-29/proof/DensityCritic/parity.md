# A pair-avoidance obstruction via skew matrices

TUZA-29 • 14 December 2026 • ordinary argument pending review

Consider a finite set of labels and a collection of nonempty disjoint pairs of subsets (A_i,B_i), indexed by i. The subsets A_i and B_i must be disjoint for each fixed i. Distinct indices may share labels. A packing selects indices and, at each selected i, one label from each of A_i,B_i, without repeating any label. Assume at least one index has both subsets of size two.

**Proposition.** There exist two labels such that every maximum packing uses at least one of them.

**Proof.** Take a vector space with basis e_x indexed by labels over the rational function field in algebraically independent coefficients t_i, a_{ix}, b_{iy}. Put
\[
 u_i=\sum_{x\in A_i}a_{ix}e_x,\qquad
 v_i=\sum_{y\in B_i}b_{iy}e_y,\qquad
 \omega=\sum_i t_i u_i\wedge v_i .
\]
The largest d with the dth exterior power of ω nonzero is the maximum packing size. Indeed each nonzero term chooses different indices and distinct labels as required. A chosen packing contributes its particular monomial with a sign times d!, with no cancellation since the individual coefficients record the indices and choices. This argument also works on removing indices or projecting out labels.

For a bivector η let its support W be the span of its contractions with covectors. A change of basis puts η in the form of a sum of d disjoint pairs of basis vectors wedged together, by elimination of one nonzero alternating entry and induction. Then dim W=2d and η to the dth power spans the top exterior power of W. In particular, two basis vectors can be projected out while keeping d unchanged precisely when their images in the quotient by W are independent.

Suppose every two labels can be avoided in a maximum of size d. Fix i with |A_i|=|B_i|=2. Omit its summand and call the resulting bivector η, whose dth power still survives, by avoiding A_i. Write W for its support. Both A_i and B_i are individually independent modulo W, since projecting out either pair permits a maximum excluding i. This holds over the smaller field omitting all coefficients specific to i. Thus u_i,v_i are independent modulo W over the full field. Indeed, a nonzero choice from the first projected pair and an independent one from the second exist, and the generic coefficient monomial for that choice does not cancel. But now
\[
 \omega^{d+1}=(d+1)t_i\eta^d\wedge u_i\wedge v_i\ne0,
\]
a contradiction.

**Application.** Suppose every triangle of a nonempty graph belongs to one of a list of four-cliques, each with two opposite private edges (edges used only in triangles of that clique). Use as labels all remaining edges and as A_i,B_i the two opposite pairs on the remaining four-cycle of clique i. Every triangle of a clique uses a private diagonal and one edge of each opposite pair. Every such choice gives a triangle and at most one is packable within a clique. Different cliques have no triangle in common by privacy, so the model is exact. Pair avoidance is impossible. More generally the same conclusion holds for any decomposition of all triangles into groups with at most one triangle selectable per group, whose intergroup conflicts consist precisely of label overlaps, and whose possible label pairs in each group form a complete bipartite graph with a two-by-two group somewhere. This argument alone gives no exclusion when a further group has more complicated conflicts.
