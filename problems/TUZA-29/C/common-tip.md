# A half-cover theorem for common-tip pair constraints

Let P be any maximum edge-disjoint triangle packing in a finite simple graph G. Let B be its edge set and H the graph with the unused edges E(G)∖B. Since P is maximal, H is triangle-free. For any subfamily J of P, suppose each i in J has an indicated base edge a_i b_i, center c_i (the third vertex on i), and chosen private tip d_i outside i, where a_i d_i, b_i d_i are in H. This lemma does not require uniqueness of the indicated base or tip, or any hypothesis on P∖J. A spoke is either edge c_i a_i or c_i b_i.

For each pair of vertices d,x let D(d,x) be a graph on the spokes xc_i with d_i=d and x an endpoint of the base of i. Join two such spokes when c_i c_j belongs to H. These graphs partition the 2|J| spokes. The two spokes of an owner are mates. For each edge of D(d,x), the triangle xc_i c_j will be called its cross triangle.

**Theorem.** The disjoint union D of the graphs D(d,x) has a vertex cover of size at most |J|. Equivalently, the cross triangles can be covered using at most |J| spokes.

**Two-step restriction.** Fix d. Suppose an owner with base xy and center c has a neighbor with base xz and center p at x, and a neighbor with base yw and center q at y, in these graphs. Then p=q or z=w.

Indeed, if both equalities fail, delete the three owners. Insert the two cross triangles xpc and ycq, and the two private triangles xzd and ywd. Each cross triangle uses two different freed spokes and one H-edge. The two H-edges are different since p≠q. The private triangles use the two outer bases and four distinct H-edges to d. None of these H-edges can be either cross H-edge as none of p,q,c equals d. Thus four triangles have replaced three, contrary to maximal cardinality.

**Odd-cycle restriction.** Every odd cycle of D contains a spoke whose mate is isolated in D.

All edges of the cycle lie in some D(d,x). In fact no cycle of length at least four can have every mate nonisolated. Label its distinct spokes xc_i in cyclic order and their bases xy_i. The c_i are pairwise distinct, and so are the y_i, by edge-disjointness of P. No c_i can equal any y_j, for the same reason. Suppose every mate is nonisolated. At y_i choose a neighboring owner k_i with base y_i w_i, center q_i and tip d. The two-step restriction applied at xy_i, separately to the two cycle neighbors, gives

    q_i = c_(i−1) or w_i = y_(i−1)
    q_i = c_(i+1) or w_i = y_(i+1).

Consequently k_i has base y_i y_(i+ε_i) and center c_(i−ε_i) for a sign ε_i in {−1,+1}. Direct the cycle vertex i towards i+ε_i. Two consecutive vertices cannot point at each other. They would require the same base y_i y_(i+1) for owners with distinct centers c_(i−1) and c_(i+2). Thus all directions agree. Reverse the order if needed so that k_i has base y_i y_(i+1) and center c_(i−1).

Now remove the distinct owners k_i. In their place insert all triangles y_(i+1)c_(i−1)c_i. The two spokes they use are freed from k_i and k_(i+1), respectively. Each freed spoke is used once. The remaining edge c_(i−1)c_i lies in H by the original cycle, and these edges are distinct. Add also one private triangle y_i y_(i+1)d of a removed owner. Its base is still unused and the two edges to d are disjoint from the H-edges of all inserted cross triangles since no c_j equals d. This augments P, a contradiction. Finally D(d,x) has no triangle because its centers would form a triangle in H. The odd-cycle restriction follows.

**Proof of the theorem.** For every mate pair with at least one isolated member choose the other member into the cover, choosing either if both are isolated. Remove these pairs. The remaining induced graph is bipartite by the odd-cycle restriction, and each connected component can be covered by its smaller color class. This costs at most one per removed pair and half of all remaining vertices. The total is at most |J|.

**Scope.** The cross triangles here are only the specified pair constraints. Independently of any subsequent classification the theorem puts no requirement on other triangles. The proof works for arbitrary subfamilies, using only the maximum packing property of P, and requires no common vertex of the owners.
