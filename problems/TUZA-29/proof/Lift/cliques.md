# Polygon bound allowing four-cliques, shared chords and single triangles

Ordinary argument, pending independent review. Uses the alternating path argument in polygons.md. This is a sufficient structural result, not a claim that the hypotheses can always be realized.

## Setup

Take a collection of edge-disjoint triangulated polygons, with each polygon using distinct graph vertices, all its triangular faces actual G triangles, and each polygon dual tree admitting a perfect matching. Pair the faces as in polygons.md into r quadrilaterals with matched diagonals called spines. Let S be p further pairwise edge-disjoint triangles with no polygon edges. Suppose r+p=ν(G). These hypotheses guarantee that choosing one face of every quadrilateral compatibly along all nonmatched links and including S gives a maximum packing. Each tree admits such a choice even with a prescribed state at one node, by rooting it there.

Write W for all polygon edges that are not spines. A quadrilateral with spine xy and opposite tips a,b is complete if ab belongs to G. Call ab its chord. This edge cannot belong to its own polygon, since it crosses the spine in that polygon's drawing. Initially buy every spine and all sides of S. Mark as removable each complete quadrilateral whose chord is still unbought and satisfies one of these conditions.

1. The chord is not in W.
2. It is in W, in another polygon B, and its home polygon A and B have at most two graph vertices in common.

Delete all removable quadrilateral nodes from the contracted forest for the purpose of *counting runs*, without deleting graph edges. Let c be the number of nonempty remaining components. Let h be the number of distinct still unbought chords of complete nonremovable quadrilaterals.

**Bound.** There is an ordinary triangle edge cover of size at most

    2ν(G) + p + h − c.

Thus the usual Tuza bound holds if p+h≤c. In particular any balanced collection (p=0) in which every two polygons share at most two vertices works without a four-clique hypothesis. For a four-clique-free graph the sufficient condition is simply at most one unpaired triangle per polygon on average.

## Proof

Buy all chords of all complete quadrilaterals not already paid. This costs at most the number u of removable quadrilaterals plus h. A surviving triangle T meets each quadrilateral in at most one wing since two such edges would require a purchased spine or chord. Since T also misses S, the alternating obstruction in polygons.md gives a polygon A, two distinct wings of T sharing a vertex x, and a path of matched face pairs between them at x. The third edge of T is outside A. Indeed all triangles made of edges of a triangulated polygon are faces, by convexity and noncrossing, and every face contains a purchased spine. Thus the two specified wings are the only edges of T in A.

No removable quadrilateral can occur on this path. Suppose one does, with spine xy and tips a,b. Replace the choice in that quadrilateral by yab, avoiding both wings at x. Its chord ab is distinct from the third edge of T since ab has been purchased. In A, deleting this node from the contracted tree separates all incident links into different branches. Any edge of T in a branch attaches that branch at a wing through x. To see this, follow the specified path from the deleted node toward the incident face containing the edge. If that face is itself in the deleted node, the edge can occur in another node only across the link on that same wing. Otherwise the unique path uses a link at x. Each of the two distinct wings of T lies in at most one such branch, and if both occur in branches, they are different branches. This follows also by listing the quadrilaterals along the x fan. Even where T uses a wing shared by two remaining nodes, one can avoid this wing within its branch. Choose away from that link at both its ends, extending independently on the two resulting subtrees. For a boundary wing simply prescribe one state. The other branches need only avoid one wing of yab at their attachment. This gives one mutually compatible face per remaining node of A, avoiding T and yab.

In any other polygon we need avoid at most the third edge of T and the chord ab of the replacement. These are in different polygons if both occur. Indeed by condition 2 any polygon B containing ab intersects A in just a,b, and the third edge of T has both ends in A and is distinct from ab. Condition 1 needs no such argument. Both edges avoid S and the spines, so in each other polygon one can avoid the single required wing by the same rooting or splitting argument. Together with S, the replacement and T, this packs r+p+1 triangles, a contradiction.

It remains to take the runs from polygons.md on just the nonremoved nodes, buying all but two consecutive wings of every run. The path witnessing any surviving T lies in a single remaining run. Two consecutive wings cannot be the two contacts of T since the chord is either absent or purchased. Each link of the remaining forest is charged at most once. There are r−u−c such links, giving total cost at most

    3p + r + u + h + (r−u−c) = 2ν(G) + p + h − c.

The hypotheses concern genuine polygon blocks and edge-disjoint single triangles. In particular the p singletons cannot merely be an arbitrary exposed set of a maximum matching in a larger dual tree. Those faces could use physical edges needed by the other choices.
