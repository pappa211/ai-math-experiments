# A bipartite graph of unpaid spoke pairs for diamonds with shared tips

Ordinary proposition for checking, 14 December 2026. Standalone argument strengthening [cyclic.md](cyclic.md), with no condition on orientations or repetitions of the tip pairs. The exchange part develops the C2 argument for the blocks in C6 and C7.

## Setting and statement

Let G be a finite simple K4-free graph. Choose k pairwise edge-disjoint blocks, where k is the triangle packing number. There are p singleton triangles and q diamonds. A diamond consists of two triangles sharing a spine edge, one page for each of its two tips off the spine. Its four nonspine edges are wings. A contact is an exterior triangle avoiding all spines and using exactly one singleton edge. This edge is a contact side of its singleton. Assume

1. every contact uses at least one wing,
2. no diamond tip is a singleton vertex,
3. in each diamond one distinguished spine endpoint is incident to all wings of the diamond used by contacts.

Condition 1 follows if q is maximum, since a contact with no wing thickens its singleton. Let p0 and p3 count singletons with zero and three distinct contact sides respectively. Each three-sided singleton determines three distinct diamonds via the three pairs of its contact sides, as verified below. Let h be the minimum number of diamonds meeting all of those triples, with h=0 when p3=0.

**Proposition.** Under these hypotheses
\[
    \tau(G) \le q+h+2p+p_0
       =2k-q+h+p_0
       \le 2k-q+p_0+\min(p_3,\lfloor q/2\rfloor).
\]
Thus p0≤q−h suffices, in particular p0≤ceil(q/2). If p3=0 one may have as many zero-contact singletons as diamonds.

## Contact structure

A singleton meets a diamond at most once. The two tips are nonadjacent, and the remaining pairs of that diamond are its block edges. A triangle avoiding spines uses at most one wing from any diamond. If a triangle avoided both the spines and all singleton edges, choose one page per diamond missing its edge, use all singletons and append the triangle. This is impossible. For a collection of triangles meeting singleton edges and avoiding spines, one can orient each diamond to avoid all their legs in that diamond provided there are no demands for wings on opposite pages.

Write a contact as xyd on singleton edge xy and call d the contact tip. By 1 and 2, d is a diamond tip outside all singletons. Its legs are xd,yd. If xya is the singleton, ad is absent by K4-freeness. Thus contacts on two sides of the same singleton have distinct tips. They are disjoint in edges. Since we cannot replace that singleton by both contacts while orienting the diamonds to avoid them, the contacts require opposite pages of one diamond. The diamond meets the singleton only at the two sides' shared endpoint, so each leg there is a wing, the tips of the diamond being precisely the two contact tips. The leg of either contact at that endpoint determines the diamond uniquely. In particular each contact is unique on its side when at least two sides have contacts, and three contact sides give three different tips. The three diamonds then represent their three different pairs. Choose a uniformly random bipartition of all tip vertices with independent fair signs. The diamonds whose tips receive equal signs meet every such triple and have expected number q/2, so h≤floor(q/2). We also have h≤p3 by selecting one diamond per triple.

Two witness contacts of different owners conflict if they share an edge or demand opposite pages in the same diamond. They can conflict only at a shared endpoint of their contact sides. Indeed a shared leg has the same singleton endpoint by 2, and opposite wings have the same distinguished spine endpoint by 3. At that common endpoint the two tips either agree or are the two tips of a diamond.

## Initial purchases and witnesses

Buy every spine. For each diamond in a minimum set of h diamonds as above, buy one wing at its distinguished spine endpoint. This pays at least one contact at each three-sided singleton. In fact its pair of contacts determining the selected diamond uses both wings at the distinguished endpoint, one apiece. Thus no singleton has more than two contact sides with unpaid contacts. Buy all three sides at the p0 singletons. At each other singleton proceed as follows.

