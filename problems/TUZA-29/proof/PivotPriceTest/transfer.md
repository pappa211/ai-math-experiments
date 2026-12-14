# A matching and an apex

TUZA-29 working note. The proposed unrestricted inequalities are open. The deductions below are ordinary arguments pending independent review.

Let F be a finite simple graph, M an ordinary matching in F, and U a set of vertices disjoint from the endpoints of M. With x new, put

    R = F−M,   H = F[U],   K = R+xU,   G = F+xU.

The notation +xU adds the edges from x to the vertices in U.

## Three sufficient bounds

* For νF=νR=h and every edge of H compulsory in R, ask for τG≤2h. Compulsory means present in every maximum triangle packing.
* For νF=νR=h ask instead for τG≤2νK.
* Without assumptions on the ranks ask for τG≤2(νF+νK−νR).

The third implies the second, and the second gives ordinary Tuza by taking M empty. The first implies the second. Indeed take a largest matching L in H such that ν(R−L)=h. The pair with M enlarged by L and U reduced by V(L) obeys the first set of hypotheses. Every remaining induced edge is compulsory, since otherwise L could be enlarged. Pay for the 2|L| missing spokes, and use νK≥h+|L| by appending the apex triangles on L. The second also implies the first in the case where deletion of any matching L in H lowers νR by |L|, since this is equivalent to νK=νR.

## One full-cost case of the first bound

Suppose some minimum C of R satisfies b(H−C)=h, with b ordinary vertex cover. Choose any maximum packing P of R. The hypotheses of [the full-cost lemma](full.md) apply. Each packed triangle touches H, so an outside triangle in R meeting just one packed member must preserve its unique H edge by a one-for-one swap. The lemma produces an h-cover of R consisting of one edge of each packed triangle, buying the base whenever the triangle has exactly two vertices in U. Let a count the fully internal packed triangles and b count the ones with two vertices in U. Then a+b=h.

Every triangle using an M edge meets P, since νF=h. It has at most one vertex in U, so it meets a packed leg of a triangle counted by b. Its M edge must contain the exterior tip of that triangle. Thus at most b edges of M belong to triangles. Buy all those edges. The residual graph in H lies in a two-edge star per internal packed triangle, coverable with at most a additional spokes. The total is h+b+a=2h.

## Descent for the third bound

Suppose it fails. Minimize first |E(G)|, then |M|. Write r=νR, p=νK, n=νF, and q=n+p−r.

1. Every H edge uv is compulsory in R. Otherwise put uv into M and remove u,v from U. The ranks n,r are unchanged. The rank p drops by at least one since xuv can be appended. Two spokes restore G, impossible.
2. For every m in M one has ν(R+m)=r and ν(K+m)=p+1. Indeed shrinking the matching by m must strictly increase q.
3. If Z consists of one or two graph edges of G, let d_X(Z)=νX−ν(X−Z), ignoring unavailable edges. Then

       d_F(Z)+d_K(Z) ≤ d_R(Z).

   Indeed remove the edges of Z, removing them from M and the appropriate vertices from U for deleted spokes. Restoring Z costs at most two, so the new value of q cannot have decreased. This transfers simultaneous avoidance of any pair in R to both F and K. In particular any two M edges can be avoided in F and any two apex spokes can be avoided in K.
4. For a triangle T in a maximum packing of R, deleting its three edges lowers r by exactly one, and lowers n,p by at least one each. Thus q drops by at least one. Restoring T costs at most three, forcing τG=2q+1 and τ(G−E(T))=2q−2. All three ranks drop by exactly one. In particular some minimum of G buys T in full.
5. Combining 3 and 4, for each side of any such T there is a replacement page on this side in a maximum of F or a maximum of K, avoiding the other two sides. Indeed deleting the other two sides lowers r by at most one, so at least one of the two other ranks is unchanged. A maximum in that graph avoiding both sides must use the remaining side by 4.

For any nonempty deletion Z the same calculation gives

    d_F(Z)+d_K(Z)−d_R(Z) ≤ floor((|Z|−1)/2).

In particular, two triangles belonging to one maximum of R extend together to some maximum of F and to some maximum of K. Take Z to be the six sides. The loss for R equals two, and each other loss is at least two by appending both triangles, hence is exactly two.

These points do not decide the case where the replacement pages occur in different graphs. The first two descent points also hold for the second bound when the shrinkage in point 2 retains the old-rank equality. No assertion of classification is used.

## Exploratory check

From the campaign root, generate the input and run as follows.

    python3 -c 'import networkx as nx;print(*(sum(1<<(i*(i-1)//2+j) for i in range(7) for j in range(i) if g.has_edge(i,j)) for g in nx.graph_atlas_g() if len(g)==7),sep="\n")' > proof/PivotPriceTest/atlas.txt
    clang++ -O3 -std=c++17 proof/PivotPriceTest/challenge.cpp -o proof/PivotPriceTest/challenge
    for mode in 1 2 3; do proof/PivotPriceTest/challenge atlas "$mode" < proof/PivotPriceTest/atlas.txt || break; done

The three modes address the three bounds in order. The replay for each printed `K8 by hand` and `checked 128411 attempts 2173617`, with no reported obstruction. This is a local search, not a verified proof. Every nonempty eight-point graph has a nonisolated vertex. Delete it and use the atlas representative on seven vertices, then restore an arbitrary nonempty neighborhood. Isolated vertices allow testing smaller orders. Old triangle-free graphs obey the bounds since M leaves H intact and b(H)≤2μ(H), with μ(H)=0 for the first bound. On eight points the only graph with more than 52 triangles is the complete graph. Its old rank is at least eight by deleting a point of the affine plane on nine points over the field of order three, leaving eight triples with disjoint edges. The augmented graph has a cover of size at most sixteen by paying within the parts of a four-five split.

The cover calculation on S=U takes the cheaper of buying one spoke and recursing, or buying all internal old edges and covering the remaining old triangles. The empty matching is included even on sets leaving fewer than two exterior vertices. For the first bound, if some maximum packing currently avoids a selected edge, further rank-preserving M choices must remove one of that packing's old edges. In the other modes the same branching applies to a packing attaining the required lower bound on νK. The requested lower bound never increases during the search because νR cannot increase. The matching excludes the endpoints of edges already chosen and the selected vertices.

## Why the location of M matters

Weakening the matching restriction to a set disjoint from E(H) that meets each triangle at most once, while allowing it to touch U, already breaks the first bound. Let F consist of four-cliques on 0127 and 3457 together with triangles 237 and 236. Put U={0,1,2,3,4,5} and M={26,07,47}. There are no other triangles outside the cliques. Rank is at most three, one per clique and one on 23. In R a packing of three must use 237 and hence 012 and 345. This covers all selected edges. However each four-clique with x joined to its three selected points requires three purchases, since a two-purchase cover of a four-clique uses opposite edges and misses an apex triangle. The two augmented pieces are edge disjoint and 236 costs another purchase, giving seven. Purchasing 23 and the six edges inside the two selected triples attains this. The example is outside all three original questions.
