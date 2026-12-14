# Matchings of the partner pairs

Ordinary argument, 14 December 2026, building on the coordinator's threshold in B/represent/selection.md. This is a fractional statement with an integral matching polytope. There is no assertion that a single assignment represents every label, or that its members can be split between two packings.

## Claim

Let H be any finite family of triples of points. The resources are the two-element subsets in these triples. Let C be a minimum cover by resources and U the unbought resources. Assume no member of H has all three of its resources in C.

For each c in C and each T in H containing c, form an edge in an ordinary graph L between the other two resources of T. Label this edge c. Let b be 1 on C and 2 on U. Then there is a probability distribution on integral b-matchings of L in which the expected number of edges of each label c is one. A b-matching here may repeat an edge, with all multiplicities counted towards the degrees.

It suffices more generally that the graph consisting of the bought edges occurring in all-bought members has a point cut crossing a suitable set of discounted labels, with the other crossing probabilities kept fair. A precise variant is given below.

## Dual statement

For every choice of nonnegative numbers a_c put weight a_c on each edge of L labelled c. We shall prove that the maximum weight of a b-matching is at least the sum of the a_c. This suffices by separation. The convex hull of the vectors of label counts, one coordinate per c, is compact and downward closed in the nonnegative orthant, by independently thinning edges of each label. A separating price vector for the all-ones vector may therefore be taken nonnegative.

Use Edmonds' b-matching polytope theorem in its uncapacitated-edge form. Besides nonnegativity the inequalities are the degree bounds b(v) and the internal-edge bounds (b(W)−1)/2 for every vertex set W of odd b-sum. Thus it suffices to prove
\[
    \sum_{c\in C} a_c\le
    \sum_v b(v)y_v+\sum_W(b(W)-1)h_W
\]
for nonnegative prices y,h satisfying
\[
    a_c\le y_l+y_f+2\sum_{W\supseteq\{l,f\}}h_W
\]
for every edge lf labelled c. We may assume that the positive h sets are laminar. Here is the uncrossing detail. Among optimal prices minimize first the sum of |W|(n−|W|)h_W, then the sum of |W|h_W, with n the number of resources. Odd singleton sets have no edge constraint and zero objective cost and can be discarded, making existence immediate by compactness. For crossing sets A,B shift the common positive amount s=min(h_A,h_B) from both. When their intersection has odd b-sum, shift s to both the intersection and union. Internal edge contributions do not decrease, the cost is unchanged, and the first auxiliary sum falls by 2s|A∖B||B∖A|. Otherwise shift s to both differences and add 2s to y on the intersection. Again no edge contributions decrease and the cost is unchanged. The first auxiliary sum falls by 2s|A∩B||V∖(A∪B)|, possibly zero, and the second falls by 2s|A∩B|. Newly arising odd singleton terms may simply be discarded. This proves laminarity.

## Adjusting prices

Set
\[
 p_v=y_v+\sum_{W\ni v} h_W.
\]
The bound on each edge lf becomes
\[
 a_c\le p_l+p_f-\sum_{W:\,|W\cap\{l,f\}|=1}h_W.
\]
Starting with p, process the positive sets W by increasing size. Pick one member of W of minimum current price, resolving ties arbitrarily, and subtract h_W from that member alone. Call the resulting nonnegative prices r. Their sum is the sum of p minus the sum of h. The desired bound is now
\[
   \sum_{c\in C}a_c\le\sum_{c\in C}r_c+\sum_{u\in U}(p_u+r_u).
\]

For any edge lf labelled c,
\[
   a_c\le 2\max(r_l,r_f). \tag{1}
\]
In fact all deductions coming from a set containing just one endpoint can be charged to the displayed separating-set sum. All such deductions precede any from sets containing both, by laminarity. Subsequent deductions from a common set can only lower a currently cheaper endpoint, preserving the maximum. In addition,
\[
   r_l>p_f\quad\Longrightarrow\quad a_c\le r_l+p_f. \tag{2}
\]
Indeed in that case l is never chosen for a deduction on a common set, and all its deductions can be charged to the separating sum.

