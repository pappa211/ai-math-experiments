# A compulsory purchase can be too expensive in a four-clique-free graph

Ordinary argument, 14 December 2026. This is a physical realization after changing the owners of the first abstract pattern in [colors.md](../Diamond/colors.md). No proper rainbow cycle does not imply the unweighted price bound, even when all geometry is enforced and the maximum packing is unique. The discounted price bound is a different question.

## Statement

For every integer $t\ge2$ there is a finite simple four-clique-free graph with a unique maximum packing $P$ of $r=66t$ triangles. Designate one edge of each packed triangle as a base, and let $B$ be those $r$ edges. Every base belongs to just one triangle. Every other triangle has exactly two packed edges, from two different owners, and one unpacked edge. Yet

\[
       \tau(G-B)=67t-1,\qquad |B|+\tau(G-B)=2r+t-1.
\]

In particular there is no cover of cost at most $2\nu$ buying these designated compulsory edges together. The example satisfies Tuza by the simple cover at the end.

## A small incidence pattern

Start with six indices $0,\ldots,5$. The contacts, each with one location at each index and a separate color, are the following eight pairs of indices in the order shown.

    h0=01  h1=02  h2=05  h3=12  h4=13  h5=14  h6=34  h7=45

At 0 use the same location for h0,h1. At 1 do so for h4,h5. At 4 do so for h5,h7. Otherwise use distinct locations at each index. Equal color pairs are h0,h7 and h1,h4, with no other equality.

Use $t$ disjoint copies with disjoint names. From index 5 in each except the last put a bridge contact to index 2 in the next. Give it a fresh location at each end and a fresh color. Each index uses at most three locations. Pad to exactly three by unused locations.

There is no nonempty selection of contacts with distinct colors, with each used index incident to exactly two selected contacts at distinct locations. Indeed its graph would be a union of cycles, so could not use a bridge. In one copy every cycle avoiding the route 0,5,4 is one of the triangles 0,1,2 and 1,3,4, forbidden by locations. A cycle using this route must reach 1 from 0 and from 4. Direct edges 01 and 14 are both forbidden in this cycle, one by the color of 45, the other by its location at 4. The indirect choices 02 and 13 repeat a color.

## External triangles

Use one physical graph edge for every location and one for every color, so a contact's two locations and color are a triangle. This is easy without the additional requirement that an index itself be a triangle. The five contacts h0,h1,h4,h5,h7 in that cyclic order form a wheel on a five-cycle with those five sectors. Give each spoke the resource shared by the two consecutive contacts using it, and each rim edge the contact's remaining resource. Take a separate triangle for each other contact, including each bridge, on fresh vertices. Use an isolated edge for each unused location. These disjoint pieces have no further triangles and contain no four-clique. Covering these triangles costs $3t+3t+(t-1)=7t-1$.

## Internal pieces and paths

For each of the $6t$ indices make a separate cone over the seven-cycle on vertices $0,1,\ldots,6$ with chords $15,36$ and apex $o$. These numbers are local names only. The rim including the chords is triangle-free, so the only triangles are the nine sectors. Make the two chord sectors owners with their chords as bases. Refer to the spokes at $0,2,4$ as terminals. Identify the three locations of the index bijectively with these three terminals for the purpose of the next step. Do not identify the corresponding graph edges.

Join each terminal edge to the external edge for its assigned location by the square of a path $p_0,\ldots,p_6$. Its first edge $p_0p_1$ is the terminal and its last $p_5p_6$ is the external edge. Use three fresh internal points for each path. Add edges at distance one and two. The only new triangles are the five consecutive triples. Indeed, internal vertices of different paths are nonadjacent, and within each path the two old endpoint edges lie in disjoint pieces with no edges between them. This also excludes four-cliques. All new consecutive-pair edges apart from the ends and all distance-two edges are exclusive to that path.

Number the six consecutive edges of a path $s_0,\ldots,s_5$ in order. The three triangles over successive pairs $(s_0,s_1),(s_2,s_3),(s_4,s_5)$ are owners. Their bases are the distance-two edges. The two other triangles use $(s_1,s_2),(s_3,s_4)$ and their own third edges.

All owners are edge-disjoint. There are $2+3\cdot3=11$ per index, hence $r=66t$. Each has a private base. Call its two other edges slots. No two owners use the same slot. Every triangle in the graph uses exactly two slots and no other slot, including the owners themselves. Thus the $2r$ slots force packing number at most $r$.

## Uniqueness

Any maximum packing uses every slot exactly once. In particular at each path exactly one of two possibilities occurs. If its last edge $s_5$ is used in an external contact, the two nonowner path triangles must be taken, leaving $s_0$ for a seven-cycle sector. If $s_5$ is not so used, all three path owners must be taken. This follows successively at $s_5,s_4,\ldots,s_1$.

At each index let $j$ be the number of locations used in selected external contacts. In the internal piece exactly $4+j$ spokes remain available for the sectors. Hence $j$ is even and is zero or two. The external contacts taken have distinct locations and distinct colors, so the incidence argument forces no external contact. It follows that every connector uses its three owners. At each local cone the four spokes left have indices $1,3,5,6$. Their only available rim edges are $15,36,56$, forcing both chord owners. This proves uniqueness. In particular a proper rainbow cycle of contacts on the actual owners would yield a second maximum by replacing just the cycle owners, and is impossible.

## Cost

In $G-B$ the remaining seven-cycle sectors at each index cost four. The two surviving path triangles cost two per path. All these subfamilies and the whole external family have pairwise disjoint edge supports, since the surviving path triangles touch neither endpoint edge. Hence
\[
      \tau(G-B)=4(6t)+2(18t)+(7t-1)=67t-1.
\]
This computes the minimum cost conditional on buying all bases by adding $|B|$. Unconditionally, buying all seven spokes per index, $s_1,s_3,s_5$ on each path, and nothing else covers everything. Indeed every external contact uses one of these last edges and every consecutive pair on a path has an odd index. The cost is $16(6t)=96t<2r$. The construction refutes the simultaneous purchase assertion only.
