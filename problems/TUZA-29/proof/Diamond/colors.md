# Repeated free edges in the owner graph

Work with a packing and a set U of u owners, as in [the splitting estimate](split.md). For every exterior triangle having two U sides and a free third edge, put an edge in L on the two owners. Its two incidence labels are the two U sides and its global color is the free edge. In a K₄-free graph each global color class is a matching on owners. Indeed pages xyz,xyw of xy use four sides xz,yz,xw,yw. Two from different pages can belong to the same owner only if they share an endpoint and the missing edge zw exists, giving a four-clique. Two distinct contacts between the same owners have different incidence labels at both ends, since otherwise one side of an owner lies in two triangles on different sides of the other owner, giving a four-clique. Thus parallel edges already give a proper rainbow cycle.

A proper rainbow cycle switches to a maximum packing by removing just its owners and inserting its contact triangles. A cycle using some color twice does not give that conclusion.

## A discounted cut estimate

Fix any partition of some or all of the contact edges of L into classes, each class sharing either a specified side at an owner, or a specified free edge. Give a class of d≥1 contacts weight 1−2⁻ᵈ. Singleton classes have weight 1/2. Write h for the total. Suppose the other contacts have already been covered by buying b sides in U. This also permits nonfree third edges among those other contacts.

Under the assumptions of the mixed proof in split.md one obtains

    τ(G) ≤ 2r + floor((3u+b+h)/2).

For the pure case all owners are in U and there are no private pages, with no freezing assumption needed. In that case the same argument gives τ≤floor((3u+b+h)/2) even in graphs with four-cliques. This bound may use edges outside the packing.

To check the estimate, after the preliminary purchases use the cut in the mixed proof. All remaining all-packed triangles are hit by its noncrossing edges on the relevant sides. A contact with a free third edge may need another purchase precisely when both of its packed sides cross. In each class buy the designated common edge if some contact needs that purchase. If it is a U side its endpoints have to be opposite. Conditional on this event, the d distinct tips of the pages independently have probability one half of placing their other packed side across the cut. If the common edge is free its endpoints have to be on the same side. Conditional on that event a tip on the other side activates its page, again independently with probability one half. The expected extra cost is at most h/2. Counting duplicates only exaggerates this upper bound. The total is the stated one by averaging.

In particular, with m unpaid free contacts one can always take h=m/2. For m≤2u and b=0 this proves the desired inequality without any cycle assumption. When all incidence labels at each owner are distinct and no proper rainbow cycle exists, one edge of each global color forms a forest. Paying the global colors gives h≤u−1 for nonempty U. When all global colors are distinct and there is no proper rainbow cycle, the splitting estimate gives the same upper bound by choosing local labels.

## A false abstract interpolation

The following naive rule is false for abstract labeled graphs, even with global colors forming matchings and a linear contact hypergraph containing no loose triangles.

> If a graph on n owners with at most three incidence labels per owner and an additional global color per edge has no proper rainbow cycle, then all edges can be covered by n resources, a resource being either one label at one owner or one global color.

First take a six-vertex graph with the following eight edges in order.

    e₀=01, e₁=02, e₂=05, e₃=12, e₄=13, e₅=14, e₆=34, e₇=45.

The repeated incidence labels are exactly the pairs {e₀,e₁}, {e₄,e₅}, {e₅,e₇} at 0,1,4 respectively. The repeated global colors are {e₀,e₇}, {e₁,e₄}. Every resource covers at most two edges. The pairs that can be covered at once form a five-cycle on e₀,e₁,e₄,e₅,e₇, with e₂,e₃,e₆ isolated. Thus the price is exactly six. The graph of the pairs is triangle-free, and no two edges have more than one common resource. A cycle omitting the route 0,5,4 is one of the obstructed triangles 0,1,2 or 1,3,4. Any cycle through 0,5,4 takes one of two paths from 0 to 1 and one of two from 1 to 4. The direct side 01 or 14 repeats a resource of 45. If neither occurs, 02 and 13 have equal global color. Hence there is no proper rainbow cycle.

Take disjoint copies of this module, with unrelated resources. Join them in a chain by single bridges, going from owner 5 to the next copy's owner 2. Each bridge uses a fresh color and a fresh label at each end, within the three-label cap. It costs one additional unit and creates no cycle. With t modules the price is 7t−1 on 6t vertices. If t≥3 this also exceeds 6t+1.

The six-owner module is impossible in the physical K₄-free setting. To see this, any three pairwise adjacent owners without a common graph vertex would meet at three distinct vertices forming an inner triangle on packed sides. A contact at an intersection then either closes on the third packed side, gives a four-clique by closing an inner vertex to the opposite owner's outer vertex, or closes between the two outer vertices. Only the last choice can be free. Making it at all three intersections gives a proper rainbow cycle, impossible here. Consequently owners 0,1,2 share some x. Then the free edge of 02 has its endpoints among the vertices other than x on owners 0 and 2. Neither endpoint can belong to owner 1, which prevents reuse of that color at 13. The abstract witness does not disprove the physical rule. It does not even obstruct the discounted bound, since singleton payment costs only (9t−1)/2.

[ry.py](ry.py) is a small counterexample search using the local CaDiCaL executable. The initial run without the geometric test produced the module above. The present script includes that test and produced the second pattern below. Outputs are suggestions for direct proof, not an exhaustive certificate.

## Second rejected pattern

On owners 0 through 5 take edges 01,04,12,15,23,34,35,45. Repeated incidences are 01 with 12, 34 with 35, and 34 with 45. Repeated global colors are 01 with 45, and 12 with 35. The same five-cycle and three isolated edges give price six. The same argument with the two obstructed triangles replaced by the specific cycles also follows directly. The paths 1,0,4 and 1,2,3 cannot occur together by their repeated incidence at 1. The inner triangle 3,4,5 has repeated incidences at 3 and 4. If exactly one of the paths through 0 and 2 occurs, the cycle must use 15. The path through 0 then continues from 4 directly to 5, repeating the global color of 01, or goes through 3 and repeats an incidence at 3. The path through 2 similarly repeats the color of 12 on 35 or an incidence at 4.

To rule it out geometrically, owners 3,4,5 share a vertex z. Let 34 use za,zb, let 35 use za,zc, and let 45 use zb,zd, with c≠d by the incidence rule. Then ab,ac,bd are free, and cd is packed. The side of owner 1 common to 01 and 12 must contain an endpoint from each of bd and ac. It cannot be ab or cd. The choice ad gives the clique z,a,b,d, and bc gives z,a,b,c.

## What remains

No proof is available that forbidding proper rainbow cycles in the physical setting bounds h by u+1. Even such a result would need treatment of packings where proper rainbow cycles do occur, and mixed contacts with an occupied third edge. The strict failure of the abstract unweighted interpolation is independent of these unresolved questions.