## Threshold and cut

At each t>0 let S consist of labels c with a_c−r_c>t and a_c>2t. Choose a uniform random two-coloring of the points. Delete every label in S with r_c≤t, and every other label in S crossing this cut. Buy every u in U with r_u>t, and in addition every internal u with r_u≤t<p_u.

A member with its only bought resource c deleted has a partner of r-price exceeding t by (1). For a member with two deleted resources c,d suppose that its third resource u was not bought. Then r_u≤t. Applying (1) to c and d separately gives r_c,r_d>t. Both c and d therefore cross the cut, so u is internal and p_u≤t. Applying (2) twice gives
\[
    a_c\le r_d+t,\qquad a_d\le r_c+t,
\]
contradicting the two strict inequalities defining S. This proves coverage in the stated setting.

The expected number of deletions is at most the expected number of purchases, by optimality of C. Integrating over t, each resource of U costs (r_u+p_u)/2. As in the coordinator's argument, the integral of the probability of deleting c is max(0,a_c−r_c)/2. In detail, write q=a_c−r_c. If 0<q≤r_c then deletion has probability one half up to q. If q>r_c it has probability one half up to r_c and one from r_c to (q+r_c)/2. For q≤0 the probability is zero. This gives the desired bound.

## Extension and exact gap

If a member has all three resources c,d,e in C and is missed at threshold t, some deleted e is internal, thus r_e≤t. As above, (1) forces both of the others to have r-price over t and to be crossing. Equation (2) forces p_e>t. The possible failure thus requires r_e≤t<p_e, with the other two bought resources high and both crossing.

For a fixed dual solution and ordering, this obstruction disappears if for every t there is a point-cut distribution with every such possible low e forced to cross and every other resource whose random status is used in the expected cost still crossing with probability one half. At each t impose this condition only on e in all-bought members with r_e≤t<p_e. Such e are deleted deterministically when active. There is no restriction when no such e exist. It follows in particular that the same dual inequality is proved if there is only a single positive odd set, even with all-bought members. In this case at most one e is discounted. Conditioning a fair independent vertex coloring to separate the two endpoints of e keeps every distinct pair fair. The same observation applies when the discounted C resources in all-bought members at a given t form a matching on the ground points, by independently choosing fair cut orientations on the disjoint pairs. This condition must hold for the dual prices used in every direction a for the separation proof.

The several-discount case without a simultaneous cut is open. The positive single-set result certifies the relaxation imposing one prescribed odd-set inequality in addition to the degree bounds, by the same duality and separation argument. It does not imply simultaneous feasibility for all odd sets in the unrestricted setting.

## Geometry of the dangerous pairs

At fixed t and the same laminar price reductions, a potential violation on an all-bought triple needs e,c,d all active, r_e≤t<p_e and r_c,r_d>t. Join c and d for each such case in an auxiliary graph on high active labels. This graph is a forest.

Write W_e for the step in which e first drops to price at most t. Immediately beforehand all other resources in W_e have price greater than t, by choice of a minimum. Every subsequent set meeting W_e contains W_e, and a resource still above t cannot be chosen for a reduction in such a set because e now has price at most t. Therefore the W_e are disjoint for distinct such e.

If d lies outside W_e, the partner edge ed for label c gives a_c≤r_d+t. Indeed all deductions from e through the step W_e are on sets separating e from d. Every deduction from d is on a separating set too, since an earlier common set would be contained in W_e, and a later one cannot lower d. Thus r_c<r_d by activity. In particular c,d cannot both lie outside W_e. Orient a pair from the endpoint inside W_e toward the outside endpoint when there is one, and arbitrarily within W_e otherwise. At each vertex there is at most one outgoing edge because the W_e are disjoint and specifying e and a second resource determines a unique member. An edge internal to W_e can have no other outgoing edge from either endpoint. External arrows strictly increase the r-price. There can be no directed cycle, and an undirected cycle with outdegree at most one would be directed. This proves the assertion.

The [single-level obstruction](level.md) demonstrates why this forest alone does not complete the argument.
