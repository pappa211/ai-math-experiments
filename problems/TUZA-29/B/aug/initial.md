# One triangle-free matching layer over an old graph

TUZA-29, conditional route under investigation. For any graph F, let A be an arbitrary triangle-free subgraph of F. Write

    p(F,A) = max over ordinary matchings M in A of |M|+ν(F−M).

The stronger question is whether τ(F)+vc(A)≤2p(F,A). Here vc denotes vertex cover. Unlike the rim test this uses the actual cost of F. To deduce Tuza induct on the number of graph vertices. For any pivot x of G, choose an optimum cover C of F=G−x, and let A be all the remaining edges of F induced by the neighbors of x. Then A is triangle-free, and C together with spokes to a vertex cover of A covers G. Appending x to a matching of A proves p(F,A)≤ν(G). Thus it suffices to treat those A disjoint from some optimum. Allowing all triangle-free subgraphs facilitates minimization.

## First reductions for the stronger question

Take a smallest failure by number of vertices of F, then edges of F, then edges of A. The case A empty is impossible by the previous paragraph. No isolated vertices need be counted when discussing A. Let p=p(F,A), t=τ(F), b=vc(A).

1. Removing any edge just from A shows t+b=2p+1, that p is unchanged, and that its removal reduces b by one. Thus A is edge-critical for independence.
2. Removing e from F and also A when present costs at most two. Consequently p remains p. Every edge outside A belongs to some optimum cover of F.
3. Let e=uv in A. The pair (F−e,A−u−v) has rank at most p−1 by appending e to its matching. Thus t−τ(F−e) plus b−vc(A−u−v) is at least three. The summands are at most one and two respectively. Both maxima hold. This excludes isolated edge components of A. Every edge of F is optimally purchasable, and every displayed pair is tight of rank p−1.
4. For every nonempty matching M in A,

       τ(F)−τ(F−M) > α(A)−α(A−V(M)),

   by the same argument on the matching and the vertex-cover complement identity. Consequently a matching component cannot be deleted at a saving of exactly its rank without other effects. If b=μ(A)+1 and M is maximum, F−M is tight of rank p−|M|, and τ(F−M)=t−|M|. Here μ is ordinary matching number. Indeed t−|M|=2(p−|M|) leaves no room. Thus all such matchings are jointly purchasable.
5. Every old triangle T reduces the old cost by at least two on removing its three edges from F, and by three if it misses A. Indeed its active sides, if any, form a star, so cutting them reduces b by at most one. The new pair loses at least one rank by appending T and at most one since its total cost fell by at most four. This also proves that every old triangle occurs in some maximum of the combined problem.

This is a minimum for the separated sum, not the ordinary minimum or the combined equality minimum for triple families. No transfer of its structural conclusions to those objects is asserted.
