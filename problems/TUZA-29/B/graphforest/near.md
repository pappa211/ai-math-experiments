# Induced forests in actual graphs. The first two edge deletions

Consider only finite simple graphs with **all** their triangles. Let a(G) be the maximum order of an induced forest in the graph on triangles, adjacency by shared edge. Forests are bipartite so τ≤a implies Tuza. Call a supported graph block a triangle component, i.e. all triangles connected by shared edges, recorded with their supported edges only. Such blocks need not in general be induced. Both a and τ add over the blocks, and a block's supported graph has no extra triangle. Use "tight" here only for τ=a.

Here is a sufficient stronger assertion: τ(G)≤a(G), with equality only when every nonempty block is a full clique on three, four or five points. Suppose it fails and let G be a graph with fewest edges failing either part. Discard unsupported edges and isolated vertices and take one block. Every proper edge-subgraph has the inequality, with the stated equality description. Write t=a(G).

**Conclusion.** One has τ(G)=t. For every edge e one has τ(G−e)=t−1 and a(G−e)=t. For distinct edges e,f the proper subgraph G−e−f has strict positive slack a−τ. Equivalently the only possible profiles (τ,a) there are
     
    (t−1,t), (t−2,t), (t−2,t−1).

In particular, either the pair fits in some optimum cover or it is avoided together in a maximum induced forest (possibly both). If a triangle has sides e,f,g, a forest avoiding e,f must use g twice if it is maximum: otherwise one can add the triangle. Thus if g occurs in only one or two triangles, an optimum cover buys both e and f.

## Block facts

In K3 take its triangle. In K4 take any two distinct triangles. In K5 take the four triangles complementary to consecutive edges of a spanning path on the five points. For paths numbered 1 through 5 the triangles are 345,145,125,123 and the double edges are 45,15,12. In each case we have a maximum forest: the three values are 1,2,4. For K4 the intersection graph is complete. In any nonempty forest with p members and d trees the support size is 2p+d, since a supported edge occurs at most twice and the double edges correspond one-to-one to adjacencies. This proves the K5 upper bound as well. The cover values coincide by direct inspection, using two opposite sides in K4 and the internal sides of a 2+3 partition in K5, and in each block any specified side can be bought in an optimum. For the K5 lower bound note that three sides hit at most nine triangles.

A maximum forest can give any one or two specified sides loads at most one. For K4 prescribe its one double edge outside this list. For K5 the double edges can be any three-edge path on four points. Such a path avoids any two edges, by taking a four-set avoiding a common endpoint in case of incident edges, and using the four-cycle remaining among the four endpoints otherwise. For two incident sides in K4 or K5, we can expose one at zero and the other at most once. In K4 choose the two triangles not using the first side, and in K5 use the displayed example which avoids 24 and uses 23 once, then relabel.

## A separation specific to graph closure

Let R=G−e, or R=G−e−f, be tight with blocks as above. An e-page is a triangle with e but **not** f when f is also deleted. If e=ab and the tip is x, its legs ax,bx are edges of R, possibly unsupported. No two supported legs of all the e-pages, even from different tips, lie in one R block. That block cannot contain a,b together. If it contains two tips x,y, the edge xy lies in R, so both axy and bxy are triangles in R sharing xy, again forcing a,b together. This is impossible. The argument is symmetric for f.

It follows that one or two e-pages may be appended to a maximum forest of R. Every supported leg goes to its own block and can have load at most one there. Two appended pages are adjacent only to each other and their own exposed contacts in distinct blocks. If every e-page has at least one supported leg, all e-pages can also be hit by one optimum R cover.

## Single deletion

If τ(G)>t then τ(G−e)≥t, forcing equality in R=G−e by induction. Appending one page contradicts the definition of t. The same proof excludes τ(G−e)=t once τ(G)=t. If a(G−e)<t, R is tight at t−1. Two pages would be appendable, so there is only one. A supported leg would permit covering G at cost t−1. With no supported leg the page is the entire block of G, a single triangle, impossible.

## Two deletions

Suppose R=G−e−f is tight. Its cost r is at least t−2 and at most t−1. A triangle containing both e and f, if present, is called the joint triangle. It is never counted as an e- or an f-page. From a(G−f)=a(G−e)=t, each page family has at least t−r members, because each of these forests uses at most two members outside R and has at most r terms inside.

If r=t−2 then each family has a bare page with both legs unsupported in R. Otherwise an R optimum plus the opposite missing edge covers all of G too cheaply. Append any two e-pages and one bare f-page. This succeeds unless the bare page meets both e-pages: one contact would only attach a leaf. Since any two e-pages may be selected, there must be exactly two, each meeting this bare page. The same is true with roles reversed. If e,f share an endpoint x, pages from opposite families can meet only at a leg joining x to a common tip, so the bare page cannot meet both. For disjoint e=ab, f=cd a page on cd meeting both e-pages has tip a or b and the two e-tips are c,d. Thus all four faces of a K4 occur, and they are all of G outside R. If any cross edge of this K4 is supported in R, buy it optimally and add its opposite, too cheaply. With none supported this is the entire component, impossible.

If r=t−1 each family has exactly one page since two of one kind could be appended. Write E,F for the pages. First suppose there is no joint triangle.

* If E,F have a common leg, then it is unsupported in R or we can buy it optimally. Their remaining legs are in distinct blocks if supported: for disjoint e,f they are disjoint sides whose endpoints comprise both e and f, and for incident e=ax,f=bx they are au,bu for a common tip u where ab is absent. Thus we can append E,F together.
* If E,F share no leg, at most one block has contacts from both pages. Two such blocks could each pay a leg from one different page, covering G at cost r. Choose a maximum forest in every block exposing all the contacts at load at most one, using the two-side block fact. With at most one common block no cycle is created by appending E,F.

Finally let e=ax,f=bx and abx be joint. Write E=axu,F=bxv. For distinct u,v, pages E,F have no common leg. A block containing both au,bv would have the edge bu, giving a second f-page bxu. No block contains xu,bv or au,xv since f or e would then be present. Thus again at most one common block, and E,F can be appended. For u=v we have a four-clique on a,b,x,u, with abu a triangle of R. A supported xu is in a different block, so we could pay xu and ab optimally, impossible. If xu is unsupported, and the block containing abu has size at least four, choose a maximum forest exposing ab at zero and au at most once. Append E and the joint triangle, gaining two. Otherwise this block is exactly abu, and the four-clique is an entire component, impossible. This proves the conclusion.

## Limits

The minimum here corresponds to a stronger assertion than Tuza. The induction reducing its possible failure to a connected equality graph in which all edges are avoidable and two-edge deletion always has positive slack remains short of excluding such equality graphs. It is independent of the combined arbitrary-family minimum. No closed formula for the slack of larger deletions has been assumed.
