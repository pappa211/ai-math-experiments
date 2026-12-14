# Covering the common edges of two maximum packings

Suppose G is K₄-free and every maximum packing meets every triangle in at least two graph edges. Let P,Q be maxima of cardinal k, with U the s triangles they have in common. Suppose that for each of the other r=k−s rows on each side, exactly two of its three sides are used by the other packing. The bipartite graph joining these noncommon rows for each shared side is simple and 2-regular, thus consists of alternating even cycles. Each cycle of length 2d contributes 2d common sides and d red and d green rims. Here red denotes P-only, green denotes Q-only, and white denotes unused by both. Put C=E(P)∩E(Q), of size 3s+2r. One can choose P or Q independently on each whole cycle to obtain a maximum.

Every triangle contains an edge of C. If it contains only one, the remaining sides must be a red and a green rim in the same cycle. Otherwise choose orientations avoiding one or both remaining sides, contrary to the hypothesis. If it contains exactly two common edges, the third can be a rim of either color or white. In particular white never occurs together with a rim or another white.

## A covering problem on components

Use one Boolean variable per cycle and a special true variable for U. A true cycle exposes all 4d of its edges to a random cut. A false cycle instead buys every one of its 2d common sides and buys no rim. The two choices have equal expected cost. Expose the 3s U edges as well. Take one global uniform bipartition of the graph vertices, buying every exposed edge not crossing it. The baseline expected cost is 2r+3s/2.

Identify each common edge with its variable and each rim with the variable of its cycle. The sufficient clauses for no other payments are as follows.

* A triangle on one common edge i and two rims from j imposes i→j.
* A triangle on two common edges i,j and a rim from l imposes i∧j→l.
* A triangle on two common edges i,j and a white edge imposes i∧j→false.

Indeed a false common side is bought outright, and a triangle with only exposed edges is hit by the cut. These clauses capture feasibility of ensuring every remaining triangle has all three sides exposed. One can compute the least forward closure from U and check whether false is forced.

When some clauses fail, a violated first clause can be paid at one unit by buying its exposed common side when it crosses, an expected extra cost of one half. A common side can be paid once for a whole family of such failures. A violated second or third clause has two exposed sides and can be paid in groups as in [the discounted estimate](colors.md). A group sharing a particular graph edge of the same role throughout costs 1−2⁻ᵐ units for m triangles. Singleton payment costs one half unit. Thus s+1 units suffice as an upper bound on the total price of violated clauses. The expected cover cost is then at most 2k+1/2 and some integer outcome costs at most 2k. Setting every cycle true leaves only the white pairs. Setting every cycle false leaves only clauses whose premises are all in U.

A further variant exposes the edges individually. Choose X⊆C of common sides to expose and Y⊆E(G)∖C of external edges to expose, buying all of C∖X outright. For a triangle with one common edge x and two other sides a,b require x∈X to imply a,b∈Y. For one with two common sides x,y require x,y∈X to imply the third side is in Y unless also common. If all implications hold, the cost is at most |C|−ceil((|X|−|Y|)/2), so |X|−|Y|≥2s−1 suffices. Pricing failures by the same method is possible with the corresponding adjustment. This version can benefit from exposing a proper segment of a component.

In the all-true version one can force a prescribed vertex-disjoint union of stars or double stars of white edges to cross. Independently flip the signs on each component of this forest, including isolated graph vertices. Within a component, any two distinct vertices in the same class lie at white distance two, so cannot be adjacent in G. Consequently all internal nonwhite edges cross, and all external nonwhite edges cross with probability one half. This preserves the baseline bound and removes those white constraints, but the independent-tip discounts require rechecking after such a coupling.

## Interlacing of requests

Call a triangle using one U edge and two rims a request. Its two rims are opposite colors within a single cycle. They cannot be in adjacent rows. Indeed the two adjacent rows form a diamond including both rims. If the rims are disjoint they cannot be a request, while if they meet their other endpoints are its nonadjacent tips.

**Claim.** Two requests on different sides of the same U owner within the same alternating cycle must have their four rim positions alternate in color around the cycle.

Write the owner as pab and the requests as pau and pbv. The third vertices u,v are distinct by the forbidden four-clique. Edges av and bu are absent for the same reason. In particular the four rims are distinct.

If they do not alternate, there are two red and then two green positions in cyclic order. Choose d−1 cycle rows avoiding these four positions and pairwise nonconsecutive. Indeed, if the four cyclic gaps between specified positions have lengths tᵢ in steps of the cycle, the interiors have independent sets of sizes floor(tᵢ/2). Exactly two lengths are odd, giving the required sum. Keep every other component in its initial orientation and replace the U owner by both requests. This gives a maximum.

There are d+1 unchosen cycle rows. Their neighboring chosen rows supply exactly 2d−2 incidences on common sides, and the requests supply four more on rims. Every unchosen row requires two incidences, so all have exactly two. Each of the four specified rows therefore has exactly one unchosen neighbor, and every other unchosen row has none. The four form two neighboring pairs of rows, each pair across the original two requests because no request joins consecutive rows.

A pair of neighboring rows must form a diamond whose spine is a common side. If pu pairs pv, then au pairs bv, giving disjoint rims of a diamond on a,b,u,v. This is impossible since av and bu are both absent. The other possibility pairs pu with bv, giving a diamond on p,u,b,v. Edge bu is absent so the spine must be pv, itself a rim rather than a common side. This too is impossible, proving the claim.

For any set of requested rim positions on a cycle, the exact number of lost rows needed to avoid them is half the number of cyclic color changes in the list of specified positions. The same gap formula proves this whenever the set is nonempty, and the empty case has cost zero. This counts only availability of cycle rows, not disjointness among any incoming triangles. Neither the price of a general set of violated clauses nor the unrestricted conjecture is resolved here.
