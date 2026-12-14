# The first maximizer may require arbitrarily many deletions at bounded slack

Private TUZA-29 ordinary argument, 14 December 2026 UTC. This is a counterexample to a proposed strengthening of Tuza. It satisfies Tuza.

For an edge-disjoint packing P contained in a maximum packing of G, put F=G−E(P). Maximize

    s = 2ν(F)−τ(F)

over such P, then minimize p=|P| among the maximizers. Here ν counts disjoint triangles and τ counts edges covering all triangles. This maximizes f of [the deficit note](../FreshGlobal9/deficit.md), since f(P)=τ(G)−2ν(G)+2ν(F)−τ(F). The sufficient inequality p≤s would follow if some residual with τ=ν had rank at least p. It would imply Tuza by restoring the 3p edges. In fact p can be arbitrarily large even with s=4.

Take r≥1. Use r four-cliques

    v aᵢ bᵢ cᵢ

with only v in common. Introduce points x,y and edges vx,vy. Join x to each aᵢ and y to each bᵢ. For z=x,y introduce three new points u_z,d_z,e_z, place a four-clique on z,u_z,d_z,e_z and add the edge v u_z. All points are distinct unless identified above. Add no other edges.

Put t=r+2. The triangles are precisely the faces of t edge-disjoint four-cliques and the two books

    v x aᵢ,   v x u_x,     and     v y bᵢ,   v y u_y.

Indeed outside v the only triangles are within the listed cliques, since each attachment to x or y in an original block is a single edge. The triangles through v follow from its neighborhood. Each book member uses exactly one side of one clique. The packing number is t+2. This upper bound is attained by taking v aᵢ bᵢ in the original blocks and v z u_z together with a face avoiding z u_z in each added block.

The cover cost is 2t+1. Each clique costs two and any two-edge cover in it consists of opposite edges. A cover using only two purchases per block cannot hit both v x aᵢ and v y bᵢ because the two required spokes in that block are adjacent. Buying vx in addition to two purchases per block suffices. Include v bᵢ in the original blocks and y u_y in the added block at y.

Every maximum has one face of each clique and one page of each book. Let an extendable deletion take a faces and b book pages. The remaining rank is t−a+2−b. The t−a undeleted cliques require at least 2(t−a)−b purchases, since each deleted page removes just one clique edge and deleting one edge costs a clique at most one purchase. Thus the slack is at most 4−b.

Deleting just the r original faces v aᵢ bᵢ in the displayed maximum leaves the two added cliques and their pages v z u_z, with rank four and cost four by paying z u_z and its opposite in each. Consequently s=4. Attainment demands b=0 and exactly two purchases in each undeleted clique with no purchases elsewhere. If any original clique were undeleted, both its book pages would survive and require the two adjacent spokes simultaneously. Hence p=r.

In this example f(P)=1 at the first maximizer. Every single deleted face v aᵢ bᵢ separately raises the cost by three upon restoring it to F, yet restoring all of them raises it by only 2r+1. For r≥2, every minimum cover of G is triangle-free. Indeed more than two purchases in any one clique would leave some other original clique with just its two incompatible purchases and no extra payment outside the cliques. So an optimum consists of opposite pairs in all blocks and one extra purchase, which cannot include an entire triangle. This separates the profile question from an assumption of simultaneous purchase in an optimum.
