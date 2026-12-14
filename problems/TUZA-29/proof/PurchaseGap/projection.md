# The projection after switching among several alternatives

Ordinary argument. This is a necessary condition, not an exclusion of a strict minimum. It uses the common-tip observation in [the review of C2](../../review/C2-comparison.md).

In a four-clique-free graph G take a minimum triangle cover C and, among all maximum packings, one P minimizing the number of sides lying in C. Call a packed triangle B,N,R according as it has one, two, three sides in C. Use b,n,r for the counts, D for the purchases outside P, d for their count, and U for the unpurchased sides of P. A page is an external triangle meeting P on just one side, called its base. A B triangle qualifies if some unpurchased base on it has at least two distinct pages having just one purchase each. Take any set X of qualifying triangles and one such base per member. Let A be those bases.

Delete A and all packed purchases outside X, leaving H. Then

1. Every triangle of H contains some element of U outside X.
2. If a triangle of H contains just one element of U outside X and that element belongs to an N triangle, then the H triangle has at least two purchases.
3. The cost of H is at least d.

For the first two facts, consider a triangle T in H. At each member of X touched by T the contact is one of its two nonbase sides, called spokes. We can switch all these members to their qualifying pages simultaneously while avoiding T. Here are the details. A qualifying page can share no other side with T, since three triangles meeting on three different sides would form a four-clique. The touched owners meet pairwise at vertices of T. If two owners meet at v, a page tip at one cannot be a vertex of the other. Indeed it would then be adjacent to v by a packed side, but the tip is adjacent to the base endpoints only by unpacked sides and nonadjacent to the remaining owner vertex by the four-clique exclusion. Consequently two pages can collide only if the common vertex of their owners is on both bases and the tips agree. Orient each spoke of T toward its base endpoint. A colliding pair would point into the same vertex of T, and at most one pair can do this. Since each owner has at least two choices of tip, avoid that collision. The resulting packing is maximum with unchanged purchase count. In case 1 if no outside unpurchased side occurs, T now appends, impossible. In case 2 T can replace the one N triangle, so cannot have fewer than two purchases. Finally the deleted edges cost |X| plus the number of packed purchases outside X. This is the number of packed purchases, since each member of X has just one. Restoring them proves 3.

In particular suppose all B triangles qualify and take X to contain all of them. Let L be the n unpurchased N sides and Y consist of D and the b purchases on B triangles. Then **every triangle of H lies in L∪Y**, with one or two sides in L. Indeed the two L sides case requires a purchase, and in the one L side case the two other sides are purchases by 2. Neither a remaining unpurchased side of a B owner nor any unpacked unpurchased side participates. Thus

    d ≤ τ(H) ≤ min(n, floor((n+b+d)/2)).

The last estimate is the ordinary cut bound, which can be strengthened by the excess of a large cut. In a strict edge-minimum, d=b−r+1. Even n≥d does not contradict that relation.

### Why two pages arise without imposing them directly

Consider the bipartite graph joining each purchase in D to each B triangle on which it has a page with just one purchase. If a nonempty set S of purchases violates Hall's condition and is inclusion-minimal with that property, its neighbors number |S|−1. Each neighbor sees at least two members of S by testing individual deletions. Those pages must use the same base, since pages on different bases are edge-disjoint in a four-clique-free graph and would augment P. Thus every neighbor qualifies, and the first three conclusions apply to the set of neighbors as X. When r=0 and G is an edge-minimal strict failure, such an S exists since d=b+1. It can be a singleton with no neighbors, and there is no inference that X contains every B triangle.

The unhandled cases include private triangles at unused purchases meeting two packed unpurchased sides, neutral triangles on the unpurchased N sides, and the possible absence of two-page witnesses at many B triangles.
