# A graph obstructing the ordered two-role test

Ordinary proof, 14 December 2026. The target here is the separate all-orders question in ../Lift/closeout.md. It is strictly stronger than Tuza.

In a linearly ordered graph, give every graph edge two copies. In the triangle on $i<j<k$ use the short copies of $ij,jk$ and the long copy of $ik$. Write $\tau_o$ for the least number of copies meeting all such triangles, and $\nu$ for ordinary edge-disjoint triangle packing in the unsplit graph.

**Claim.** For each even $n\ge4$ there is an ordered graph with $\nu=n,\ \tau_o=2n+1,\ \tau=n+1$.

Take $n+1$ edges $e_0,\ldots,e_n$ whose endpoints are all distinct except that $e_0=az$ and $e_n=bz$ have the common endpoint $z$. For each $1\le i\le n$ fill in all four cross edges between $e_{i-1}$ and $e_i$, making a four-clique $K_i$. Add just the edge $ab$.

The triangles are exactly the $4n$ clique faces and $abz$. Indeed, off $a,b,z$ any triangle uses two consecutive internal pairs. At $a$ the neighbors are $z,b$ and the two ends of $e_1$, with $b$ adjacent only to $z$ among them. The description at $b$ is symmetric. At $z$ the two internal neighbor pairs $e_1,e_{n-1}$ have no edge between them, since $n\ge4$. Each clique face contains exactly one of the indicated $n+1$ edges $e_i$. Every clique contributes at most one packed face. If $abz$ is packed, just $n-1$ of the $e_i$ remain available, so $\nu\le n$. To attain $n$, in each $K_i$ take the face with base $e_i$ and any tip on $e_{i-1}$. Cross edges are used in only one clique.

Order the vertices in four successive groups. The even pairs put one end in group one and the other in group three, taking $a,b$ in the first group and $z$ in the third. Odd pairs put one end in group two and one in group four. Order arbitrarily inside each group. The two specified edges in every clique interleave. On four consecutive-in-the-clique vertices $u<v<w<x$, these edges are $uw$ and $vx$. Each appears as a short copy in one clique face and as a long copy in another. Thus each of its copies hits at most two clique faces globally, and at boundary edges $e_0,e_n$ at most one plus possibly $abz$. Any other edge belongs to at most two triangles even before splitting. Consequently $\tau_o\ge\lceil(4n+1)/2\rceil=2n+1$. This bound is attained by buying the short copies of $uv,wx$ in each clique and the used copy of $ab$.

In the original graph each edge hits at most four triangles, so $\tau\ge\lceil(4n+1)/4\rceil=n+1$. Buying all $e_i$ works. The strict failure of the lifted inequality concerns the extra roles alone. In particular this does not refute choosing the best order. Taking disjoint copies of the nine-vertex example gives $\tau_o=(9/4)\nu$ for arbitrarily large packing rank.

## Discovery and checks

The exploratory C++ code roles.cpp greedily extends random prescribed lists of triples while keeping the physical packing number bounded by a parameter, then checks their ordered role covers. Running its n=6, k=2 case and then n=7, k=3 exposed a non-graph analogue with three four-cliques and one extra row. The graph on their shadow has more triangles, prompting the extra clique above. No computation is needed for the displayed proof. Example command from the campaign root

    clang++ -std=c++17 -O3 proof/FreshLattice/roles.cpp -o proof/FreshLattice/roles
    proof/FreshLattice/roles 7 3 30000

The search is meant only for 3≤n≤10 and makes no exhaustive claim.
