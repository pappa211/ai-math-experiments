# A graph realization of the ordinary vertex cover loss

TUZA-29 working note, 2026-12-14. The conclusion concerns a fixed apex. It disproves a numerical strengthening and leaves Tuza open.

Let J be a finite triangle-free simple graph with m edges. Let vc be the ordinary graph vertex cover number with isolated vertices allowed. Write Z interchangeably for a subset of edges and the spanning graph with those edges. There is a graph R containing J as an induced subgraph such that

    ν(R−Z) = ν(R) − vc(Z)      for every Z ⊆ E(J).

We give two realizations with interchangeable connections. One uses K4s and the other is K4-free. I found the K4 construction with equal-length connections independently. The coordinator supplied the K4-free variant and the shorter alternating connections. Here are my checks of all choices.

## Edge gadgets

For each e=uv add one gadget, with all new vertices private to it. It meets J in the edge uv and has one designated edge or port for each end, of the form u z_(u,e) at u. The two z vertices may be the same within a gadget.

* Add w,q and complete a K4 on u,v,w,q. Use ports uq,vq. The packing number b is one. Face uvw avoids both ports. Without uv the only available faces are uwq and vwq, each using just its own port.
* Alternatively add a wheel with hub h and rim u,v,a,b',c in that cyclic order. Use ports uc,va. The packing number b is two because each face uses two spokes. The faces on uv and ab' attain two avoiding both ports. Without uv one can use the faces on uc and ab', or the faces on va and b'c. To attain two one must use at least one port, since the two middle faces share a spoke.

After deletion of e either gadget still attains b if either port is permitted, and attains exactly b−1 if neither is permitted.

## Connections at a vertex

For a nonisolated vertex v list its d incident edges in arbitrary order. Abbreviate z_(v,e_i) by z_i. Add the d triangles

    A_i = (v,z_i,w_i)

with fresh w_i, one on each port. Connect consecutive A_i and A_(i+1) as follows, using fresh a,b',c per long connection and adding the edges of just the displayed faces. In the first construction always use the following five faces.

    (w_i,v,a), (w_i,a,b'), (a,b',c), (b',c,w_(i+1)), (c,w_(i+1),z_(i+1)).

The coordinator's shorter alternating construction uses on odd i just

    (v,w_i,w_(i+1)),

and on even i uses the five consecutive triples in the list

    z_i, w_i, a, b', c, w_(i+1), z_(i+1).

In each case an A_i which has both neighbors meets them on its two distinct nonport edges. Nonconsecutive faces in the resulting list share no edge. The edge-intersection graph of the listed faces is a path of odd order 2h_v−1, and every A_i is at an odd position. For the first choice h_v=3d−2. In the alternating choice h_v=d+2 floor((d−1)/2). Put h_v=0 at isolated vertices, and H=∑ h_v.

Here are checks that the lists account for every triangle. Before the connections, a triangle with a private vertex lies entirely in its edge gadget. J contributes none. At a fixed v the short joins on w_i are a matching in the alternating construction and no w_i has any old neighbors other than v,z_i. Thus among old vertices and w vertices the only new faces are A_i and the short joins, since joined w vertices have only v as a common old neighbor. In a five-face join only the ends of the list of seven vertices have any external edges. Among these four boundary vertices, the first and second, and sixth and seventh, respectively, are adjacent. For equal-length connections they are w_i,v,w_(i+1),z_(i+1). The additional old edges v w_(i+1), v z_(i+1) can create no additional triangle with any of the three fresh vertices, whose neighborhoods contain no such pair. For alternating connections the two endpoint pairs are z_i,w_i and w_(i+1),z_(i+1), with no cross edges. The square of the seven-vertex path has exactly the five consecutive triples. This accounts for every triangle involving a fresh vertex of a join. No edge between old vertices is introduced. Two lists at different vertices have disjoint edge sets, and their only edges from the original gadgets are their designated ports. In the wheel case every connection face other than an A_i shares edges with at most two other faces. An A_i with two path neighbors can meet three other faces, but its two path neighbors are edge-disjoint, and the wheel face shares no edge with either. Thus no A_i can belong to a K4, which would require three pairwise edge-intersecting neighbors. No wheel contains a K4 either. Hence this version is K4-free, even after adjoining an apex adjacent just to V(J), because J is triangle-free.

## Packings

A path of order 2h−1 has independence number h with the unique optimum consisting of odd positions. All even positions give h−1 while using no port. The undeleted graph packs H+bm by using all odd positions and the port-free optimum in every gadget.

In any packing of R−Z let X be the set of vertices whose paths use fewer than h_v faces. Every edge in Z with both ends outside X loses at least one gadget face because both ports are blocked by the path optima. Hence the deficit is at least |X| plus the number of edges of Z missed by X. This is at least vc(Z), since a cover can be completed by adjoining one endpoint of each missed edge. Conversely choose a minimum vertex cover X of Z, use all even positions at vertices in X and all odd positions elsewhere. Every gadget of Z has a permitted port, so every gadget can attain b. This proves the profile.

## Ordinary covers

Let w=2 for the K4 and w=3 for the wheel. Write I(W,F) for the largest matching in the incidence bipartite graph between W ⊆ V(J) and F ⊆ E(J). Then

    s(Z) = max over matchings D ⊆ Z of |D| + I(V(J)−V(D), E(J)−Z),
    τ(R−Z) = H + wm − |Z| − s(Z).

For a path of 2h−1 faces whose ports have already been selected or excluded, the further cost is h if no port was selected and h−1 otherwise. Every nonport edge covers at most two consecutive faces, and each adjacent pair can be covered by their shared nonport edge. Singleton faces admit a nonport edge as well. After removing any nonempty set of odd positions covered by the chosen ports, the initial and final runs of remaining positions have even length and each internal gap has odd length. Summing the ceilings of half the run lengths gives h−1.

The costs of a gadget with exactly the indicated number of ports selected are as follows.

| gadget | rim edge | 0 ports | 1 port | 2 ports |
|---|---|---:|---:|---:|
| K4 | present | 2 | 2 | 3 |
| K4 | absent | 1 | 2 | 2 |
| wheel | present | 3 | 3 | 4 |
| wheel | absent | 2 | 3 | 3 |

For K4 two opposite edges cover every face. After deleting uv, the remaining two faces share wq. In a wheel the nonports cover at most two consecutive rim positions, and every consecutive pair is covered by a spoke. Removing the positions of purchased ports and of the absent rim edge leaves runs giving the table.

Start with cost H+wm−|Z|. Each vertex with one or more purchased ports saves one path edge. An undeleted gadget can offer one port free, and a deleted gadget can offer both for one extra. A second port at an undeleted gadget or a lone port at a deleted gadget can be dropped without increasing the total cost. The two ports of a deleted gadget can both be dropped without increasing cost if either endpoint is served elsewhere. Consequently one can take the deleted gadgets with ports to be a matching D with no other service at their endpoints. They give net saving |D|. At all remaining vertices one can take a matching of incidences with undeleted gadgets, saving one per incidence. These choices are also attainable. This proves the formula, including the case Z=E(J), when s(Z) is the matching number of J.
