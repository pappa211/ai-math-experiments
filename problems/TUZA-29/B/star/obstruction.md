# A local rank test and arbitrary triangle-free links

Ordinary argument, TUZA-29. This concerns a strengthening at a *prescribed* vertex. All graphs in the obstruction satisfy Tuza. See also the independent work in ../../proof/RimAttack/.

Let J be the link of x in G, the graph induced on its neighbors, and R=G−x. Use ν for triangle packing and vc and μ for ordinary vertex cover and matching. An induction with just one application of Tuza below the link would succeed at x if
$$
  \min_{Z\subseteq E(J)}
    (|Z| + 2\nu(R-Z) + \mathrm{vc}(J-Z))
  \le 2\nu(G).
$$
Indeed buy Z, cover the remaining x-pages by spokes, then use Tuza in R−Z. And the right side is twice the maximum over matchings M in J of |M|+ν(R−M). One can also lower-bound the right side by maximizing |F|+2ν(R−F) over linear forests F of J, by taking alternate edges on each path. The test fails for some x even in four-clique-free graphs.

## Realization

Take any triangle-free simple J with at least one edge and no isolated vertices. There is a four-clique-free graph G with this link at x and the following identity for **every** Z⊆E(J), where p=ν(R).
$$
  \nu(R-Z)=p-\mathrm{vc}(Z).
$$
Here vc(Z) measures just the deleted edges. In particular ν(G)=p, since deleting any matching has exactly its own rank cost.

For e=uv of J form a 5-cycle in order u,v,a_e,b_e,c_e, coned to a new hub. Call its rim edges v a_e and u c_e the two ports. All new points for distinct e are distinct. This wheel packs two triangles on the rim matching. It can use uv and avoid both ports. On deletion of uv, it can pack two faces avoiding either port but must use at least one of them, since the two remaining nonport rim edges then meet at b_e. It can pack one face avoiding all three indicated sides.

At each v of J order its d incidences arbitrarily, writing v z_i for their ports. Add triangles A_i=v z_i w_i for fresh w_i. Connect A_i to A_(i+1) as follows.
- For odd i add the triangle v w_i w_(i+1).
- For even i add the five triangles on consecutive triples in the list
  z_i,w_i,r_i,s_i,t_i,w_(i+1),z_(i+1).
  The three middle vertices are fresh for each list.

All triangles of R are exactly the ones displayed, including the wheel faces. Before the connections, distinct wheels meet only in old vertices, J is triangle-free, and each w_i has only its two declared neighbors. An odd step has just v as common neighbor of the new edge's endpoints and the odd steps are on disjoint endpoint pairs. In an even step the graph on the seven displayed vertices is the square of that path. No earlier cross adjacency joins its two endpoint pairs, because they are from different wheels and the even step does not coincide with an odd one. The three fresh vertices have no further neighbors. No four-clique occurs in a wheel, and none is introduced in these steps. Finally x is adjacent just to the old vertices of J, so the new triangles have a rim edge in J and there is still no four-clique.

The triangles added at v, considered without wheel faces, have as their edge-intersection graph an odd path. Consecutive A_i are linked by an odd number of intervening rows. At a non-end A_i these links meet it on distinct sides, one through v w_i and one through z_i w_i. Thus all A_i are in odd positions. Write h_v for the number of odd positions. The unique maximum of size h_v occupies all odd positions and uses every port at v. The even positions have size h_v−1 and avoid every port. The only interactions outside this path are A_i with the wheel face on v z_i.

It follows that p=2|E(J)|+Σ_v h_v, with a simultaneous maximum by taking all odd positions and wheel choices avoiding both ports. For any packing of R−Z let S consist of vertices at which fewer than h_v path triangles are used. There is at least one unit of loss per such vertex. For every e in Z not met by S, both its ports are in use by path triangles and the wheel loses another unit. These losses total at least vc(Z), since S can be completed to a vertex cover by adding one endpoint per unmet edge. Conversely take a minimum vertex cover S of Z, use even positions on S and odd elsewhere, and pack two wheel faces everywhere. For e in Z take just one port on an endpoint in S. This realizes the identity.

## Consequence

For a matching M in J, |M|=vc(M). Hence the vertex deletion test now asks for some Z with
$$
 \mathrm{vc}(J-Z)\le 2\mathrm{vc}(Z)-|Z|.
$$
Take J to be the independent t-fold blow-up of the 5-cycle, t≥21, on n=5t vertices. Write z=|Z|. If z>2n the right side is negative. Otherwise any independent set U in J−Z has at most z internal edges of J. Select one uniform vertex per part independently. From the selected members of U one can delete at most one vertex per present edge to leave an independent set in the 5-cycle. Thus |U|/t−z/t²≤2, giving |U|≤2t+10<n/2. In particular vc(J−Z)>n/2. But a random ordering, taking the vertices before all their Z-neighbors, gives
$$
  \alpha(Z)\ge \sum_v 1/(1+d_Z(v))\ge 3n/4-z/2,
$$
where the second inequality follows term by term from (d−1)²≥0. So 2vc(Z)−z≤n/2. This refutes the test. The obstruction grows linearly with t. It gives no universally failing graph over all choices of pivot.

For clarity these graphs admit cheap actual covers. Cover each wheel by three spokes (a vertex cover of its rim), each path by h_v shared or terminal sides pairing consecutive rows, and all x-pages by the n spokes at x. This costs at most 3|E(J)|+Σ_v h_v+n≤2p.

## Computational discovery scope

perimeter.py checks a still stronger test allowing Z only of the form E(J[Y]) for an unpaid spoke set Y. rim.py allows arbitrary Z and uses the linear-forest lower bound on 2ν(G). Samples did not reveal the large structured obstruction. Among other limitations, rim.py has caps on triangle and link counts and the random 10-vertex command reached its time limit before completion. All computations are exploratory. No finite search is needed here.
