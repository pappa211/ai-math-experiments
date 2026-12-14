# A. Localization of a disjoint compulsory pair at defect one

Mathematical note for TUZA-29. The proof assumes ordinary Tuza on all edge-subgraphs of the graph being studied. It uses no equality classification. The existence question for this class remains open here.

## 1. Minimal case and rank

Suppose some finite simple hereditary graph has defect one and two vertex-disjoint edges compulsory in every maximum triangle packing. Take one such J with as few edges as possible and delete isolated vertices. Fix two such edges x and y, put ν(J)=n+1, τ(J)=2n+1 and R=J−{x,y}. All deletion notation concerns physical edges.

Deleting either compulsory edge drops rank by one, since any maximum loses one member and none survives intact. The remaining graph is tight of rank n by the cover lower bound and hereditary Tuza. A tight graph retains its packing number upon deletion of any single edge. Consequently

    ν(R)=n,     2n−1 ≤ τ(R) ≤ 2n.

No triangle uses both marks since x and y are vertex-disjoint. The two R legs of every page of either mark block every maximum of R, since adding just that mark does not increase rank. Every maximum of R is therefore a maximal packing of J, one below maximum. The two marks cannot both be packed in a single triangle, so n≥1.

Every edge z of J belongs to a minimum cover. If deleting z lowers rank, the one-edge cover bound gives τ(J−z)=2n. Otherwise z is not a mark and the smaller graph retains its two compulsory edges. Tightness is impossible with a compulsory edge and defect one is excluded by minimality, giving τ(J−z)≤2n. This also shows J has no unsupported edge.

## 2. A physical cut inequality

For any triangle-bearing A contained in E(R), any proper subgraph B retaining x,y with ν(B)≤n+1−ν(A) and admitting a fixed maximum A packing disjoint in edges from B satisfies

    τ(B) ≤ 2(n−ν(A)).

Indeed, when the rank bound is strict this follows directly by hereditary Tuza. At equality every maximum of B must use x,y because appending the fixed A packing gives a maximum of J. Tightness and defect one are thus excluded as before. In particular this applies to B=J−A.

Let S consist of the edges of A used by a triangle crossing between A and its complement. A maximum A packing avoiding S would give the same argument for B=(J−A)∪S. The latter is proper because it avoids all edges of that nonempty packing. Covers of A and B would pay all J triangles for at most 2n, impossible. So S blocks all A maxima. Buying S and covers of A∖S and J−A gives

    |S| ≥ 2(ν(A)−ν(A∖S))+1 ≥ 3.

If an R component were a clique, at most one of its edges could be exposed at each missing mark. For a missing edge ab, the clique contains at most one endpoint, say a. Two neighbors of b in the clique would create a surviving triangle on a clique edge, pulling b into that same component. A page meeting this clique can therefore use at most one particular clique edge. As the marks account for all crossings, this would give at most two exposed edges. No R component is a clique.

For every nonempty packing W in R, taking A=E(W) gives

    τ(J−E(W)) ≤ 2(n−|W|).

For a single R triangle U the lower bound by returning its three edges is the same, so τ(J−E(U))=2n−2 exactly. Every such U is contained in some minimum cover in its entirety. Its deletion has rank n−1 or n, hence defect zero or two. In particular no edge of U is unique to U, since the other two sides would suffice to restore all lost triangles.

## 3. Connectivity after deleting one or both marks

A supported component means one equivalence class of triangles joined through shared edges, with just the edges of those triangles. Components may share vertices. R edges in no triangle are called background. Packing and cover numbers add over supported components.

Every page of a mark has one of the following forms.

* Both legs belong to the same component.
* A leg belongs to a component in which that leg is compulsory. This is required whenever the other leg lies in a distinct component or is background. Otherwise independently chosen maxima of the components could avoid both.

In particular both legs cannot be background. At most one component D of R has positive defect, because all component defects are nonnegative integers summing to at most one. A compulsory edge must belong to that positive component.

For each tight component Q, adding either or both marks to just its edge set gives a graph in which no new page mixes the marks. The pages formed there are exactly those internal to Q. A single addition retains ν(Q), by independent extension through the rest of R. The combined rank is at most ν(Q)+1, and any increase requires both marks in every maximum. Also a cover costs at most 2ν(Q)+1 by buying one mark over the single addition of the other. If Q plus both marks is a proper subgraph of J, it follows that a cover costs at most 2ν(Q), since a greater cost would force a smaller defect-one example. Such a cover is entirely in Q and pays all the internal pages of both marks.

