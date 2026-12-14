# Buying a whole path of private-base triangles

Private ordinary proof, 14 December 2026 UTC. Graphs only. This is conditional on the graph induction setup below.

For a finite simple graph G let τ denote its triangle edge cover number. Let a denote the largest number of graph triangles inducing a forest in the graph where two triangles are adjacent when they share an edge. Suppose G has τ(G)=a(G)=t, every edge is avoidable by some maximum forest, and every proper graph obtained by edge deletion satisfies τ≤a, with equality possible only for a union of triangle blocks K3, K4 and K5 plus edges outside triangles. Here distinct blocks have disjoint edge sets and every triangle belongs to a block. In these blocks any single edge can be purchased in an optimum and any single edge has load at most one in some maximum forest. For K3 this uses its only row. For K4 take opposite purchases or a pair of faces omitting a specified edge. For K5 take a balanced two-part partition or the forest 012,013,024,234 (its missing edge is 14) and relabel.

Call an edge private if it belongs to exactly one triangle. Define a graph on the remaining supported edges of G by joining e and f if they are in a triangle together with a private third edge g. In fact if abc is any triangle with private side g, its other two sides each lie in at least three triangles. Choose a maximum forest avoiding one of those two other sides. It misses g too, so the triangle must have two neighbors in that forest through the remaining side, else it could be added. Interchange the two sides to conclude.

**Claim.** For every nonempty simple path of joins with marks S={e₀,…,eₖ}, k≥1, there is an optimum cover of G buying every mark in S at once. Equivalently τ(G−S)=t−k−1.

Write Pᵢ for the triangle on eᵢ₋₁,eᵢ, with private side gᵢ. These triangles induce a path. Their private edges are distinct and unused in every triangle of R=G−S. Adjoining all k triangles to any maximum forest of R gives a(R)≤t−k.

Assume the conclusion fails. Then τ(R)≥t−k, so R is tight with rank t−k and has the indicated block structure. There is no triangle using exactly one mark that is an endpoint of the path. Indeed its other two sides cannot belong to one R block, since that block would contain the missing mark. Both may therefore be exposed at load at most one in different R components (an unsupported side needs nothing). Adjoin the path and this extra triangle. The latter touches only the path endpoint there, with all other contacts in distinct old components. The resulting induced forest has t+1 rows. This argument already rules out k=1, since every endpoint has at least three triangles and just one can use the other mark.

For k≥2, every triangle meeting an endpoint meets some other mark. If the two endpoints have no common triangle with third side outside S, then S without the two endpoints covers every triangle outside R. The price t−k+k−1 is too small. So there is a triangle Q on e₀ and eₖ with third edge h outside S. It is unique because two edges determine a triangle. The edge h is unsupported in R, since otherwise buy it in an R optimum at the same price. It is not a private gᵢ since Q is not a path row.

The k+1 triangles P₁,…,Pₖ,Q form an induced cycle and have no contact with R. Every triangle outside R uses at least two labels in L=S∪{h}. In fact if one uses only eᵢ in L, delete one of the two cycle triangles carrying eᵢ. The remaining triangles form a path of length k in rows. The new triangle meets just one endpoint there. As before its other legs can be exposed in distinct R components since they cannot belong to a common block missing eᵢ. Appending this path and the new triangle again gives t+1 rows.

Now put adjacency on L by membership in any common triangle. Three independent labels would give a cover consisting of all other k−1 labels and an optimum of R, again too cheap. But the interior mark e₁ has neighbors e₀ and e₂ and another neighbor f, since it is in at least three triangles and every triangle outside R uses two or more labels in L. These three neighbors are independent. Indeed, for any pair joined by a private-base triangle, no third label is adjacent to both. Three pairwise incident graph edges would either comprise the same triangle (its private side is not a label) or form a star. In the latter case pairwise triangle adjacency requires all three leaf edges, so the private base would be in two triangles of a K4. Apply this to e₀,e₁ and to e₁,e₂. This proves the claim.

In particular each mark on such a path has an incident triangle containing no other mark. Otherwise it would be redundant in the optimum just obtained.

## Vertex-link variant

Assume also a(G−x)≥τ(G−x)+1 for a chosen vertex x, let d be its degree, let L=G[N(x)] and let L₀ be the graph on the same neighbors using just the private edges of G. If p is the least number of vertex-disjoint paths partitioning L₀, including singleton paths, then

    p ≥ α(L)+1.

