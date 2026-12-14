# Bare owners can have unbounded overlap on selected edges

Ordinary argument, 14 December 2026. Awaiting independent review.

Let P be a packing of triangles in a finite simple graph G such that **every triangle meets at least two packed edges**. Thus P is maximal with no private alternative triangles. No maximum assumption is needed. Call a packed edge high if it occurs in at least four graph triangles. Suppose every triangle contains at most one high packed edge. Then τ(G)≤2|P|. Multiplicities of the high edges and the other edges outside P are unrestricted. No four-clique exclusion.

In fact the restriction on high edges can be weakened. It suffices to have any collection X of packed edges with all remaining packed edges on at most three triangles each, color X with three colors, and meet the following requirements.
* A triangle with just two packed edges both in X has different colors on them.
* A triangle with three packed edges all in X is nonmonochromatic.
* Each packed edge outside X is on a triangle with three packed edges, at least two outside X.
* At a packed edge outside X the triangles with just one uncolored packed edge forbid at most one distinct color.

For the initial case color all high packed edges zero. The last condition uses the owner.

## A list coloring argument

Color the remaining packed edges, called variables, so that the packed edges of every triangle are nonmonochromatic. The two-color exclusions then supply three separate covers by taking the complement of each color inside the packing. At least one costs at most 2|P|.

Use lists of three colors. Clauses containing just one variable can forbid one color on it, or are already satisfied. With two variables, there is either an ordinary inequality or just a prohibition on both taking one specified color. With three variables forbid all three equal. Retain even clauses which are always satisfied with the new lists if they originally had two or three variables. Call a two-variable prohibition on a single repeated color or a three-variable clause weak. Every variable is in at least one weak clause. The resulting list size is at least the number of remaining incidences, since each variable began with at most three incidences.

By the final condition each list has at least two colors. Under the initial assumptions every unary clause forbids only color zero.

On a connected component of the constraint hypergraph, one vertex of list size greater than its degree suffices. Order the vertices by decreasing distance to that vertex in the adjacency graph, then color in order. All except the last have a clause with a later variable, and a clause forbids at most one color at its last vertex. This also handles singletons.

Suppose then that a connected component is not colorable. Every weak ternary clause must disconnect it into three components on deletion. Otherwise choose two of its variables joining distinct components if there are two, and any two if the result is connected. Replacing the clause by an ordinary inequality on these two restores connectivity and gives a strict degree surplus at the third. This gives a coloring respecting the original clause, a contradiction. Likewise a weak binary clause must disconnect the component in two. If not, delete it and forbid the specified color at one end. The opposite end has a surplus and the stronger problem has a coloring.

Now take the components formed by ordinary inequalities alone, including singleton variables. Join them to the weak clauses by one incidence for each variable in a weak clause. This connected bipartite multigraph is a tree because every weak clause separates all its variables, even when all other clauses are available. Each clause has degree at least two. Thus a leaf is an ordinary component with a single weak incidence. But every variable has such an incidence, so this component is one variable of degree one and list size at least two. This contradicts the coloring obstruction.

## Boundary

The proof extends to any family of distinct triples with pairs as resources. Even the geometry of the edges is unused after the constraints are formed. The difficult step is to select and color the X portion, or obtain slack from the unrestricted packing condition when many pairs of X edges themselves need different colors. For example the pure two-packed-edge graph can have arbitrarily high chromatic number in the bounded-exchange obstruction in ../local/. That example has no private alternatives for its designated packing, but it is not maximum.
