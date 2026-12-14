# Frozen verified statement, C1

Let G be any finite simple graph, P any maximum triangle packing, and J any subfamily of P. For each i in J choose any edge a_i b_i of i, write c_i for the third vertex, and choose any distinct outside vertex d_i for which a_i d_i and b_i d_i both belong to H = E(G)∖E(P). With these choices fixed, introduce a graph D on the 2|J| spokes of J. Join xc_i to xc_j if d_i=d_j, x belongs to both chosen bases, and c_i c_j belongs to H. Then every cycle of D contains a vertex whose opposite spoke in its packed triangle is isolated in D. In particular D has a vertex cover of size at most |J|, drawn exclusively from its own vertex set.

As a consequence, if all members of P admit these choices and every actual triangle avoiding the chosen bases consists of such a joined pair and an edge of H, then G has a triangle cover of size at most 2|P| contained in E(P). This applies in particular to K4-free all-type-one packings with no actual triple of spokes. The proof of the structural part is in common-tip.md.

Initial limitation before C2. A two-step path with one free and one packed center edge can have the free edge in a private page of the third owner. It is not legitimate to count that page and both cross triangles simultaneously in that case. C2 below resolves the K4-free all-private setting by a directed argument.

# Frozen theorem C2

Let G be a finite simple K4-free graph. Let P be any maximum packing of edge-disjoint triangles of G. Assume that for every member T of P there is a triangle U ≠ T whose edges intersect the union E(P) of the packed edges in precisely one edge of T. Then there is a triangle edge cover C ⊆ E(P) with |C| ≤ 2|P|. The quantifier over P is universal among packings with this property. No restriction is imposed on actual triangles consisting of three packed spokes.

The assumption says that every owner has a private page. In a K4-free graph a packed triangle admitting any private page necessarily has all its private pages on a single base edge. Therefore the assumption is equivalently the all-type-one property for a maximum packing. Theorem C2 does not assume that the private pages may be selected mutually edge-disjointly.

The proof below in C2-proof.md uses an augmented conflict graph. The mixed-case problem recorded under C1 is avoided at its source. One only requires the two-step obstruction at a packed spoke directed outwards from the middle center. In this case the private page of the controller avoids that middle center, hence cannot use the free color edge incident with it.

# Frozen theorem C3

Let P be a maximum edge-disjoint triangle packing in a finite simple graph G. Suppose every member has a private page. Suppose also that G has no family of |P| pairwise edge-disjoint copies of cliques of orders 3 or 4 containing at least one copy of K4. Then all private pages at an owner use a unique base. Choose one page per owner, and distinguish the two other packed edges as spokes.

Two owners form a reciprocal pair if they have the same center c, bases ab and de, and their chosen tips are d and a respectively. Assume for every reciprocal pair that be is not a packed spoke. Then there is a cover C ⊆ E(P) with |C| ≤ 2|P|.

In particular the last condition is automatic if G is K5-free, since a present be completes the K5. This applies in the stated K5-free case even if several ordinary K4 subgraphs occur. The proof is in C3-proof.md.

# Frozen theorem C4

Let G be a finite simple graph and P a maximum edge-disjoint triangle packing in G. Assume that every member has at least one private page and that no family of |P| edge-disjoint cliques of orders three and four contains a four-clique. Then there is a triangle edge cover C contained in the packed edges with |C| ≤ 2|P|. This removes the K5 exception of C3. The extension proof is in C4-proof.md, using the indicated arguments of C3-proof.md.

# Frozen theorem C5

Take a finite simple graph G and a family of pairwise edge-disjoint K3 and K4 blocks, maximizing the number of blocks first and the number of K4 blocks second. Let G0 result from deleting all selected K4 edges. If G0 is K4-free and every selected K3 has a private page in G0 relative to the K3 packing there, the first formulation holds for this fixed family. The cover takes precisely two opposite edges in each K4, and at most two edges per K3 on average, all in the blocks.

# Frozen theorem C6

In a finite simple K4-free graph, take ν edge-disjoint blocks, each a triangle or diamond, maximizing the number of diamonds among these families. A contact of a singleton triangle is an external triangle using exactly one singleton edge and no diamond spine. Suppose each singleton has contacts on at least two of its edges. Write t for the number of singletons with contacts on all three edges. Then there exists a triangle edge cover contained in the union of the blocks of size at most 2ν−9t/32.

# Frozen theorem C7

In the diamond setting of C6 assume that every singleton has a contact and that each tip of every diamond belongs to no other block. Then the graph admits a cover consisting of the q spines and exactly two edges of every singleton, hence of size 2ν−q. No compatibility of contact activations is assumed.
