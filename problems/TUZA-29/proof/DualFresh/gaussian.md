# A correlated cut for residual contacts

Ordinary lemma, 14 December 2026. This is a sufficient inequality, not an unrestricted packing proof.

In a finite graph suppose a set B of edges is bought first. Partition the remaining edges into W and U so that every remaining triangle uses at least two W edges. For u=xy in U write p_u for the number of these triangles containing xy. Let A consist of the u with p_u positive. Suppose that no two opposite edges of a K4 of the remaining graph both belong to U. In particular it suffices that the remaining graph is K4-free. Write
\[
 a_u=1-2^{-p_u}, \qquad
 L_x=\sqrt{\sum_{u\in A:x\in u} a_u^2}.
\]
Then the original cover number satisfies
\[
 2(\tau-|B|)\le |W|+\sum_{u\in A}a_u
  -\sum_{xy\in A}a_{xy}\frac{2}{\pi}
  \arcsin\!\left(\frac{a_{xy}}{2L_x}+\frac{a_{xy}}{2L_y}\right)
 \le |W|+\sum_{u\in A}a_u-\frac1\pi\sum_x L_x.
\]
For a packing P of size k one may take B to be all packed edges closing a two-edge path of unused edges, W the remaining packed edges and U the unused edges, assuming P maximal. Thus it suffices for the final two sums after |W| to total strictly less than k−|B|+2. No maximality assumption on the packing is needed for the abstract lemma.

## Proof

Use independent standard normals g_x. If L_x=0 set Z_x=g_x. Otherwise put
\[
 Z_x=2^{-1/2}(g_x-\sum_{xy\in A}(a_{xy}/L_x)g_y).
\]
Each Z_x is standard normal. On any edge xy of the remaining graph there is no common A-neighbor, since a triangle uses at most one U. Hence for xy in W the coordinate supports are disjoint and Z_x,Z_y are independent. For xy in A their correlation is the negative of the displayed arcsine argument. The probability of matching signs at correlation r is 1/2+arcsin(r)/π, by uniform angular measure in the plane of the two unit normal coefficient vectors.

Buy every W edge with equal endpoint signs. An unpaid triangle necessarily uses one U edge xy whose signs agree and a tip with sign opposite to them. Buy xy if such a tip exists. For xy in A all tip signs are jointly independent of its two endpoint signs because every tip edge to either endpoint lies in W. Two distinct tips cannot be A-adjacent by the assumption on opposite edges of a K4. Consequently, in every coordinate g_v all Z_tip have nonnegative coefficients or all have nonpositive coefficients. Negate each coordinate of the second kind so that all these linear forms become increasing. Their probability of simultaneous positivity is at least the product 2^(-p_u). This follows from positive association for increasing events of independent variables. To verify it directly, two increasing functions of one variable have nonnegative covariance by multiplying their differences on two independent samples. Induct on the number of variables by conditioning on one of them and applying the one-variable result to conditional expectations. Iterate the resulting two-function inequality for increasing indicator products. By symmetry all tips are simultaneously negative with the same probability. Thus the expected price for u is at most a_u times the probability of equal endpoint signs. Sum, use arcsin(t)≥t for t≥0 and collect the two contributions for each vertex.

## Other edge assignments

The same proof permits partitioning some triangles with one U edge into classes sharing a fixed W edge xy. Assume within such a class every U edge is of the form xz, with z its triangle's tip. Keep the opposite-edge exclusion. Buy the common W edge when some triangle of this class has both W edges crossing and would be missed. For a class of size m the probability of this extra purchase is at most (1−2^−m)/2. Indeed condition on the signs at x and y being opposite, say x positive and y negative. A tip z is independent of y, jointly with all other tips and x, because yz is a W edge. To avoid extra payment all tips need negative signs. The linear forms Z_x, −Z_z for all these tips have compatible coefficient signs if the A-neighbors of x have no common neighbor with a tip. This holds since xz lies in A and A is triangle-free. Different tips are not A-adjacent, also by triangle-freeness. Positive association as above gives the asserted bound. More precisely for each z the bound improves to (1−2^−m(1+(2/π)arcsin(−corr(Z_x,Z_z))))/2, by grouping Z_x and −Z_z as one joint event before applying positive association. If optimizing the normal coefficients on U classes alone, a weight zero is allowed for xz in a W class and the same proof applies with the zero weight. Use the maximum of these improvements within each class. No argument is made here for a W class mixing tips attached at both endpoints.

The ordinary independent cut is the estimate in ../Diamond/colors.md. The correlated version can be applied independently of any hypothesis about proper rainbow cycles.