* If at most one side has unpaid contacts, call the singleton ordinary. Buy the side with such contacts or any original contact side if there are none unpaid. Write xy for this base, choose any original contact xyd on it as witness, and call the third singleton vertex a the center. The two remaining sides xa,ya are spokes. Even a paid contact is a valid packing witness.
* If exactly two sides have unpaid contacts, call the singleton fixed. Buy both of these sides. The only remaining side xa has a third vertex z opposite it. Its two witnesses xze and azf use the two purchased sides. Refer to these witnesses as the choices at x and at a respectively. They are not to be used simultaneously.

Every still unpaid triangle uses two or three singleton sides from distinct owners. A two-side triangle has an outside edge belonging to no block, since a wing would require a nonsingleton tip. Thus all vertices in an unpaid triangle are singleton vertices. Witnesses of its owners, one per owner, cannot be chosen conflict-free. Otherwise replace these owners by the witnesses and append the unpaid triangle, choosing avoiding pages in the diamonds. All witness contact sides are already paid and their legs have nonsingleton tips.

## Which conflicts need paying

In any unpaid triangle the two endpoints of a retained singleton side are its only possible points in other owners in that triangle, since distinct singleton owners meet at most once. An ordinary witness uses exactly its spoke's base endpoint among these two. A fixed witness can use either endpoint of the side, as chosen. If there are two singleton sides with at least one fixed owner, point that owner away from the shared vertex. No conflict is possible and this case is excluded. On three singleton sides with at least two fixed owners, choose distinct endpoints for all three sides, respecting the ordinary spoke if present. For example orient the three edges cyclically with that spoke directed toward its base endpoint. Again no conflict is possible.

Mark ordinary spokes by these two rules. A spoke is involved if it participates in one of the pairs in the rules, whether or not it is marked there.

* **Ordinary pair.** Whenever two ordinary witnesses in an unpaid triangle conflict, write their spokes as xb,xa at the common base endpoint x. If the closing edge ba is outside all blocks or is the remaining side of a fixed owner, mark both spokes. If ba is an ordinary spoke, mark the member of the pair whose center is the center of ba.
* **Pair through a fixed owner.** Suppose the unpaid triangle xba uses the remaining side xa of a fixed owner and the two ordinary witnesses do not conflict. To preclude the two possible witness choices for the fixed owner, the ordinary spokes must be xb,ab with common center b. Moreover the witness of the first conflicts with the fixed owner's choice at x, and the second with the choice at a. These are the only possible shared base endpoints. Mark both ordinary spokes and call them a pair through this fixed owner.

Consequently buying a spoke in every indicated pair suffices. The marks are auxiliary. We will choose only one spoke per ordinary owner.

## A common exchange for the two pair types

Consider an ordinary owner S=xyb with base xy, witness tip d and a mark on xb in the triangle xba. Suppose the other spoke yb is involved in a pair in triangle ybc, with no requirement of a mark on yb.

The owner T of xa supplies a witness on its side xz, of tip e, conflicting with S at x. Indeed in the ordinary-pair case T=xza with center a. In the fixed-pair case T=xza is fixed and we choose its witness at x, again on xz. Likewise the owner R of yc has vertices y,w,c and supplies the witness on yw of tip f conflicting with S at y. The following claim concerns these specific choices.

**Claim.** The witnesses of T and R conflict.

The points x,y,b,a,c are distinct. Having a=y or c=x would repeat a packed side, and a=c gives a K4 with x,y,b. Also T and R are distinct since they cannot contain both x and y in one block. The two displayed unpaid triangles are edge-disjoint.

Include each owner of ba or bc in a set L unless that edge belongs to no block. Keep a repeated owner only once. None is S,T,R. For example the owner of ba cannot be S or T because the triangle xba uses other sides of both, and cannot be R since R contains y and cannot contain b. Similarly for bc. For each member of L choose a witness as follows.

* At ba any ordinary owner has center b by the mark rule, including when T is fixed. If its owner is fixed use its witness at a. The chosen contact side therefore avoids b.
* At bc use the ordinary witness without a restriction on its center, or the fixed witness at c.

