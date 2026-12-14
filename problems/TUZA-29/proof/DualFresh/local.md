# Local hypotheses for the bipartite cover proof

Private corollary of [pseudoforest.md](pseudoforest.md). These reductions concern K4-free graphs, but need no global exclusion of singleton vertices among the tips, or single endpoint restriction on all demanded wings.

Use the p singleton and q diamond blocks there. Pay the q spines, all three edges in each of r discarded singletons, and an arbitrary set A of further edges outside the singleton blocks. Let H be the graph on the remaining singleton owners in which adjacency means sharing a graph vertex. Write N[S] for a closed neighborhood of H.

For each remaining owner supply one of two kinds of data.

* Ordinary. Buy one base and specify one witness contact on that side, which need not be unpaid.
* Fixed. Buy two sides and specify one witness contact on each of them. Their two tips determine a diamond as in pseudoforest.md by the following direct observation. The tips differ, and these contacts are edge-disjoint. They must demand opposite pages or they could replace their common owner together. Their shared singleton endpoint is thus a spindle and both legs there are wings. This uses just the fact that a singleton and a diamond cannot share two vertices.

All contacts must now be paid. In any triangle still unpaid and using exactly two remaining singleton sides call the third edge an outer edge. It might be a wing. Make the following checks in each N[S].

1. The tips of the specified witnesses there lie outside the union of the singleton vertices in that neighborhood.
2. For two specified witnesses on distinct owners there, opposite wing demands in a diamond, if any, use the same spindle endpoint and that endpoint lies on both specified contact sides.
3. List the outer edges of all unpaid triangles whose two owners are in that neighborhood. No such edge demands the opposite page to any specified witness in that neighborhood, and no two distinct listed edges demand opposite pages of one diamond.

These conditions imply
\[
  \tau(G)\le q+3r+|A|+2(p-r)= 2k-q+r+|A|.
\]
In particular r+|A|≤q suffices. Tests on a smaller subset of all the original contacts may suffice because only the specified witnesses are used in the packing exchanges.

Indeed no triangle avoiding the spines can miss all singletons, by the same avoiding-page argument. In the single-triangle replacement of pseudoforest.md all involved owners lie in one closed neighborhood, since each touches all others. In the two-triangle replacement every involved owner lies in N[S], including all additional closing-edge owners. Each inserted unpaid triangle has all its vertices in the corresponding union of singleton vertices. Condition 1 thus prevents witness legs from being inserted as edges of these triangles. It also ensures that common witness legs occur at a common endpoint of the two selected contact sides. Condition 2 restricts opposite demands to that same type of common endpoint. Condition 3 suffices for orienting every diamond after simultaneous use of the outer edges and the chosen compatible witnesses. These are exactly the uses of the contact-tip and same-end assumptions in pseudoforest.md. The proof of the marked-spoke claim and the purchases now apply unchanged. When the alternating-tip argument is needed the three witness tips are actual diamond tips since their conflicts require opposite wings, even for ordinary contacts allowed initially to have no wing.

## A distance criterion

Suppose all contact tips used as witnesses are diamond tips outside all remaining singletons, and no diamond tip belongs to a remaining singleton. Then 1 and 3 hold. For 2, make the graph W consisting of all remaining singleton edges. It is enough that in any diamond whose specified witnesses use opposite wings at different spine endpoints, these endpoints have distance at least four in W, with infinity allowed. In fact in any N[S], each vertex belongs to S or has distance one in W to a vertex of S, and any two vertices of S are adjacent. Thus a pair of such opposite wings there would put the two spindle endpoints at distance at most three. The same-end condition of pseudoforest.md is therefore only one sufficient special case. In applying its consequences it suffices for the distance condition to hold on all contact demands, subject to the following adjustment to the number of purchases. To see the point about h purchases, if a diamond comes from two contact sides, their opposite wings meet at one spindle, and conflicting pairs at the other spindle with distant demands could in principle require another purchase. For that reason in the distance version count one purchase per actual marked spindle of a diamond, with both spindle endpoints counted if both are used by pairs of contact sides. The quoted unconditional h count applies directly only when every such diamond has just one marked spindle. With no three-sided singletons this proviso is absent.
