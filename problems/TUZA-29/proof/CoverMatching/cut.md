# Cover projection and a cut inequality

Ordinary proof, 14 December 2026. This work does not prove an integral packing bound.

Let H be any finite family of triples of points. Its resources are the unordered pairs in its triples. Write C for a minimum cover by pairs, U for the remaining resources, and q=|C|. A member is private, neutral or red according as it uses one, two or three C resources. Membership of each resource in C is global. In a graph instance use the family of all its triangles. No K4 or triad exclusion is assumed in the following inequalities.

## Direct fractional saturation

There are nonnegative weights x on members with total weight exactly 1 at every C resource, and with
\[
   \sum_{T\text{ private through }u} x_T + 4\sum_{T\text{ neutral through }u}x_T \le 2
\]
at every U resource u. By finite linear programming duality, infeasibility would give real prices a_c on C and nonnegative prices p_u on U with
\[
 \sum_{c\in C}a_c>2\sum_{u\in U}p_u,
\]
and with a_c≤p_u+p_v on private members cuv, a_c+a_d≤4p_u on neutral members cdu, and a_c+a_d+a_e≤0 on red members cde. For any t>0, unbuy all c with a_c>t. Every newly missed member has some u with p_u>t/2, so buying all such u restores coverage. Minimality implies the number unbought is at most the number bought. Integrating over t gives ∑max(0,a_c)≤2∑p_u, a contradiction.

When there are no red rows, use x_T/2 on private members and x_T on neutral members. This gives a fractional packing of total weight q/2. At a U resource the load is at most 1 minus the incident neutral weight. At a C resource the load is 1 minus half the incident private weight. Rounding this selection is open here. This linear programming argument does not use the geometry of pairs.

## Projected graph

For D⊆C put a graph J_D on U, projecting each private member with C resource in D to an edge and each neutral member with both C resources in D to a singleton loop. Red members contribute nothing. A fractional vertex cover of J_D has nonnegative weights summing to at least 1 on each edge and weight at least 1 on any vertex with a loop. Let its minimum cost be t_D.

For each point cut X write δ_X(E) for the subset of a set E of pairs crossing X. For any half-integral cover of J_D with weight-1 set A and weight-½ set B,
\[
    |\delta_X(D)|\le |A|+\min\{|\delta_X(B)|,|B|-|\delta_X(B)|\}.
\]
In fact unbuy δ_X(D). This cannot unbuy all three pairs of a red member. Every newly uncovered neutral member is hit by A. Every newly uncovered private member either hits A or has both its U pairs in B, one crossing X and one internal. Buying A and either the crossing or internal pairs of B suffices. Use minimality of C.

There is always an optimum of this half-integral form. Truncate weights to 1 and, with s uniform in (0,½), round values below s to 0, above 1−s to 1 and others to ½. Each edge and loop remains covered. Expected cost is the original cost. Hence
\[
    t_D\ge \max_X |\delta_X(D)| > |D|/2\qquad(D\ne\varnothing).
\]
The strict inequality follows by a uniform random cut, since its expectation is |D|/2 and an empty cut can occur. Moreover, if D is bipartite the projected edges go between the two types of U resources, crossing and internal in a bipartition of D. The projection is then bipartite after paying for the loops. These inequalities retain all red members in the original minimum-cover hypothesis while omitting them entirely from the projection. A matching in this projection may reuse C labels.

## Weighted form with bounded prices on U

Let y≥0 on the resources satisfy ∑_{e in T} y_e≥1 on every private and neutral member. There are no inequalities for red members. Assume y_u≤½ on U. Then
\[
     \sum_{c\in C}(1/2-y_c)_+ \le \sum_{u\in U} y_u.
\]
In particular ∑ y_e≥q/2.

For any h in (0,½) choose a cut X. Unbuy the crossing c with y_c<h. Buy every internal u with y_u>½−h. No red member loses all three purchases. If a neutral member loses both C purchases, its U resource is internal with weight greater than 1−2h. If a private member loses its C purchase, one U resource is crossing and has weight at most ½, so the other is internal and has weight greater than ½−h. This gives a cover. Independently taking a uniform cut and uniform h in (0,½), the expected numbers of purchases lost and gained are the left and right sides above, proving the claim.

These arguments are ordinary and have not been independently reviewed. The weighted conclusion deals with fractional packings, or equivalently fractional covers, under its stated upper bound on prices. It does not imply the integral mixed-member packing target. In particular, the originally suggested private-only rainbow matching statement already fails for K4-free graphs by the Clebsch cone in the earlier campaign synthesis.

## Intersection of the two projected matching polytopes

Suppose there are no red members. For P=C or U let M_P be the convex hull of incidence vectors of subfamilies with pairwise disjoint P resources. This is an ordinary graph matching polytope because every member projects to one or two P resources. A singleton can be represented by joining its vertex to a fresh leaf. Then
\[
     \max_{x\in M_C\cap M_U}\sum_T x_T\ \ge\ q/2.
\]
Indeed each polytope is downward closed in the nonnegative orthant, so the left side equals the maximum of ∑ min(x_T,y_T) over x in M_C and y in M_U. Writing each minimum as the minimum over 0≤w_T≤1 of w_T x_T+(1−w_T)y_T and applying finite-dimensional minimax gives the minimum over w of
\[
   \max_{x\in M_C}\sum_T w_Tx_T+
   \max_{y\in M_U}\sum_T (1-w_T)y_T.
\]
For a fixed w greedily take rows in nonincreasing w order with disjoint C projections and assign each chosen C resource its row's weight. Do the same on U with weights 1−w. All unassigned resources get zero. Every row T meets a C resource of price at least w_T and a U resource of price at least 1−w_T. For uniform t in [0,1], buy C resources of price at least t and U resources of price at least 1−t. This always covers, so q is at most the total price. That price is at most twice the displayed expression because each greedy selection is feasible for its indicated matching problem. This proves the bound.

The two distributions of projected matchings have common row marginals. They need not be the same distribution. Their intersection has not been shown integral. Unlike the partner theorem, this statement concerns the two full projections and does not assign representatives to particular labels.
