# Split star, unsplit cost, and the flag question

TUZA-29 working note, 14 December 2026. Not a resolution.

The private-witness idea in opening.md repeats a refuted claim, see proof/FreshLattice/initial.md. Here is a variant of proof/FreshLattice/star.md.

## The prescribed-order version fails

Take a four-clique on a,b,c,d ordered in that order. Retain all four faces. Join x to these four, but for the moment allow just the four pages on cross-edges of {a,b} against {c,d}. Split the spoke resources into a left and right copy as in that note. A page on uv with u<v uses the left copy of xu, the right copy of xv and the physical uv. Covering the four old faces costs at least two, and the only two-purchases are opposite-edge pairs. Each such purchase leaves two cross-edges forming a two-matching. Hence the least split cost on the eight rows is four, since buying three old edges cannot cover the four pages and four purchases clearly suffice. The largest packing weight with old faces worth two and split pages one is three. A face uses two cross-edges and the other two cross-edges meet. Without a face one can take at most two pages.

For an ordinary graph counterexample at a prescribed pivot and order use the five-clique on x,a,b,c,d and add vertices y,z with just the additional edges xy,yb,xz,zc. Use order y<a<b<c<d<z. The two new pages use disjoint resources not present in those eight rows except for their underlying physical spokes whose split copies differ. Thus two further purchases are necessary, and buying the right copy of xb and left copy of xc pays also the remaining pages on ab and cd. The split cost is six. Of the four pages outside the eight rows at most two can pack, as the pages on yb and ab share one copy and the pages on cd and cz another. The largest packing weight is five, by adding yb and cz to the three-weight packing. The ordinary cover number is four by buying all three edges on xbc and the edge ad, with the lower bound already forced by the five-clique (each edge meets only three of its ten faces). This example does not test the best choice of order.

## The weaker ordered bound and a sufficient flag condition

Write R=G−x, J=R[N_G(x)] and
    b_x(G) = max over P,F of 2|P|+|E(F)|,
where P is an edge-disjoint triangle packing of R and F is a linear forest on V(J) whose edges are in J−E(P). Singletons are allowed. On each path, at least half the edges are an ordinary matching. Appending x to these matching edges and keeping P proves b_x(G)≤2ν(G). Conversely a forest F can be realized as a matching on split spokes by ordering its paths consistently. Using ordinary cost τ on the left permits an order optimized separately. 

Proposed flag condition. Assume τ(H)=b_x(H) and τ(K)≤b_x(K) on every edge-subgraph K of H retaining x. If xw is absent and xv,wv are edges, seek an optimum P,F avoiding wv with degree at most one at v in F.

This condition for all H implies Tuza. If τ(G)>b_x(G) in a graph with at least one edge at x, choose such a graph with the fewest edges. A proper subgraph K with x isolated could otherwise be a smaller strict failure of τ≤2ν, so take a global minimum over all marked graphs including isolated marks, then move an isolated mark to a supported vertex if needed. Indeed b_x≤2ν and is exactly 2ν at an isolated mark. No unsupported edge is needed. Now delete a spoke xw of some triangle xwv. In the resulting H, τ(G)−1≤τ(H)≤b_x(H)≤b_x(G)<τ(G), so H has equality with the hereditary hypothesis. The flag condition lets one append wv to the linear forest at v as w was not previously in the link. This contradicts b_x(H)=b_x(G).
