# Every nonempty fan at one prescribed vertex can fail the cost test

Ordinary argument, 14 December 2026. The examples here are triangle families of simple graphs. They do not obstruct choosing a different vertex. In fact a two-member fan at an ordinary point always passes the test.

For each integer k≥3 there is a finite graph G and a vertex v such that, for every packing P of m≥1 triangles through v,

    τ(G) − 2m − τ(G−E(P)) > m(1−2/k).

The largest possible m at v can be arbitrarily large even compared with the ordinary slack 2ν(G)−τ(G) as k grows. The graphs satisfy Tuza, every edge is in at least two triangles, and all triangles form one component under sharing edges.

## Choice of base family

Choose n minimally so that a linear triple system A on n points with no Berge triangle has independence number α<n/k. Here a Berge triangle uses three distinct triples whose three pairwise intersections include three distinct points, and independent means containing no triple.

For existence choose each triple on N points independently with probability N^(−7/4). The expected number of pairs of triples sharing two points is O(N^(1/2)), and the expected number of Berge triangles is O(N^(3/4)), since three such triples use at most six points. With probability tending to one fewer than N such configurations occur. For any one set of ceiling(N/k) points let X count the chosen triples in it. Its mean is Ω_k(N^(5/4)). By Markov applied to exp(−X),

    Pr(X≤N) ≤ exp(N−(1−1/e) E[X]).

Summing over at most 2^N sets proves that with positive probability they all span more than N triples and the number of configurations is below N. Delete one triple per surviving configuration.

By minimality every point is in a triple and A is connected through points, since some component of any disconnected example has the strict ratio. For every nonempty set W of points,

    α(A[V∖W]) ≥ (n−|W|)/k.

This is also true when the remaining set is empty.

## Graph and costs

For each of the b triples place a complete four-set on that triple and a new private point. Join a fresh vertex v to the n original points only. By linearity and absence of Berge triangles, the triangles avoiding v are exactly the four per block. Indeed a triangle of old points either uses all its sides from one block, or its three blocks are distinct and give a Berge triangle. The pages at v are given by all base pairs of the b triples. Every edge in a block has multiplicity at least two, and a spoke to v belongs to two pages per incident block. Point connectivity of A gives triangle connectivity through the pages.

Once the unpaid spokes are specified by their tips Y, each block costs two, plus one if all three base points are in Y. This follows from the two opposite pairs on a four-set, or the three base pairs if all are demanded. Deleting one point from every triple contained in Y leaves an independent set. Hence

    τ(G)=2b+n−α.

A packing through v is an ordinary matching of base pairs and hits each block at most once. Its maximum size is μ. It can always be supplemented by one triangle per block avoiding the prescribed pair if any. No packing can use two non-apex triangles in the same block. Thus ν(G)=b+μ. The unmatched points in a maximum base matching contain no base edge, so n−2μ≤α, giving 0≤2ν(G)−τ(G)≤α. Also μ≥(n−α)/2 and α<n/k, as claimed.

For a given apex packing with m triangles let W be the 2m matched tips. Each marked block retains two faces sharing the opposite pair and now costs one. It cannot have a demand from the other apex pages, because it has only one original point outside W. The same independent-set calculation gives exactly

    τ(G−E(P)) = 2b−m+n−2m−α(A[V∖W]).

The stated gap follows by substitution and minimality of n.

For comparison let abc be a base triple and z its private point. At a use P={acz,vab}. All four non-apex faces of the block are hit, and every page based in it loses a spoke. Other blocks keep their four faces. The residual price is 2(b−1)+n−2−α(A[V∖{a,b}]) ≥ τ(G)−4. This demonstrates the role of prescribing the pivot.
