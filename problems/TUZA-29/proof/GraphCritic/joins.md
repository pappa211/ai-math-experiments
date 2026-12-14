# Balanced complete bipartite joins with arbitrary internal edges

Let R have a partition into A,B with |A|=k and |B|=ℓ∈{k,k+1} and all cross edges present. Internal edges on either side can be arbitrary. Let C be the set of internal edges. It is a minimum triangle cover by Mantel. We prove the variant B′ from results.md for this C and J=R−C. The entire graph argument works simultaneously for every deletion of internal edges.

## Rook design

View a cross edge as a cell (x,y), x∈A and y∈B. We construct a spanning linear forest on the kℓ cells. Its vertical links between cells of a common column use each unordered pair of rows exactly once. Its horizontal links use each unordered pair of columns exactly once. Finally one endpoint per path, including the sole cell of each isolated path, can be marked such that the marked cells themselves form a linear forest in the complete bipartite graph A,B. There are k marks because the number of paths is kℓ−binom(k,2)−binom(ℓ,2)=k.

Given W, put p=min(|A∩W|,|B∩W|)=vc(J[W]). Choose p of the marks. At most p rows and p columns occur, so relabel the rows and columns so that these marks belong to J[W]. Each link corresponds to the triangle with the two cross edges linked and the internal edge indicating the row pair or column pair. Remove links with missing internal edges. The corresponding triangles induce a forest since their adjacency graph is the line graph of the remaining linear forest on cells and each internal edge occurs only once. There are exactly |C| triangles. Every original path uses its single mark at most once, so no triangle component uses two of the p marks. This proves B′.

Empty and singleton grids are immediate. At k=2,ℓ=3 the four links can be taken as (0,0)–(0,1)–(0,2)–(1,2)–(1,0) with isolated (1,1), marking (0,0),(1,1). At k=2,ℓ=2 take (0,0)–(0,1)–(1,1) with isolated (1,0), marking (0,0),(1,0).

## Odd square and rectangle

For m odd use rows and columns in Z/mZ. Write β=1/2 modulo m. The involutions V(x,y)=(2y−x,y) and H(x,y)=(x,2x−y−2) give vertical and horizontal links, omitting fixed points. The unique midpoint ensures the required pair counts. Under H after V, the difference δ=x−y increases by two. Hence there is no cycle, since an alternating cycle would reach δ=0, a vertical fixed point. There are m paths. The quantity y+βδ² stays constant on each, and takes each value at exactly one vertical endpoint (i,i). Thus path i joins (i,i) to the horizontal endpoint (i+β,i+β−1). Marking the diagonal suffices.

For m×(m+1), append a column ∞ joining each horizontal endpoint to the new cell in its row. This accounts for all new pairs of columns and leaves the diagonal marks in place.

## Even square

Set k=m+1 with m=2t+1 odd, t≥1. Start with the preceding m×(m+1) design and add row ∞, joining (∞,i) to (i,i) for every finite i. The corner (∞,∞) is isolated. Write j_r=4r−2, i_r=4r modulo m for r=1,…,t. These pairs partition all nonzero indices because 2 is a unit. For every pair relocate the horizontal link (i_r,i_r)–(i_r,j_r) to (∞,i_r)–(∞,j_r). Before removal, that link's relocation first joins old paths i_r and j_r by their new ∞-row endpoints, then splits this joined path at the old link. Mark the two old cut ends (i_r,i_r),(i_r,j_r). Also mark (∞,0) and (∞,∞). The marks form vertex-disjoint paths of two edges on A,B. Each column has one mark.

## Even rectangle

Starting from the even square add column *. For every row having two marks join both marks to its new cell in *. This accounts for all new column pairs. It rejoins each of the split paths of the square, and joins the remaining path of index 0 to the former isolated corner. The resulting components are as follows.

* For 1≤r≤t there is a path from (j_r+β,∞) through path j_r in reverse and path i_r forward to (i_r+β,∞). Here forward means from the diagonal to the horizontal end in the original odd square. The first horizontal link on i_r is replaced by a detour through column *.
* One path runs from (∞,∞) through path 0 forward to (β,∞).
* The unused cells of * are isolated, with rows 2,6,…,4t−2,0, namely the j_r followed by 0.

Add the following vertical links provisionally, before relocating the old ones.

1. In column ∞ join rows 4r−4+β and 4r−2+β for 1≤r≤t. This concatenates the nontrivial paths into one long path oriented from (∞,∞) to (4t+β,∞).
2. In column * join rows 4r−2 and 4r+2 for 1≤r≤t. These links concatenate all the isolates into one path since 4t+2=0.

