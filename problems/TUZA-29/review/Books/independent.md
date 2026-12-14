# Independent argument for the books statement

Written before reading the submitted proof. All graphs below are ordinary finite simple graphs. A book has an edge called its spine, two endpoints called its centers, and one tip per page. A page consists of the spine and the two edges joining its tip to the centers. The components are taken under transitive edge-sharing of triangles of F. Their supports (unions of the edges of their triangles) are disjoint, though they can share vertices.

Let H be the set of all sides of the packing X, F = G − H, m = |X|, k the number of K4 components, and b the number of books, each having ≥2 pages. Suppose some minimum cover of G contains H and ν(G) = m + ν(F).

Both packing and covering in F decompose by components. A K4 contributes one to ν and two to τ, and a book contributes one to each. Unsupported edges belong to no triangle of F and are never needed in a packing or a minimum cover there. Thus ν(F) = k+b, τ(F) = 2k+b, and τ(G) = 3m + τ(F) by the minimum-cover premise. In particular H plus all book spines plus any opposite pair of edges in each K4 is a minimum cover C of G.

Fix abc ∈ X. For each side ab let W(ab) be all vertices p with ap,bp ∈ F, neither edge a book spine. We allow any K4 edges here. The set is nonempty, since removing ab from C uncovers a triangle meeting C only in ab. Every witness is outside {a,b,c}. A useful consequence of minimum cardinality is that one cannot replace ab,ac by a single edge meeting every witness triangle for both sides. With bc still selected there is no issue of two restored sides making a new uncovered triangle, since the only triangle with both sides ab,ac is abc.

The packing premise forbids the following configuration. Choose distinct p ∈ W(ab), q ∈ W(ac). If every component of F has a triangle disjoint in edges from the four edges ap,bp,aq,cq, choose one such triangle per component. These triangles, abp and acq, and X with abc omitted would form a packing of size ν(F) + m + 1. The two witness triangles are disjoint in edges because p ≠ q. Unsupported edges place no constraint on these choices. In any K4 there is at most one vertex of abc since its sides are absent from F, so all demands inside that K4 are incident to a single vertex and the opposite face is available. In a book avoidance is possible exactly when some page has neither of its two nonspine edges demanded, since none of the demands is a spine.

## A triangle with no side joining two tips

First suppose that no book has two of {a,b,c} among its tips. Each book then contains at most one of those three vertices in its support, since any center is adjacent to every other vertex of that support. Consequently each book contains at most two of ap,bp,aq,cq. If both occur, they must be ap and aq. When a is a tip these demands use only one page, even if p and q are the two centers. At least one page remains. When a is a center, these two edges can exhaust the pages only in a two-page book with tips p,q. Therefore for every p ∈ W(ab), q ∈ W(ac) we have p = q or p,q are the tips of a two-page book centered at a.

For fixed a the pairs of tips of two-page books centered at a are disjoint. Otherwise the edge from a to a common tip would be in both supports. They and the remaining singleton vertices partition the potential witnesses. Nonemptiness of both witness sets and the preceding conclusion imply that their union lies in one class. If the union is a singleton {p}, replace ab and ac by ap in C, a contradiction. Otherwise it consists of the two tips p,q of a two-page book with spine aa′.

In this last case delete ab,ac and aa′ from C and add ap,aq. Each triangle of F containing aa′ is a page of this book and is covered by an added edge. Any triangle newly uncovered using ab must have third vertex a′, because every other witness with both remaining legs in F and outside the retained spines lies in W(ab) and is hit by the added edges. But choose t ∈ W(ab) ⊆ {p,q}. If a′b ∈ F then a′bt is a triangle of F sharing a′t with the book. It does not contain a, hence is not a page, a contradiction. Here b differs from a′ since ab is absent in F. The same reasoning applies to ac, and bc is retained. This would save one edge, which is impossible. This proves that every triangle of X has a side joining two tips of some book.

## How many packed triangles one book can account for

If two tips of any two-page book form a side of abc, assign abc to such a book. Its two tips determine a fixed side, so no other member of X can use this book.

Otherwise, take a book B of s ≥ 3 pages with a,b as tips, relabeling abc if necessary. Both centers belong to W(ab), since all spoke edges of B lie in its support alone. Take q ∈ W(ac) and a center p of B different from q. The demands ap,bp lie in B. Every other book sees at most aq,cq. If both lie in the same other book, then a,c must be tips because they are nonadjacent in F. That book has ≥3 pages by the case assumption, so a page remains available. With only one demand a book always has a free page. K4s and unsupported edges cause no obstruction, as above. Thus B itself must have all its pages demanded.

The first two demands use pages a and b. If aq is in B it uses page a. Since c is not adjacent in F to a, c cannot be a center of B. Hence cq can lie in B only if c is a tip of B and q a center. Exhaustion requires exactly three pages with tips a,b,c. Assign abc to B. This too is unique to abc. Thus m ≤ b and τ(G) = 3m + 2k + b ≤ 2(m+k+b) = 2ν(G).

The argument treats all unsupported edges as possible witness legs. It requires no special intersection pattern of different supports beyond edge disjointness. A book with more than three pages never needs to be assigned. In fact m is at most the number of two- and three-page books. The replacement argument also shows that for each abc not assigned to a two-page book, the three-page book assigned to it supplies all three tip pairs.

