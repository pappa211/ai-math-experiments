# Near-tight components with a private pair in every member

Ordinary proof, 14 December 2026. No proof assistant verification.

Let F be a nonempty family of triples of points. A side is a pair of points in some member. A side is private if used in just one member. Let ν be the packing number for pair-disjoint members and τ the covering number by sides. Assume the following.

* F is connected through shared sides and critical under member deletion for τ.
* τ(F)=2ν(F)−1.
* Every side can be avoided by some maximum packing.
* Every member contains a private side.

Then either F is a cone over a graph of independence number two, or its members are the five cyclic triples on five points. In particular, if ab is absent from its shadow there is at most one point x such that every maximum packing uses ax or bx.

## Proof

Each member has at least two nonprivate sides. Otherwise a maximum packing avoiding its sole possible nonprivate side could be increased by adding the member. Thus each member has exactly two nonprivate sides. Let B have the nonprivate sides as vertices, joined when together in a member. These are ordinary edges in bijection with the members, since two distinct sides determine at most one triple. B is simple, connected, and has minimum degree at least two. Each edge gives a distinct private rim, the third side of its member.

Maximum packings are maximum matchings of B, as only the two nonprivate sides can cause a conflict. Likewise τ is the vertex cover number of B, because a purchased rim can be replaced by an incident nonprivate side. These correspondences continue to hold under any deletion of members, retaining the original vertex set of B. In particular deleting any edge of B increases its independence number. Every vertex of B can be exposed by some maximum matching.

Here is the short matching argument for the number of vertices. A maximum matching must leave some vertex exposed. Suppose each leaves at least two. Over maximum matchings M and pairs of vertices x,y exposed by M, minimize the distance from x to y in B. The distance is at least two. Let u be the next vertex after x on a shortest path. Compare M with a maximum matching N exposing u. The symmetric difference path from u, starting with an M edge, is even since otherwise switching it would enlarge N. Switching it in M exposes u and matches one formerly exposed vertex. This latter vertex must be x, since otherwise x and u would both be exposed. But then u,y are a closer exposed pair. This contradiction proves that B has precisely 2ν(F)+1 vertices. Deleting any one leaves a perfect matching.

Consequently B has independence number two. For every edge st in B some third vertex is nonadjacent to both s,t, by edge criticality. Also B has no bridge. If deleting the bridge gives components of odd and even orders, removing the endpoint in the even component would leave an isolated odd component without a perfect matching.

Let D be the graph on the original points with edges the vertices of B. Disjoint D edges are nonadjacent in B, so D has matching number at most two. A triangle of D would be an independent triple in B since joining any two of its sides would force the third to be private. Thus D is triangle-free. D is connected after disregarding isolated points, by connectivity of B. If D is nonbipartite it has an odd cycle, necessarily of length five. It cannot have a chord, and an edge to any outside vertex would give a three-matching along with two cycle edges avoiding its endpoint. Thus D is a five-cycle. Its line graph is also a five-cycle, so the minimum degree bound gives that B is its whole line graph. This yields exactly the five cyclic triples. Their shadow is complete on the five points.

Otherwise D is bipartite and has a vertex cover of size at most two by the bipartite matching theorem. When all edges pass through one point o, every member contains o, giving the cone alternative. Assume then that a cover by two points u,v needs both. Write U,V for the nonempty sets of D edges incident to u,v respectively other than uv.

If uv is absent, the only possible B edges joining U and V are of the form uw,vw. Each would give the private rim uv. At most one can occur, contrary to connectivity and the absence of bridges.

If uv is present, write z for that vertex of B. There is no B edge from U to V since such a pair would have to share an endpoint w and create a triangle in D. Hence both U,V are cliques of B by independence number two. Connectivity forces z to have neighbors in both. By edge criticality, an edge from z to a neighbor in U has a common nonneighbor of its endpoints in V. Likewise some vertex in U is nonadjacent to z. These two nonneighbors together with z are independent, impossible.

For the last assertion, avoidance of each individual side means that both ax and bx must be supported for a blocking pair. The cyclic example therefore admits none for absent ab. In a cone, if a is the apex, any supported bx would imply that b is a leaf with supported ab. The case b the apex is symmetric. If neither is the apex and x is a leaf, expose x in the matching of the cone's spoke graph to avoid both ax,bx. Thus the only possible x is the apex.

## Reduction from the combined minimum

Let H be the smallest combined failure as in B/canonical-lift.md, and take any side ab of H. Put h=ν(H). Choose a critical G inside H minus all members containing ab, at cost 2h−1. The rank border implies ν(G)=h and that every single side can be avoided by a maximum of G. Each component has nonnegative deficit 2ν−τ. Exactly one has deficit one and every other component is an allowed tight block with complete shadow on its points.

For every abx in H, a maximum of G must use ax or bx, since otherwise abx could be appended. Its two legs must be supported in the same component by individual avoidance and independent packing among components. That component cannot be an allowed tight block since it would then support ab. Thus all the tips x give blockers in the unique deficit-one component. There are at least two tips by the minimum multiplicity in H. The proposition shows that this component has a member all three of whose sides occur at least twice there.

The last conclusion holds for every choice of the side ab and every choice of the critical restriction G. The proof does not exclude families having fully supported members.
