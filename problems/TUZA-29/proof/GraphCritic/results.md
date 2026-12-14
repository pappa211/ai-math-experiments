# Graph investigation

## Obstruction to requiring every linear forest

Take R consisting of a K4 on 0,1,3,4 with triangle 234 attached along 34. Its unique minimum triangle cover is {01,34}. In fact, any cover of cost two on K4 uses a perfect matching, and such a cover can hit 234 only by buying 34.

Assume J⊆R has property A that for each independent set Y of J there is a minimum cover containing E(R[Y]). Apply A to two-point sets. Every unbought edge of R belongs to J. In particular J contains P=0–3–2–4–1. There is no induced forest on at least two triangles of R with each component using at most one occurrence among all P edges. Indeed 234 alone uses two. All K4 triangles use at least one and are pairwise adjacent. Thus B fails, even for a single path.

## Possible replacement

Fix a minimum triangle cover C in R and set J=R−C. This satisfies A. Replace B by asking for each vertex set W for some linear forest P⊆J[W] with |E(P)|≥vc(J[W]) and an induced forest of at least τ(R) triangles in R with each component using at most one P incidence. Write B′ for this condition. The universal assertion for R implies the forest inequality by adjoining one vertex x. Take W=N(x). Buy C plus spokes at a minimum vertex cover of J[W], and add the triangles xuv with uv in E(P) to a witnessing forest in R. New triangles induce disjoint paths, and each old component joins the new part at most once.

For fixed J, it suffices to inspect W minimal by inclusion for its induced vertex-cover number, as the same P works in any larger subset with equal induced vertex-cover number. The script relax.py applies this reduction. In an exploratory networkx atlas run for supported graphs with no isolated vertices on at most seven vertices, every C of the 262 instances passed B′. The check for τ(R) forests on zero marks was implicit in the existence of a test with at least one mark. No claim is made that the script is a certified enumeration.

## Other exploratory checks

The script atlas.py tested triangle-connected supported graph atlas entries through seven vertices and found a>τ except K3, K4 and K5. The script packing.py tested if for each maximum triangle packing P one can find a further packing Q disjoint as a set of triangles (permitting edge overlap with P) so that the union induces a forest and has order at least τ+1 except on these cliques. The same 223 examples passed. The script fuzzpacking.py also found no exception in 33,950 exploratory random trials with repeats. A separate idea of one private witness per purchase from a minimum cover is obstructed by the Clebsch cone as in historical B.CL. Each witness needs one of five outside spokes, so an induced forest has at most ten such witnesses for eleven purchases.

## Complete graphs in all orders

Both variants hold on every complete graph R of order n.

Label the vertices 1 through n and take all triangles {a,b,a+b} with 1≤a<b and a+b≤n. At each top vertex t there are floor((t−1)/2) such triangles, totaling floor((n−1)²/4), the triangle-cover number by Mantel's theorem. A side {a,b} with a<b occurs only in the sum triangle {a,b,a+b} when a+b≤n, and the difference triangle {b−a,a,b} when b≠2a. Each chosen triangle therefore has at most one neighbor with lower top vertex, along its two smaller entries, and has no neighbor tied at the same top. The chosen triangles induce a forest by considering a highest vertex on a hypothetical cycle.

The gcd of the three labels is the gcd of either two, so is constant on each forest component. The mark set M of all sides {g,2g} for 1≤g≤floor(n/2) is admissible. Indeed each mark has no difference triangle and belongs to at most one sum triangle, with component gcd g. Distinct marks have distinct gcd.

For the original A and B, take J with a clique on each doubling chain and no interchain edges. The chains are the components of M, including singletons, one per odd label. Every independent set Y has size at most ceil(n/2) and hence fits on one side of a balanced bipartition. The within-side edges give a minimum triangle cover containing all pairs of Y. For any linear forest P of J, order each chain by concatenating the paths of P on that chain, including isolated vertices. Assign successive labels in its doubling sequence. This maps P to a subset of M, so pulling back the sum forest gives B.

For the variant B′ with J=R−C for any given optimum cover, J is complete balanced bipartite by the equality case of Mantel. If W contains p vertices of the smaller of its two parts restricted to W then vc(J[W])=p. Choose p edges of M, which induce disjoint paths on at most 2p nonisolated vertices. Flip the two color classes independently on each path to make their total sizes differ by at most one. This is possible as each path has imbalance at most one. Both classes fit p vertices. Embed them in the two parts of W and pull along the sum forest. This supplies B′.

The critical-graph script criticalB.py found J for 45 supported atlas entries through seven vertices in which deleting any edge decreases τ. The script randomcritical.py found J in 5,704 additional random trials on 8–10 input vertices with repeats. The script randomrelax.py tested B′ using one sampled optimum cover in 5,457 random supported trials of orders 8–10. These were exploratory and do not certify any finite verification claim.

## Joins and beyond

The file joins.md gives the balanced join construction for a canonical optimum covering every internal edge. The auxiliary verifyjoin.py checked the even rectangle for k=4,6,…,140. In the general bipartite variant let H=R−C be a maximum triangle-free subgraph that happens to be bipartite. Each color uv∈C lies inside one bank. For X⊆C form the graph L_X with vertex set E(H) and links between uw and vw for uv∈X. If X is triangle-free, then vc(L_X)≥|X|. Indeed deleting a vertex cover of L_X from H and then adding X gives a triangle-free graph. No triangle can have one cross edge, nor can it lie in X. The bip.py experiment sampled 3,440 random graphs of orders 8–11 with a maximum bipartite H without finding a failure of the private rainbow linear forest, checking some of them additionally with marks. This is exploratory only. Outside the bipartite setting the Clebsch cone again prevents a private-witness proof.

A general Hall assertion on link graphs would seek a rainbow linear forest using all colors given vc(L_X)≥|X| for every color set X. Without further hypotheses this is false via K4 properly colored by three perfect matchings. Triangle-free properly edge-colored connected graphs through seven vertices showed no exception in the exploratory lfhall.py run. The Hall assertion would give the basic forest bound when both C and H are triangle-free and H is bipartite, since in that case L_C itself is triangle-free. This is unresolved.
