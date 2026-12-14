# A balanced cover of projected contacts, including odd cycles

Ordinary argument. This is a conditional cover theorem. No existence of the required projection is claimed in general.

## A finite projection lemma

Start with a finite simple graph D whose edges are marked as directed one way or both ways, with at most one outgoing arc per vertex. On each edge uv impose a covering requirement using the endpoints u,v, optionally allowing a third specified vertex z as well. It suffices to buy one of the indicated two or three vertices per requirement. Since an edge consumes at least one outgoing arc, every component is a tree or has one cycle. Any cycle must be directed around the cycle and all its vertices have spent their outgoing arc there.

Call a component odd if it has an odd cycle. Make an auxiliary directed graph on components. Draw an arrow whenever an edge of an odd cycle has a third vertex in the indicated destination component. Suppose the following conditions hold.

1. Every odd cycle has length at least five. Each of its edges has a third vertex in a different component from that cycle.
2. No pair of components has arrows both ways.
3. For edges with cyclic indices i−1 and i+1 on the same odd cycle, their third vertices are in distinct components with no arrow between them in either direction.

Then there is a distribution of covers in which **each vertex is bought with probability exactly one half**. In particular for any nonnegative vertex costs some cover costs at most half their sum.

### Initial choices

In each component with no odd cycle take one of its bipartition classes uniformly. In each odd component independently choose a uniform cycle edge as a break. Buy the bipartition class of the component minus the break that contains **both** break endpoints. This pays all requirements already. Use the term root for the unique cycle vertex through which a vertex off the cycle is attached, and assign every cycle vertex to itself.

For an odd component with cycle length l, a cycle vertex and all vertices at even distance from it in its attached tree are bought initially with probability (l+1)/(2l). The other vertices have probability (l−1)/(2l). This follows by counting the alternating patterns from the l possible breaks. Thus every initial purchase probability lies between 2/5 and 3/5.

### Proposed and successful changes

At the two break endpoints a,b, consider flipping the choices on the entire attached tree, including its root. At most one flip is to be made per component. A flip at a leaves the break covered at b, and would miss just the other cycle edge at a in the ordinary two-endpoint test. Call that edge's third vertex the support for that flip. The supports of the two possible flips are precisely the two vertices in condition 3.

Propose a flip if at least one of its two possible supports is initially bought. Choose uniformly among available flips, with fresh independent randomness. For a fixed break, the two availabilities are independent, as they come from different components. Thus the conditional probability of proposing a given flip is at most

    (3/5)(1−(2/5)/2) = 12/25.

A proposed flip succeeds only if its support is not in an attached tree proposed for flipping elsewhere. This test uses the proposals, before taking any actual flips. Any subset of successful proposals can be applied simultaneously, since no support needed by these flips can be lost and every other edge requirement stays paid.

Fix a component C, its break and one of its two proposed options. The probability that its support is initially bought and safe from a proposal is at least 2/5. For a bipartite support component there are no proposals there. In an odd support component of length l, if the support is at odd distance from its root and initially bought, the root is unbought and cannot be a break endpoint. For even distance, subtract at most (2/l)(12/25) from the initial probability. This leaves

    (l+1)/(2l) − (2/l)(12/25) = 1/2 − 23/(50l) ≥ 2/5.

These probabilities remain valid after fixing C's break, by condition 2. Moreover safety and availability of this support together are independent of the other support's initial availability. The first event uses only its component's randomness and the initial choices in components to which it sends arrows. These exclude C and the other support component by conditions 2 and 3. Therefore the probability of successfully proposing the specified option, for this break, is at least

    (2/5)(1−(3/5)/2) = 7/25 > 1/4.

Each cycle vertex belongs to two possible breaks. Consequently the unconditional probability of a successful proposal at a given root is at least 14/(25l), greater than 1/(2l). Thin the successful proposals separately so the actual flip at each root has probability exactly 1/(2l). Such thinning is possible using the ratio of the desired and the attained probability. Each actual flip removes the even-distance purchases at that root and adds its odd-distance vertices. This proves the stated marginal probabilities, including for trees with arbitrarily unbalanced bipartitions.

## Application to an ordinary triangle packing

Use a maximum packing P and one private page per owner with its tip nonadjacent to the opposite vertex, as in [the one-packing argument](soft.md). No assumptions are made here about triangles in the base graphs at individual tips. Call the nonbase sides of an owner its spokes.

Buy all bases and any additional set A of spokes. For every triangle still unpaid, use the designated pair of spokes and marks constructed in the first section of that argument. Recall that the designated pair for xab is xa,xb from owners with a common chosen page tip d and bases through x. If ab is free both are marked. If ab is another spoke only the one at the center of this third spoke is marked.

Choose a set V of unbought spokes containing both members of every surviving designated pair. Make D on V with an edge per such pair, directed out of each marked end. The third spoke if present may be counted as an optional third vertex whenever it lies in V. Require

* each vertex of D is marked at most once,
* for each edge on an odd cycle its third side is a spoke in V.

These are sufficient to cover all triangles with the bases, A, and at most floor(|V|/2) more spokes. In particular |V|≤2(k−|A|) suffices for the one-maximum assertion at k=|P|.

### Why the other projection conditions are automatic

Each component of D consists of spokes with the same base endpoint x and the same chosen tip. The centers on those spokes are distinct. In a cycle write its vertices as x a_i in the direction of the cycle. An edge with a free closing side would use both ends as outgoing arcs, which is impossible in a cycle. Hence a_i a_(i+1) is a spoke centered at a_i and based at a_(i+1). Its component when retained has base endpoint a_(i+1), different from x. An arrow back between these groups would require the packed spoke x a_(i+1) to be centered at x, whereas its center is a_(i+1). This proves the no-return condition.

There cannot be a directed cycle of length three. The three sides between the centers would themselves form a triangle, with each side a spoke centered at a different one of its vertices. Each side belongs to a different owner because two spokes of any owner would have the same center. Switching these three owners to their selected pages would free the triangle. Indeed the owners intersect in pairs at a vertex that is the center of at least one of the pair, so their pages cannot collide. A strict enlargement is impossible.

Finally the two candidate destination components in condition 3 have different base endpoints u=a_i and v=a_(i+2). If there were an arrow between them in either direction, uv would be an unbought spoke. Then xuv is an unpaid triangle whose designated pair is xu,xv, since those two spokes point into x with the same chosen tip. This would add a chord of the cycle. Its endpoints already spend their outgoing arcs on the cycle, impossible. This proves condition 3, so the projection lemma applies.

## Remaining limitation

If all unbought spokes are retained, the first test can fail at spokes with many marks. Buying such a spoke reduces the remaining budget by one, which suggests omitting its mate from V as well. Such an omission can fail because the mate is a designated contact elsewhere or a third side needed on an odd cycle. No proof that a suitable A,V always exist is supplied here.
