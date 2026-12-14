# Fixed projections can force an arbitrarily large book

TUZA-29. Ordinary argument. A side means a physical graph edge. Let C be a minimum cover of the triangles and U its complement. At each triangle mark any pair of its sides containing at least one purchase. Order all of C before all of U, and orient each marked pair forward. An assignment takes one arc from each purchase and requires distinct heads. The corresponding triangles are its representatives.

Hall's condition always holds. In the graph of marked pairs, U is independent. Every independent set is triangle-free, hence has size at most |U|. For X contained in C and its set of outneighbors N, the set (X∪U)∖N is independent. Thus |N|≥|X|. Giving the arcs an acyclic orientation ensures that any assignment consists of disjoint directed paths ending in U. It does not control contacts along unmarked sides.

**Proposition.** For each n≥3 there is a finite simple four-clique-free graph, a minimum cover C which is a forest on the graph vertices, a bipartite U, and a fixed projection such that every assignment selects n triangles on a common side. Every triangle has exactly one purchase. One can choose an endpoint of each purchase once and for all, always marking the purchase and the side through that endpoint. The chosen endpoints all belong to one part of a bipartition of C and may be earlier than their partners in one global vertex order. The graph's cost drops by one even after deleting just one specified triangle from the family, for any choice of that triangle.

## Construction

Take n book pages x y z_j for j=1,…,n, all sharing xy. Between each successive z=z_j and Z=z_{j+1} introduce seven fresh vertices u,v,w,p,q,r,s. Include the nine triangles in this displayed order between those two pages.

    x z p,   z p u,   z u q,   u q v,   u v r,
    v r w,   v w s,   w s Z,   w Z y.

Take as graph edges exactly the sides of the listed triangles and book pages. Its order is 8n−5. A bipartition of the vertices puts y, all z_j, all v,p,r in the first part and all other vertices in the second. Let C be all internal edges. They are the n edges z_j y and the four edges zp, uq, vr, ws per interval, forming a forest. Set k=|C|=5n−4.

No extra triangles arise. The graph induced on x,y and all z_j is just the original book. No two fresh vertices from different intervals are adjacent. Within an interval the neighbors of p,q,r,s induce respectively the paths x–z–u, z–u–v, u–v–w, v–w–Z. After discarding those four vertices, u has neighbors z,v which are nonadjacent, and v has neighbors u,w which are nonadjacent. The remaining fresh vertex w gives exactly w Z y. These checks account for all triangles and exclude a four-clique.

Write the ordered triangles as

    H₁, A₂, H₂, A₃, H₃, …, A_k, H_k.

The original book pages are the H_i for i congruent to 1 modulo 5. In this list two consecutive triangles share a side, and the only further contacts are the book pages along xy. Indeed the sequence of successive common sides between two book pages is

    xz, zp, zu, uq, uv, vr, vw, ws, wZ, Zy.

All remaining sides in the interval occur once. Each H_i has purchase c_i, in order zy for the first page followed by zp, uq, vr, ws, Zy per interval. The purchase c_i is also the unique purchase of A_i for i>1.

## Cover and packing

Each side other than xy hits at most two triangles. Without xy a cover needs at least k purchases to cover the 2k−1 triangles. Buying xy still leaves n−1 separate intervals of nine triangles, costing at least five per interval. Thus C is minimum since 1+5(n−1)=k. After deleting an H_i the remaining ordered list on either side of the gap has even length, so cover it by the common sides of consecutive pairs, for k−1 in total. After deleting an A_i buy xy. The affected interval splits into two even segments because A_i has odd position in its nine-term interval. Their cost is at most four, and every other interval needs only five. Restoring a deleted triangle costs at most one, proving criticality.

The packing number is k−1. All A_i form a packing, while the only k-element set avoiding consecutive positions in a path on 2k−1 vertices is the set of H_i, which repeats xy. The example satisfies Tuza with slack. One can even assign a labelled induced forest by taking H₁ and all A_i, since H₁ has just one contact among the A_i.

## Forced projection

Choose z_j on every z_j y, and choose the first endpoint in each of zp, uq, vr, ws. Each chosen endpoint is on one side of the bipartition of the forest C given by all z_j,u,v,w versus the rest. For each triangle direct its purchase to the other side through its chosen endpoint. Let h_i be the head from H_i. These are xz_1 followed by zu, uv, vw, wZ, xZ per interval. They are all distinct. The projected head from A_i is h_{i−1}. Consequently c₁ can only choose H₁. Successively c_i must choose H_i because h_{i−1} is already taken. This forces all n book pages. No division into fewer than n packings is possible. The conclusion is independent of the side order because all triangles are private.

For comparison, on a **freely chosen** projection and order every labelled induced forest can be realized by a Hall assignment. Direct dependencies from each label to any other purchases on its representative. Distinct representatives and the forest property exclude a directed cycle, including a two-cycle since two distinct triangles cannot share two sides. At most one other representative can use any label. Topologically order C and send any nonterminal label to one of these outgoing purchases. Terminal representatives each have two U sides. Their U pairs form a linear forest since a repeated contact of multiplicity three or a cycle would contradict the forest condition. Orient each path consistently to select distinct heads. Mark those chosen arcs and fill in unused projections arbitrarily. Hence the obstruction concerns fixing the projection in advance.

## High multiplicity

Replace every vertex by m independent clones and every edge by its complete bipartite blow-up. Project the choices by type, retaining the prescribed endpoints. The lifted C is minimum. Sampling one clone independently per original vertex restricts a lifted cover to a cover of a copy of the original graph, of expected size equal to the lifted cover size divided by m². The complement is still bipartite, four-cliques remain absent, and every side lies on at least m triangles. At the first position all m² purchases of type c₁ have to fill the m² heads of type h₁. Inductively every position fills the heads of type h_i and uses only triangles above H_i. The nm² selected book triangles use only m² sides above xy, forcing load at least n at some side. The claims about criticality and the acyclic purchase graph apply to the base construction only.

The auxiliary file strip.py checks the displayed incidence pattern at several small parameters. The argument for all n,m is independent of code.
