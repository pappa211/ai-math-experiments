# What the split projection controls

Ordinary observations, 14 December 2026. The terminology d_G(X) follows averaging.md. These observations do not prove the graph criterion.

## Repeated colors in an ordinary matching

Fix a cut X. The crossing edges of G are the vertices of the projected graph L. A split triangle gives the edge between its two crossing edges, colored by its internal base. A packing is a rainbow matching. The ordinary matching alternative is

    d_G(X) = min_J [ τ(L−c(J))−|c(J)| ],

where J ranges over ordinary matchings and c(J) is the set of colors represented by J. Indeed one can keep one representative edge per color. As before, τ in this formula permits purchase of vertices or colors.

Maximize |c(J)|, and then maximize |J|. Every residual edge meets a row of J whose color appears just once, or meets both rows of a color which appears exactly twice in J. Otherwise each color has some matched representative avoiding the residual edge, allowing an augmentation. For a doubled color xy with rows on tips a,b, the two pairs of crossing edges are {xa,ya} and {xb,yb}. A split triangle meeting both must use xa,xb or ya,yb and has base ab. If it exists then x,y,a,b induce a four-clique. Thus in the four-clique-free case every residual demand meets a singleton row, and in general all the other demands can be paid by at most one per double color. The unassigned budget for singleton rows is at least their number, plus one for every repeated color not needed in this step. Obtaining an adequate cover of the singleton demands remains open.

## One private side per triangle

Suppose there is a fixed red edge set such that every triangle has exactly two red edges and its remaining blue edge occurs in exactly one triangle. Put J on the red edges by making each triangle an adjacency of its two red edges. For X let O be the crossing red edges, A the other red edges, and H the bipartite subgraph of J across O and A. A triangle is split exactly if its J edge meets O. On H its base is the endpoint in A, and on J[O] its base is the private blue side.

Put u=|O|−μ(H), the number of O vertices left by a maximum H matching. By Hall's theorem u is the maximum of |D|−|N_H(D)| over subsets of O. Take any maximizing D. Every maximum matching of H covers all of N_H(D) using mates in D since otherwise more than u vertices of D would be exposed. Take this matching as split packing. The bases it purchases include N_H(D). Keeping a maximum independent set of J[D] unpaid and buying all the other O vertices covers every residual split demand. Therefore

    d_G(X) ≤ u−α(J[D]).

The inequality is strongest for the union of all maximizing D, itself maximizing by submodularity of neighborhoods. For a lower estimate a split packing is a matching of J. The residual still contains all demands in J[O] except for a matching there. These require at least |O|−2α(J[O]) purchases by replacing any purchased blue side with an endpoint and noting that deleting a matching can at most double independence. Hence

    d_G(X) ≥ max(0,|O|−|V(J)|/2)−2α(J[O]).

The upper estimate is not always nonpositive. The balanced-cut expectation of the upper estimate remains open here even for cones. In a triangle-free red graph the signs of all red edges in each closed J neighborhood under a random vertex cut are independent, since those edges form a forest. They need not be globally independent.

## A failed Hall remedy for a prescribed cut

Requiring every distinct active base to have a distinct adjacent crossing edge still permits d_G(X)>0 in graph instances. Let Q be a triangle-free graph on n points with the two strengthened properties below. On one side put these n vertices with edges Q. On the other put one universal tip o for all of Q, together with a separate tip w_i for each vertex i of Q. Join w_i to i and all its neighbors in Q. There are no edges between tips. For each color ij use its row at w_i, ordered by i<j, and designate the crossing edge w_i j. They are distinct across all colors.

The projection is a copy of Q on the o spokes and one star per w_i on the other spokes, with repeated colors. A split packing has at most n/2 rows on o and at most one per star, hence removes at most 3n/2 colors. Choose the following properties, obtainable by a sufficiently large equal independent blow-up of a fixed triangle-free base with no isolates and independence ratio below 1/24 as in averaging.md.

1. Any subset of at least n/6 vertices spans more than 4n edges.
2. Minimum degree is greater than 72.

For 1, in a base of order q and blow-up by m, at least q/12 classes must meet such a subset in at least m/12 points. Otherwise the subset has size below n/6. At least two of these classes are adjacent, supplying at least m²/144 edges, greater than 4n for sufficiently large m. Property 2 follows from no isolates.

If the residual cover has cost at most 3n/2 then at most 3n colors in total are removed or paid. The unbought o spokes represent fewer than n/6 vertices by 1. A star with no vertex paid there has all its more than 72 colors removed or paid. Each color belongs to only two stars, so at most n/12 stars can have this property. Thus the cost is strictly above 5n/6+11n/12>3n/2, impossible. Hence d_G(X)>0 despite the color representatives. This is a prescribed-cut obstruction only. The unused stars can be covered by their centers, and the full graph is not claimed to violate Tuza.
