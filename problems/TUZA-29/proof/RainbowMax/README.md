# Merging uniquely activated colors in a random cut

Ordinary proof for TUZA-29. A bounded contact result for the no-private regime, with a numerical bound beyond that regime. The unrestricted inequality remains open here.

Let G be a finite simple graph with its edges partitioned into W and U. Assume every triangle has at least two W sides. A contact has exactly two W sides and its remaining side u in U is its color. Form H on W, joining the two W sides of each contact. Suppose no contact belongs to a four-clique. Suppose also that H has maximum degree at most two.

Write n=|W| and k=ν(G). If n≤3k and every color of positive multiplicity occurs at least twice, then
\[
 \tau(G)\le 2k .
\]
In particular this applies when W is the edge set of a no-private maximum packing in a four-clique-free graph with no single-page colors, provided each packed side lies in at most two contacts. The degree condition counts contacts only. Arbitrarily many triangles on W are allowed at every packed side. In an edge-minimal strict failure every edge occurs in at least two triangles by the ordinary deletion argument. In the no-private application, a free edge cannot even lie in a four-clique unless all four edges to two tips are packed, so the local four-clique exclusion only restricts cliques that meet free edges.

## General estimate

Use a uniform independent sign at each vertex of G. Buy the W sides with equal signs. Every triangle on W is covered. Call a contact active when its two W sides cross. Buy every color with an active contact, provisionally. For a color u of multiplicity d_u the payment probability is (1−2^(−d_u))/2. Indeed its endpoints must have the same sign with some tip opposite. Put h=∑_u(1−2^(−d_u)).

Call a contact unique if active while no other contact of its color is active. Let J be the graph on unique contacts, joining two when they share a W side. The unique contacts are all of different colors, so for a matching in J we may replace both color purchases at each matched pair by their one shared W side. This saves at least the cardinality of the matching.

The graph H is simple and triangle-free. Three pairwise incident W sides either form a triangle, whose closing sides are in W, or form a star, whose pairwise adjacencies in H would require a U triangle. Thus J is the line graph of a subgraph of H, and it is also triangle-free with maximum degree at most two. Write L for its number of edges and D for its number of degree-two vertices. A matching of size at least L−D exists by taking one edge in every nontrivial path component and ignoring cycles.

For a degree-two vertex v of H let u,w be the colors of the contacts on its two incident edges. Their colors are distinct since the pages of one color form a matching. We will use
\[
 \Pr(\text{both contacts unique})\ge 2^{-(d_u+d_w+1)}.
\]
Conditional on that event, the chance that a given next contact in either direction is also unique is at most one half. The geometric verification follows below. Consequently E[D]≤E[L]/2. Indeed, conditional on each particular potential edge of J being present, each end has at most one possible continuation, present with probability at most one half. Sum over edges, counting a degree-two vertex twice. Therefore
\[
 2\tau(G) \le n+h-\sum_{v:\deg_H(v)=2}2^{-(d_u+d_w+1)}. \tag{1}
\]

## Sign check

For two adjacent contacts the three W sides can form either a star or a path. They are simultaneously crossing with probability 1/8. For each color all its other tips are required to have the same sign as its endpoints. In a star tb,ta,tc the two colors ba,ac have the same sign at their endpoints, and none of the three leaves can be another tip. In a path ca,ab,bd with colors cb,ad, none of the four vertices can be another tip, since that would require the edge cd and a four-clique. The two lists of other tips are disjoint in this case, since a common one would see all four points, giving a four-clique on a contact. Thus all sign requirements are consistent and we prescribe at most d_u+d_w−2 more signs. This proves the lower bound.

For a continuation at the last side in the star tb,ta,tc, the further W side is tz or cz, where z is new. The missing one of tz,cz is present in U. Indeed when tz is chosen it must be distinct from the preceding sides, and when cz is chosen the opposite side tz must be a color. In either case z sees t and cannot be another tip of ba or ac by the four-clique exclusion. Its sign is unconditioned.

In the path ca,ab,bd a continuation has W side bz or dz, with the other side a color. Here z is new, since a repeated old point would require a reused side, a side in the wrong class, or the missing edge cd. For bz, z cannot be a tip of ad since dz is in U. If z is a tip of cb, its sign is forced equal to b, making crossing impossible. Otherwise the sign is free. The case dz has the same argument with ad and cb interchanged. Thus the next side has probability at most one half to cross in all cases, proving the conditional assertion.

## Counting

Let m be the number of contacts and o the number of degree-two vertices of H. Then m≤n and o≥2m−n by summing degrees. Assume now all positive multiplicities are at least two, and put E=∑_{d_u>0}(d_u−2). Then
\[
 h\le 3m/8-E/4.
\]
The d=2 contribution is 3/4, with each additional contact increasing the contribution by at most 1/8. For the sum in (1) write w_u=2^{2-d_u} for used colors. At a degree-two vertex the summand is w_u w_w/32, with w_u w_w≥1−(1−w_u)−(1−w_w). Each color has at most 2d_u incidences with these vertices and
\[
 2d(1-2^{2-d})\le 3(d-2)\quad(d\ge2)
\]
by checking 2,3,4,5 directly and then using 2d≤3(d−2). The sum is thus at least (o−3E)/32. Substitution gives
\[
 2\tau(G)\le \frac{33n+10m-5E}{32}. \tag{2}
\]

For each used color choose any two of its contacts. On the m−E selected contacts draw adjacency for sharing any physical side. This is a triangle-free subcubic graph. Each W side gives at most one other neighbor, and the color gives one other. Three pairwise adjacent triangles could not all share a side by these degree bounds. Sharing three distinct sides would make three faces of a four-clique, excluded here. By [Staton's theorem, quoted as Theorem 1 by Cames van Batenburg, Goedgebeur and Joret](https://arxiv.org/pdf/1911.12471#page=2), an independent set of at least 5(m−E)/14 vertices exists. This is an actual packing. Therefore 5(m−E)≤14k. With m≤n≤3k we get
\[
 33n+10m-5E=33n+5m+5(m-E)\le (99+15+14)k=128k.
\]
This proves the claim. In fact (2) gives 2τ≤(38n+14k)/32 even when n is not constrained relative to k, under the other assumptions above.

The proof does not require a strict minimum, or that W decomposes into triangles. The remaining case of unbounded contact degrees is essential to this method. The merging argument is limited by the number of contacts using a shared W side, while the subcubic independent set estimate only sees two contacts at any one W side.
