# Deleting linear forests inside a vertex link

This note uses the smallest graph G from B/graphforest/near.md and its conclusions, including the clique block facts. Also use B/graphforest/star.md. Thus a is the induced triangle forest number, τ is the triangle edge cover number, t=τ(G)=a(G), every supported edge belongs to some optimum cover, every proper subgraph obeys a≥τ, and the ones with equality have only K3, K4 and K5 as triangle blocks. Each vertex deletion leaves positive slack. All vertices and edges of G are supported.

Fix x. Write W=N(x), H=G−x, L=G[W]. For S⊆E(L) write xS for the triangles xuv with uv∈S. A linear forest is a disjoint union of paths. An exterior e-page for e=uv∈E(L) is a triangle uvw with w outside W∪{x}.

## Proposition

Assume τ(H)=t−1. Then L is not a linear forest. For every linear forest S⊆E(L),

    a(H−S) = t−|S|,        τ(H−S) = t−|S|−1.

Every f outside S extending it to a linear forest has load two in every maximum forest of H−S. For e∈S, no H triangle whose only edge in S is e can be added by itself to any maximum forest of H−S.

### Exterior pages

Positive slack gives a(H)=t. An optimum forest in H must use each e∈L twice, since otherwise one could add xe. No triangle of this forest lies entirely in W. Indeed remove such a triangle and replace it by the two x-pages on any two of its edges. Each such edge has at most one remaining incidence. If both have one, they are in distinct components because the removed triangle lay between them in a forest. The two adjacent new triangles therefore augment the forest, impossible. Consequently every link edge has at least two distinct exterior pages.

For later use, each color class of a maximum H forest contains one exterior page per link edge. Since a color class is an edge-disjoint packing, assigning its exterior tips to the edges of L gives a proper edge coloring from these tip sets. For u∈W let k=d_L(u)>0. The chosen triangles containing u give a linear forest on N_H(u) when u is removed from each. In this graph the k neighbors of u in W are independent and have degree two. Their 2k incident edges meet at least k+1 further vertices by acyclicity, all outside W∪{x}. Hence d_G(u)≥2k+2.

### Upper bound and cover cost

Put R=H−S and s=|S|. Any induced forest of R can be joined to xS without contacts. The new triangles induce disjoint paths. Therefore

    t−s−1 ≤ τ(R) ≤ a(R) ≤ t−s.

Suppose S nonempty and τ(R)=t−s. Then R is tight with clique blocks. Pick e=uv∈S and one exterior e-page uvw. Its legs uw,vw are in R, and if both supported there they belong to distinct blocks, since a clique block cannot contain u,v. Choose a maximum R forest with at most one incidence on each of the two legs. Adjoin xS and uvw. The latter meets the new paths just once at xe, and its old contacts are in distinct blocks. This gives t+1 triangles, impossible. Thus τ(R)=t−s−1. In particular every linear S lies in some optimum H cover. If S=L were linear that cover would also cover G, impossible.

### Ruling out equality at the lower value

Suppose S nonempty and a(R)=t−s−1. Again R has only clique blocks. For any e=uv∈S choose two exterior e-pages. The supported legs of both pages are all in distinct blocks of R. In fact a block containing one leg at u and one at v would contain both u,v. If it contains two legs at u, say up,uq, then pq is present. The triangle vpq is also in R since the tips are exterior, so this block would contain v as well. The argument at v is identical. We use that in a K3, K4 or K5 block there is a maximum forest giving any two prescribed sides loads at most one each.

Suppose first there are e∈S and f∈E(L)∖S such that S′=(S∖{e})∪{f} is linear. Adjoin to a maximum R forest the two exterior e-pages and xS′. Prescribe load at most one on each supported leg and on f if supported. The leg demands use separate blocks, and f is distinct from every leg. The e-pages are adjacent and attach to distinct old blocks. They have no edge in common with any x-page here. Only xf can attach the new x-paths to the old part, and it does so at most once. The result has a(R)+s+2=t+1 triangles, impossible.

Consequently every edge of E(L)∖S has both ends of degree two in S. To see this, an outside edge with no saturated end either can be added directly or closes a path into a cycle, which one edge deletion fixes. With just one saturated end, remove an edge incident to that end, choosing it on the resulting cycle if there is one.

There is at least one outside edge since L is not linear. Hence S contains two nonadjacent internal vertices in its paths. Choose disjoint pendant edges e,g, either one in each of two nontrivial paths if available, or the two end edges of the sole nontrivial path, which must have at least four edges. There is at most one link edge between their endpoint sets. Indeed there is no such S edge, and any outside edge must use the internal endpoint on each side.

Take two exterior e-pages and two exterior g-pages. They induce two disjoint pairs, since their link endpoints are disjoint and all tips are exterior. A block can contain supported legs from both pairs only if it contains a cross-edge between the endpoint sets. Hence at most one block does. We can prescribe load at most one on all supported legs, at most two demands per block. The two pairs therefore attach to a maximum R forest acyclically, as each pair visits each block at most once and at most one block meets both pairs. Adjoin also x(S∖{e,g}), entirely separate. This again gives t+1, proving the formulas.

### Further consequences

An f outside S with S∪{f} linear has load two in every maximum R forest, else add x(S∪{f}) to that forest. A triangle of H meeting S in only e would, if extendible to some maximum R forest, also be extendible with xS added, since it meets the latter just in xe. This proves both final assertions of the proposition.

Criticality gives a second restriction. For every y∈W some optimum cover of G contains xy, and hence exactly one edge at x since τ(H)=t−1. Its restriction to H is an optimum covering all L edges not incident to y. Thus a minimal subset D⊆E(L) contained in no optimum H cover is nonlinear and spans W without isolated vertices. Such D exists since no optimum H cover buys all of L. Removing any one element of D produces a set in an optimum, so τ(H−D)=t−|D|.

Finally not every vertex x can have τ(G−x)=t−1. Otherwise every optimum G cover would have maximum degree one. Every edge ab in a triangle abc would have at least two further tips by the exterior pages argument at c. An optimum buying ac could not buy ab, nor any ad for each further tip d of ab. It would have to buy all corresponding bd, violating maximum degree one.

The argument has not ruled out all nonlinear links, nor established the general forest inequality.

## Degree three

For a vertex x of degree at most three, the cover loss is at most one. The link is either covered by one vertex or a triangle. In the latter case any optimum H cover pays one edge of that triangle, after which the opposite spoke suffices. The loss is at least one by criticality at any spoke. Thus the proposition excludes all such vertices except degree three with triangular link.

In that case write R=H−E(L). For each e∈E(L) the graph R+e has (τ,a)=(t−3,t−2) by the two-edge linear formula. Buying all three L edges on top of an R optimum covers G, so τ(R)≥t−3. Therefore τ(R)=t−3, and a(R)≤t−2. If a(R)=t−3 the clique blocks allow both exterior e-pages to be appended, contradicting a(R+e)=t−2. Thus all three additions R+e preserve both numbers. No single exterior e-page can be appended to any maximum R forest.
