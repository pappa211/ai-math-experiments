# A cost gap at every single pivot

Ordinary argument, 14 December 2026. This refutes an induction criterion for an arbitrary family of triples, with each pair of points used as a resource. It does not disprove the cover inequality, and the example is not the triangle family of a graph.

For a family F and point x, let Q be the members avoiding x and J the graph on the other points with ij an edge when xij is a member. For any ordinary matching M of J let Q−M delete all members using any pair of M. Define

    g(F,x) = τ(F) − max_M (2|M| + τ(Q−M)).

Here τ denotes covering by pairs and ν denotes packing with no repeated pair. If g(F,x) ≤ 0, the inequality τ ≤ 2ν on the smaller family Q−M proves it on F by adjoining the |M| members at x. There is a family on 289 points with g(F,x)=3 at every x. All supported pairs have degree at least two. The family has τ=10115 and ν=5491.

For calculation, the price of buying all pairs of M in a Q cover is |M|+τ(Q−M), allowing purchases outside the shadow of Q when required. In particular if every matching can be so bought at price τ(Q), the maximum in g is τ(Q)+μ(J), where μ is ordinary matching number.

## The small family

In the projective plane over the field of three elements let V be the 13 points and let the 13 lines be four-sets. Concretely the points are one-dimensional subspaces of a three-dimensional vector space, the lines are two-dimensional subspaces, and two points determine exactly one line. Each point lies on four lines. Take a new point v. The small family H consists of all triples within each line, and the triples vij for all pairs ij of V.

A cap is a set containing at most two points of each line. The maximum cap size is four. The three coordinate points together with the point represented by (1,1,1) form a cap. For a five-cap, all four lines at any cap point must join it to other cap points. Thus there are no lines meeting the cap just once. The four lines at any external point would partition the five points into sets of sizes 0 or 2, impossible.

For any point u and any two other points b,c on a common line with u, a four-cap avoiding u exists that contains b,c and meets every other line through u at most once. Indeed, starting with any four-cap, the six lines through pairs of its points have twelve incidences with the nine external points. Every external point lies on at least one of the six lines by the cap bound. Some external point therefore lies on exactly one. Map that point and the two associated cap points to u,b,c by an invertible linear transformation. For existence take representatives of the two cap points scaled so their sum represents the external point and extend to a basis. Do the same for the target triple.

## Covers

Inside a complete four-set the cost is two, attained by opposite pairs. If required to buy every pair on a specified subset of size s, the new cost for s=0,1,2,3,4 is respectively 2,2,2,3,6. Buying a triangle already covers all four triples. Inside a complete three-set the analogous costs at sizes 0 through 3 are 1,1,1,3.

In a cover of H let Y consist of those points whose spokes to v are unpaid. Each pair in Y must be bought. Since each pair belongs to exactly one line, all remaining costs in the lines are independent. Thus the cost is at least

    13 − |Y| + 26 + Σ_L max(0, |L∩Y|−2) ≥ 35.

Indeed deleting at most the sum displayed from Y makes a cap. Equality follows by taking a four-cap. Similarly in H with an ordinary point u deleted the base cost is 9·2+4·1=22, because the four lines at u now carry complete three-sets. The same surcharge estimate works and a four-cap avoiding u exists. Thus the cost is 12−4+22=30.

## Gap computation

At v the link is complete of matching number six. In the residual family of cost 26 every matching can be bought in an optimum, because the demands within a line form a matching and fit in two opposite pairs. Hence g(H,v)=35−26−6=3.

At u in V the link is four disjoint triangles, with v joined to every vertex of the triangles. The matching number is five. Every matching can be extended to one using a pair inside each triangle and one spoke vx. Indeed if the spoke is present, the two points opposite it in that triangle can be matched. Otherwise choose one pair per triangle and use any point left free for x.

Let the chosen pair in the triangle of x be bc. Choose a four-cap Y avoiding u, containing b,c and meeting each other line at u at most once. This excludes x, so the spoke vx is bought. In the four reduced lines use the four prescribed pairs, meeting all demands from Y. Other lines can be covered by two opposite pairs containing their one required pair, if any. Thus the matching can be bought at cost 30, proving g(H,u)=35−30−5=0 for every ordinary point.

Also ν(H)=19. There are at most six members through v and at most one per line. For attainment the following matching spans six distinct lines, so the six v-members can be supplemented by a triple per line avoiding the single marked pair there if necessary. Nonzero coordinate vectors denote projective points.

    001 010     011 100     012 101
    102 110     111 112     120 121

## All pivots at once

Use the additive group of the two-dimensional vector space over the field of 17 elements. Let S consist of (i,i²) for i from 0 through 13, labelling the first point by v and the others by V. On every translate of S put a translated copy of H. Distinct translates meet in at most one point. Indeed the difference of two distinct points of S gives first their parameter difference and then, by division, their parameter sum. This determines both parameters as 2 is invertible.

Every pair therefore occurs in at most one copy's shadow. Thus τ and ν add over copies. The same is true of g at a given point, taking zero for copies missing it. In fact the links used there are vertex-disjoint and the demands in the residual family involve only their own copies. At every point one copy uses the point as v, and thirteen copies use it as an ordinary point. Hence g is always three. Pair multiplicity within each small copy is three for a pair in V and twelve for a spoke.

## Scope

The large family has independent components under shared pairs. Componentwise induction still applies. The small positive-sum family H is connected, with some zero-gap pivots. Its full pair shadow is complete, but its listed triples omit noncollinear triples of V. Neither family treats the version requiring all triangles of a graph. Allowing parts of a pivot's link is also different. In H one can focus on a single line as described separately.

The adjacent checker uses Python's standard library. Run from the campaign root.

    python3 proof/Topology/check_plane.py

## Partial deletion

If M is a nonempty ordinary matching in a link, let R delete just the triples sharing a pair with any member of its associated fan. The test now compares 2|M|+τ(R) to τ(H). The following two assertions distinguish the quantifiers.

At the apex v of H let m=|M| and W the 2m points used by M. The line costs now total 26−m. Indeed a line with one marked pair retains two triples whose unique common side is the opposite pair. A line with two marks retains nothing. Any unpaid spokes still relevant are to points in V∖W. In a line with one mark any demand on such points can be met by the opposite pair. The surcharge formula on unmarked lines therefore gives exactly

    τ(R) = 26−m + 13−2m − α(V∖W),

where α counts caps of maximum size in the indicated subset. The lower bound follows by deleting points of any unpaid set until it is a cap, and equality follows from a maximum cap. Hence the gap at v is m+α(V∖W)−4, strictly positive. For m=1 some four-cap avoids both marked points because a uniformly random image of a fixed cap under invertible linear maps contains fewer than one of those two points in expectation (8/13). For m=2 at least three noncollinear points remain since nine points do not fit on a line. For m=3 any two remaining points suffice, and for m≥4 at least one remains.

At an ordinary u choose any line {u,x,y,z} and take the two members uyz and vux. They use the four line pairs incident to u or equal to yz, together with the two spokes vu,vx. All ten triples on those five points are deleted. No other lines lose a line pair, and the still relevant spokes lead to V∖{u,x}. A set of unpaid points there meets the selected line in at most two points, so applying the cap argument to the other lines yields τ(R)≥24+11−4=31. Equality holds from a four-cap avoiding u,x. Thus this partial test succeeds exactly, at 2·2+31=35. The same partial test succeeds inside one copy of the large family since all other copies keep their entire shadows.