Indeed a path partition contributes d−p triangles through x free of contacts with a maximum forest of G−x. The opposite cover bound uses a minimum vertex cover of L, buying its x spokes, for τ(G)≤τ(G−x)+d−α(L). The inequality follows. This continues to work if L₀ is enlarged by edges unused by a fixed maximum forest of G−x and by at most one edge of load one per tree of that forest, since the extra contacts can create no cycle. If L₀ has an edge, L cannot be complete unless d=2. The latter case contradicts the initial three-triangle condition on the other sides. Thus then p≥3.

## Exact residual and contact constraints

In the path claim above with k≥1 the rank and cost are exactly

    a(R)=t−k,      τ(R)=t−k−1.

The earlier draft inferred the lower rank was impossible from adjoining one endpoint page. That only yields t rows. The proof below handles the need for two additions.

Assume a shortest exception. By the rank upper bound and the cost formula, R is tight of rank t−k−1. Denote the endpoint marks by e and f. Call an endpoint page exclusive if it contains that endpoint and no other member of S.

Restore only e to R. The graph obtained has cost t−k and rank t−k+1 by the shorter path assertion deleting the other k marks. For k=1, this uses single-side avoidance and the fact that f can be bought in an optimum by the path purchase formula. Thus e has at least two exclusive pages. The same holds for f.

Some exclusive e-page is bare, meaning neither other side occurs in a triangle in R. Otherwise all exclusive e-pages can be covered in an optimum of R. Indeed, no two other sides from these pages lie in a common R block. A common block for one page would contain e. A common block for pages uvx,uvy on e=uv would contain xy. Then uxy and vxy would be triangles of R, sharing xy, so one R block would contain u,v, again impossible. One can thus buy one leg per page in different blocks. This would contradict the cost after restoring e alone. The argument at f is identical.

Fix a bare exclusive e-page E. Every exclusive f-page must share a side with E. Otherwise append both pages to the original path, and expose any R contacts of the f-page in distinct R blocks. This gives t+1. Write E=abx with e=ab. Two distinct f-pages must use ax and bx, one apiece, since distinct f-pages cannot share another side. There can be only two. The pair f is none of ab,ax,bx as E is exclusive. To meet both ax and bx it must therefore be xd for some d outside E. The f-pages are axd,bxd. By symmetry the two exclusive e-pages are abx,abd. In particular e and f are disjoint, k≥2, and the four faces on a,b,x,d occur. All four cross sides ax,ad,bx,bd are outside S by exclusivity. None is supported in R, since otherwise buying it there and buying its opposite separately would cover all four faces. Together with just the k−1 interior marks and an optimum of R this costs t−1. All endpoint pages that are not exclusive do use an interior mark, as e,f are disjoint.

Now an interior mark can have no exclusive page W either. Such a W has at most one of the four cross sides, since two would put it among the four faces just identified. Choose one exclusive page at each endpoint so that both avoid that possible cross side. This is possible by taking the two faces sharing its opposite. These two pages and the k path rows give an induced cycle disjoint from all R triangles in side support. Delete one of the two path rows incident with the interior mark in W. Then W joins at the exposed endpoint, avoiding all other cycle contacts. Its other two sides may be exposed in distinct R blocks as before. This gives t+1.

Consequently every triangle outside R except for the four faces has at least two labels in S. As in the path proof any interior mark has three pairwise independent neighbors in S, using its two private path neighbors and one label in any third incident row. Buy the k−2 other labels, two opposite sides on the four-set, and a minimum R cover. This costs t−1, the final contradiction.

In particular every private path occurs as a separate component in some maximum forest, by appending it to an R maximum. Every exclusive endpoint page has at least two contacts in one component of every maximum R forest. Otherwise it could be appended to that same construction. Also when restoring only one endpoint of S, every maximum of that restoration uses the endpoint twice. Indeed it has order t−k+1 and could be joined by the k path rows if its contact at the restored endpoint were at most one.

## Local expansion

At a vertex c let a be a neighbor and take Y to be any nonempty subset of its neighbors y in the link L=G[N(c)] for which ay is a private base. Then Y is independent in L. Moreover

    |N_L(Y) minus {a}| ≥ |Y|+1.

A maximum forest avoiding ca uses cy twice for each y in Y, by the opening observation. Its rows at c give a linear forest in the link avoiding a. The 2|Y| distinct link edges incident with Y there form a forest on Y and its used neighbors, which gives the inequality. No used neighbor of Y is adjacent to a in L by privacy of ay. Thus in particular d_L(a)+|Y|+2 ≤ d_G(c).