If R is tight there are no mixed pages and no background edges, the latter by support in J. All these Q covers would combine unless R is a single supported component. Suppose now R has defect one, with positive component D. If there is a tight component Q, choose the optimal covers just constructed in every such Q and delete their union to form Z. This is a proper subgraph. All R triangles outside D have been paid by these covers. Every surviving marked page is internal to D or has a compulsory leg in D, since the internal pages in each Q were also paid. Thus Z without the marks has rank ν(D), and either mark alone still gives rank ν(D). Indeed the internal pages in D cannot augment a maximum by independent extension in R, and mixed pages touch a compulsory D edge. Adding both marks gives rank at most ν(D)+1, and achieving this upper bound requires both marks in every maximum. Again τ(Z)≤2ν(D)+1 by buying one mark over a cover of the single addition. If equality held we would obtain a smaller example, so τ(Z)≤2ν(D). Combining this cover with all the deleted edges gives τ(J)≤2n, impossible. This proves that R always has a single supported component.

Every background R edge has at least one marked page by support in J, and the other leg in that page is compulsory in R. It cannot have pages on both marks. Indeed for x=ab and y=cd, if the common background edge is ac, its companions bc and ad are vertex-disjoint compulsory edges in R, contradicting minimality since R in the presence of a compulsory edge has defect one. Thus each background edge lies on exactly one J triangle. Each page on x or y has at least one leg in the unique R component, so deleting either mark alone leaves just one supported component, possibly with some background.

## 4. Vertex connectivity

J is three-vertex-connected. First, all edges are supported and the triangle support is connected by the preceding proof. Thus there is neither a disconnected part nor a cut vertex. Suppose there is a separator {a,b}. The two sides have nonempty vertex interiors and share only a,b. If ab is absent, triangle support would split, so write z=ab. Each side has a triangle since each contains an interior vertex incident with an edge and every edge is supported. All triangles lie on their own sides, with z the only possible shared edge.

If z is a mark, deleting it leaves only one supported component. On a side with no surviving triangle, every old triangle there used z. Its two legs on that side have become background, impossible since every page on z has a leg supported in R. If z is unmarked and both marks belong to the same side, take A to be the other side including z in §2. It has at most one exposed edge z, a contradiction.

For marks on opposite sides let the sides J₁,J₂ each include z. Put βᵢ=ν(Jᵢ−z) and dᵢ=ν(Jᵢ)−βᵢ, each dᵢ being 0 or 1. Since at most one side can spend z in a packing,

    ν(J)=β₁+β₂+max(d₁,d₂).

If both increments vanish, each side's mark is compulsory in its side. A maximum there combines with a maximum avoiding z on the other side. Thus each side has defect at least one and their covers combined cost at most 2ν(J)−2. Otherwise take d₁=1. Now the mark of J₂ is compulsory in J₂−z by appending a maximum of J₁. Buy z plus covers of the two deleted sides, for a total at most 1+2β₁+2β₂−1=2ν(J)−2. This proves connectivity. The graph has at least four vertices since the compulsory edges are vertex-disjoint.

## 5. Two separate full closures on a common maximum

Choose any maximum M of R. It has n members and is maximum in each of R+x and R+y. First let H=R+x and take any minimum H cover C, any physical labelling and any allocation to M from §4 of 01_reconstruction. Use the single missing mark y as source for either closure, including the dynamic rule there. If a proper closed region has full members D, put W=M∖D. The purchases on triangles touching W cost at most 2n−2|D|, by the label count in 01. For the surviving actual J graph, §2 gives τ(J−E(W))≤2|D|. The total contradicts τ(J)=2n+1. Thus every such closure fills M. Interchange x and y on the same M and repeat.

When R has defect one both choices can be based on any one minimum R cover C₀. Use C₀ plus x as the minimum H cover and C₀ plus y on the other side. No minimum R cover pays either entire page family in that case, since each singleton addition raises the cover number by one. There is no claim that the respective allocations use the same slots. Reachability supplies no packing exchange by itself.

## 6. Archived controls and limits

No such compulsory pair exists if the tight graph J−x has only literal K4 and K5 triangle components. For a missing edge x, each such clique meets at most one leg in **all** its pages combined. It cannot contain both endpoints of x, and an outside endpoint has at most one neighbor in the clique. Hence a minimum cover of the clique can buy that leg, and all pages touching any such clique are paid simultaneously. Since τ(J)>τ(J−x), a page must remain with both legs in background. Append that page to a maximum of J−x avoiding y, which exists by tightness. This contradicts compulsory usage of y. The argument works for any noncofacial compulsory pair and does not use minimality.

The literal-deletion hypothesis occurs in the archived TUZA-25 mixed residual analysis and the TUZA-28 combined-parent book analysis. It is absent from the present ordinary problem. An example at defect two is the cone over the path a−b−c−d, apex v. Its unique maximum consists of vab,vcd, so ab and cd are vertex-disjoint compulsory edges. The two spokes vb,vc cover all three triangles. One edge cannot cover two disjoint triangles, giving defect two. An unrestricted defect-one exclusion does not follow from this control, the cited conditional results or the reachability proof.

The universal existence of a defect-one hereditary graph with two vertex-disjoint compulsory edges remains unresolved here. If there is one, the conclusions above concern a smallest such graph, which may have lost extra features of an original ordinary parent.