If both closing edges belong to one owner it must be ordinary since a fixed owner has only one remaining side, and its witness is well defined. If there are two owners in L, their only common point is b, which the first witness's contact side avoids. Thus there is no conflict in L.

The owner of ba meets T only at a, which is not on T's chosen contact side xz. Also that owner has no point in common with R's contact side yw. Indeed y is excluded by the packed side by, w=b would repeat by, and w=a gives a K4 on x,y,b,a. If w were the owner's third vertex, then b,w would be adjacent, giving a K4 on y,w,c,b using the triangle ywc and edges by,bc,bw. This also proves the assertion with bc and the other owners interchanged, since only the three vertices of that closing owner were used. Hence every witness of L avoids both T's and R's chosen witnesses without conflict.

If the claim failed, remove S,T,R and the owners in L. Insert xba, ybc, the witnesses of T,R and the witnesses chosen in L. No witness meets the two inserted unpaid triangles in an edge, since their singleton edges are paid and their other edges use nonsingleton tips. Avoiding pages in the diamonds now give 4+|L| triangles for 3+|L|, impossible.

Thus the claim holds and T,R have a shared contact-side endpoint, necessarily z=w. The three contact sides xy,xz,yz form a triangle. No two of d,e,f coincide since that common tip would see all of x,y,z and give a K4. Hence the three conflicts are all opposite-wing demands. At x the witness legs xd and xe are opposite at one spindle, at y the legs yd and yf are opposite at one spindle, and at z the legs ze and zf are opposite at one spindle.

## Few marked pairs on each spoke

Buy the unique involved spoke at any ordinary owner with exactly one involved spoke. At an ordinary owner with none, the base already suffices. Let n count ordinary owners with both spokes involved. Make a graph on their 2n spokes using just the indicated pairs with both endpoints here. There are no loops or multiple edges. Two distinct spokes in a pair determine their physical triangle, and the two rules for a given pair are disjoint.

**Each vertex is marked in at most one pair.** To see this, fix an owner S=xyb and its spoke xb. Choose one pair involving the opposite spoke yb, even one which has been paid already. In the exchange claim this fixes R, the owner of yc in ybc, and its specific witness on yw. The witness here is the ordinary one if R is ordinary, and the fixed choice on the side through y if R is fixed.

For any pair marking xb, apply the claim to this same choice at yb. The resulting z=w forces T, the owner of xa in xba, to contain the packed edge xw. This uniquely determines the whole singleton T. It also determines a as the vertex of T outside the edge xw. Thus the triangle xba is unique. If T is ordinary the pair consists of xb and xa. If T is fixed the pair consists of xb and ba. In either case the pair marking xb is unique.

Every edge has at least one end marked in it. On a simple cycle the number of marked incidences is therefore at least its length, and is at most its length by the preceding paragraph. Every edge in the cycle has exactly one end marked in it. In particular no pair through a fixed owner is on a cycle. All pairs on the cycle are ordinary pairs. Their spokes thus have a common base endpoint x throughout the cycle, since each spoke has just one base endpoint.

On each cycle edge apply the exchange claim to the marked end and a pair at its owner's opposite spoke. The witnesses at the two ends of the cycle edge have distinct tips, and their legs at x are opposite wings in a common diamond. Each spoke has one specified witness, and each such leg belongs to only one diamond. Going around the cycle, the tips must alternate between the same two distinct tips. Therefore the cycle is even.

The graph on the 2n spokes is bipartite. Buy a smaller class of each component's bipartition, using at most n purchases in total. Both spokes can be bought at one owner and neither at another, since all their bases were already bought. All indicated pairs are now paid.

Counting the purchases gives at most q+h for the diamonds, 3p0 for the exceptional singletons, two per fixed owner and at most two per ordinary owner in aggregate. This proves the proposition.

## Remaining restrictions

Neither shared tips nor opposite page demands at a single spine endpoint require any additional restriction. But opposite wing demands at different spine endpoints can conflict even when witness bases are disjoint. A tip lying in another singleton can also produce unsupported steps in the exchange proof. The statement does not remove these hypotheses, or bound p0 in all graphs.