To restore the row-pair counts, remove the old link for each such pair at its finite midpoint. The two classes of pairs have differences 2 and 4, distinct up to sign for m≥5, and within classes there are no repeats. For m=3 the pairs are {2,1} and {2,0}, also distinct. The removed links lie on the long path, so acyclicity is retained. All old links have the indicated midpoint from the odd square.

Mark (0,*) on the newly concatenated path of isolates. On the long path choose either the first cell of every resulting segment (rule F) or the last of every segment (rule L). The table describes the marks before reducing all finite entries modulo m.

| Source | Rule F | Rule L |
|---|---|---|
| End of long path | (∞,∞) | (4t+β,∞) |
| r-th cut for column ∞, y=4r−3+β | (y−1,y) | (y+1,y) |
| r-th cut for column *, y=4r, 1≤r<t | (y+2,y) | (y−2,y) |
| Final cut for column *, y=4t=−2 | (−4,−2) | (0,−2) |

To see the table, a cut for column ∞ occurs on path j_r at the vertical link incident to its horizontal endpoint, by the invariant y+βδ² and δ=±1. The path is traversed in reverse, so the head is (y−1,y). A cut for column * occurs at δ=±2 on the first vertical link traversed after leaving the diagonal in the original forward direction. It lies on path 4r+2, which is j_{r+1} in reverse if r<t, or 0 forward if r=t. These descriptions also follow directly from H and V.

Choose F for t=1 and t≡2,3 mod 4. Choose L for t≥4 and t≡0,1 mod 4. We verify that the marks have maximum degree two and no cycles as bipartite edges.

For F, the ∞-cut marks are a matching. The *-cut marks have distinct columns and distinct rows except that the last row −4 occurs twice if t>1. No ∞-cut mark has row −4. Such a mark would have 4r=−β mod m, requiring 4r=t or 3t+1 in the indicated range, impossible for t≡2,3 mod 4. For t=1 this special row does not repeat. The extra mark (0,*) is safe since no *-cut mark has row 0. The corner mark is isolated.

For L, the ∞-cut marks are a matching, and so are the *-cut marks. No ∞-cut mark has row 0. Such a mark would require 4r=1−t mod m and thus 4r=t+2 or 3t+3, impossible for t≡0,1 mod 4. Also 4t+β=t−1 modulo m is nonzero and absent from the ∞-cut rows since 4r−2=4t mod m implies r=0 mod m. The two extra marks therefore preserve maximum degree two.

The two extra marks at columns ∞,* lie on no cycle. Neither can the final *-cut mark lie on a cycle. Under L its row 0 has no ∞-cut incidence, so this follows after ignoring (0,*). Under F a cycle containing the final *-cut would need an ∞-cut mark in its column −2, leading to row −3. The next *-cut mark would have to be in column −5. To continue the cycle, the ∞-cut mark there would lead to row −6 and then to a *-cut mark in column −8. This last column is impossible for m≥5. It cannot equal −2, and 4r=−8 mod m with 1≤r<t would require 4r=2t−7 or 4t−6, neither divisible by four. In fact further candidates starting at 6t−5 already exceed 4t−4 for t≥2. At m=3 the table gives no cycle directly.

Any remaining cycle alternates between two matchings. Going by one ∞-cut edge and one *-cut edge translates the column index by 3 or −3. Such a cycle requires a full orbit of translation by 3 among the ∞-cut columns. Those columns are an interval of t consecutive terms with step four in Z/mZ. After dividing by four this is a proper interval, with a complement of t+1≥2 consecutive residues, which cannot miss a whole orbit when gcd(3,m)=1. If gcd(3,m)=3 and m≥9, its complement contains at least three consecutive residues and therefore meets every orbit. At m=3 the only *-cut was already removed. This proves the construction.

## A strictness consequence

The designs with k≥2 can supply k linear marks with a repeated row. In an odd design replace a diagonal mark by the other end of that same path. Its new row equals the row of a retained diagonal mark, and the other marks were a matching, so no cycle or degree three is created. In an even square this is built in. In the even rectangle with k≥4, if the chosen marks already repeat a row there is nothing to do. Otherwise the k rows all occur once. Replace (0,*) by (2,*), the other end of that path. Since no other mark touches *, this creates no cycle and no degree above two. In the 2×3 design take (1,0),(1,1).

Consequently, for a balanced join G, if a largest bank has a vertex v with internal degree d strictly between zero and that bank's order minus one, then a(G)≥τ(G)+1. Delete v to leave a balanced join with the reduced bank taken as the k rows. The hypothesis gives 1≤d<k. Pick d+1 marks including two in one row and place them on the d neighboring rows of v, using at most d+1 columns. The forest in G−v from the construction has order τ(G)−d. Append the d+1 triangles through v on the marked cross edges. They induce disjoint paths, with each old component attached at most once. Thus strictness follows. No claim is made here for the remaining cases.
