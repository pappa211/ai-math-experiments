# Rank decomposition and ground connectivity

Assume F is a nonempty finite family of triples connected by sharing a side. Suppose it cannot be partitioned into two or more nonempty families whose packing numbers sum to ν(F) = k.

One sufficient hypothesis for this indecomposability is that τ(F) ≥ 2k, all proper subfamilies satisfy τ ≤ 2ν, and in every proper subfamily attaining equality every side belongs to some optimum cover. Indeed an additive partition would consist of tight parts by subadditivity of τ. Two parts share a side by connectivity. Choosing that side in optimal covers of both would save one on taking the union. The assumption about optimal covers is important. Cover criticality of F alone does not give it by subadditivity.

## Every maximum packing is connected through ground vertices

Fix a maximum packing M. Partition M into the connected components Qᵢ of its incidence graph with ground vertices, equivalently by paths of packed triples sharing vertices. Each member of F meets a packed side by maximality. It cannot meet sides of two different Qᵢ, since those sides would be disjoint. Thus the subfamilies Aᵢ of members meeting Qᵢ in a side partition F. Any packing in Aᵢ extends by all packed members outside Qᵢ, so ν(Aᵢ) = |Qᵢ|. The forbidden partition gives a single component.

Every such packing therefore uses at most 2k + 1 ground vertices. If a spanning maximum packing exists, the whole ground set has size at most 2k + 1. At equality each spanning maximum packing has a tree as its bipartite incidence graph, since the graph has k + (2k + 1) nodes and 3k edges. Connectivity alone allows a maximum packing on fewer ground vertices, with cycles.

If the same indecomposability hypothesis holds after all ground vertices are split along link components as in SPANNING.md, the same bound applies to the sum of the numbers of link components. In fact splitting leaves every rank, cover number, and side-incidence relation unchanged, so indecomposability is invariant under this operation.

## A pendant branch replacement

For a subpacking Q of M let N[Q] be all members of F meeting some member of Q in a side. A packing outside N[Q] extends by Q, so that outside rank is k − |Q|. Assume every pair of sides is avoidable by a maximum packing of F. Then for any two sides Y the members in N[Q] avoiding Y have rank at least |Q|, as witnessed by the portion of an avoiding packing inside N[Q].

If Q meets the remaining packing in ground vertices only at z and just one member of Q uses z, say zxy, take Y = {zx,zy}. Every surviving member of N[Q] contains a packed side of Q whose endpoints both occur nowhere outside Q in M. No such member can meet a member of M outside Q in a side. Consequently the rank in this case is exactly |Q|, and Q can be replaced as a whole to avoid both attachment sides.
