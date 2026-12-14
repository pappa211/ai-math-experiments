# The separated bound over a canonical tight old graph

TUZA-29, 14 December 2026. Pure proof, pending independent check.

Let A be an arbitrary finite triangle-free simple graph. Fix any collection of four-element sets, called blocks, with pairwise intersection of size at most one. Two disjoint edges of A are mates when their four endpoints form a block. Each edge has at most one mate. In an active four-cycle on a block there are two different pairs of mates. Call a matching admissible if it does not contain both mates of any pair. Write r(A) for the maximum size of an admissible matching and b(A) for the minimum vertex cover size.

**Theorem.** We have b(A) ≤ 2r(A).

This implies the separated bound of [the apex note](../ApexBridge/separated.md) for every triangle-free A, allowing absent edges, if the old graph F is composed of complete four- and five-vertex triangle components plus unsupported edges. Take as blocks the four-vertex components. Any admissible matching can be avoided by an old maximum. On a four-clique it forbids at most one edge. On five points, choose a center avoiding all forbidden edges and partition the other four points by a perfect matching avoiding those edges. Append the center to both pairs. Thus p(F,A) ≥ ν(F)+r(A). In fact equality holds since each double hit on a four-clique costs one unit of old packing and can be repaired by dropping one matched edge. The theorem gives τ(F)+b(A) ≤ 2p(F,A), for any value of b(A)−μ(A).

## Simultaneous induction

Call a graph tight if b=2r, and critical if deleting any one edge lowers b. Isolated vertices may be retained. A pair of distinct vertices x,y blocks the maxima if no maximum admissible matching avoids both vertices. We prove the theorem together with these statements.

1. In a tight critical graph every edge has a mate.
2. In a tight critical graph every blocking pair x,y consists of one endpoint each of two isolated edges that are mates. Here an isolated edge is a connected component on two vertices.

Use induction on the sum of the number of vertices and the number of edges. The empty graph is immediate. Deletion retains the fixed block system, intersecting with the remaining vertices and discarding sets of size below four. No new mate relation on remaining edges is introduced.

We use these elementary facts. In a critical graph a vertex of degree one lies on an isolated edge. Otherwise a different edge through its neighbor could be deleted and a minimum cover of the remaining graph could be chosen to include that neighbor, by exchanging the degree-one vertex for it if necessary. In a critical graph every nonisolated vertex belongs to some optimum cover, by deleting an incident edge and restoring that vertex. In any tight graph of smaller size a single vertex can be avoided by a maximum admissible matching. Indeed deletion drops b by at most one and the induction inequality applies.

### Arbitrary smaller tight graphs

In any smaller tight graph D, shrink its edge set at fixed b to a critical graph C. This gives r(C)=r(D) by induction, and every edge of C has its mate in C. An extra edge of D outside C thus conflicts with a matching in C only on vertices. Its endpoints must block the maxima of C. By statement 2 at smaller size it is a cross edge between two isolated edges of C that are mates. Consequently these extra edges occur entirely inside disjoint four-vertex sets on the isolated paired components, and add no new supported vertices. Every nonisolated vertex of D can be included in an optimum cover of D. Indeed each such four-vertex group is still triangle-free and has a perfect matching, so is bipartite with two vertices in each part. Either part is an optimum there. Elsewhere use criticality of C.

### The inequality

A failure at the present size is critical by the smaller inequality. Deleting any edge gives b=2r+1 for the original graph. Write e=uv for any edge. A matching on the remaining vertices can append e if its mate, when present, is forbidden. If e had no mate, deleting its endpoints would give b−2 ≤ 2(r−1), impossible. Thus e has a mate f=ab, and for D=A−u−v−f we obtain

    b−3 ≤ b(D) ≤ 2r(D) ≤ 2(r−1) = b−3.

Both a and b (here b as endpoint of f) must be isolated in D. Otherwise an optimum cover of D including a supported endpoint of f extends by just u,v. The edge f cannot be isolated in A either, since then one could choose f, forbid e and lose at most two units of covering cost. Criticality now gives both endpoints of f neighbors in {u,v}. They have different such neighbors by triangle-freeness, and applying the same argument with the two mates interchanged shows the resulting four-cycle is a component. A four-cycle is not critical, a contradiction.

### Tight critical graphs have no unpaired edge

Suppose uv has no mate. Deleting its endpoints gives a smaller tight graph D of rank r−1 by the same bounds. Take its critical core C as above. Write X=N(u) minus v and Y=N(v) minus u. These disjoint sets each have at least two vertices. For instance an empty X would let us add v alone to a D-cover. If X consists of x alone, x has a neighbor in D by criticality and triangle-freeness. An optimum D-cover including x extends by adding just v.

For any x in X and y in Y the edges ux,vy can be appended to any maximum admissible matching of C avoiding x,y unless they are mates of each other. Indeed every C edge already has its mate in C. At most one choice of x,y makes ux,vy mates. The block would contain u,v, hence is unique, and X and Y are disjoint. For all remaining choices x,y block the maxima of C. Thus they lie on opposite edges of an isolated paired group of C. The complete bipartite graph between X,Y remains connected after removing at most one edge. Every vertex belongs to at most one such isolated group, so X and Y all lie on the same four vertices, with X on one edge and Y on the other. This contradicts independence of X.

### Blocking pairs

Suppose x,y block all maxima in a tight critical graph. Then D=A−x−y is tight of rank r−1. Again let C be its critical core. Every extra D edge has its endpoints on a four-vertex block made of two isolated edges of C. The only possible mate for such an edge also lies on that same block, by uniqueness of a block on any two vertices. Thus no edge meeting x or y can have its mate in D. By statement 1 just proved, all edges touching x or y come in mate pairs wholly among these touching edges. Each pair uses both x and y. Hence all such edges lie in the same block {x,y,a,c} and run from {x,y} to {a,c}.

There is at least one pair since b(A)=b(D)+2. Neither a nor c is supported in D, since otherwise an optimum D-cover could contain one and we could add the other. Thus these four vertices form one or two components disjoint from D. Criticality excludes a four-cycle, leaving exactly two isolated paired edges. This completes the induction.

## Scope

This proof applies without a deficit bound on A. The canonical old-graph hypothesis was used on F itself. Classification only of tight ordinary proper subinstances does not yet put a least failing separated pair in this setting when τ(F)<2ν(F).
