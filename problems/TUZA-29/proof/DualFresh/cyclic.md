# Consistent cyclic orders reduce the wing purchases

Ordinary proposition for checking, 14 December 2026. This strengthens [the same-end theorem](same-end.md) and includes a standalone proof. It applies to arbitrary triangles among singleton edges. It does not assume simultaneous activation of all the witnesses.

## Setting and statement

Let G be a finite simple K4-free graph. Choose k pairwise edge-disjoint blocks, where k is the triangle packing number. There are p singleton triangles and q diamonds. A diamond consists of two triangles sharing a spine edge, one page for each of its two tips off the spine. Its four nonspine edges are wings. A contact is an exterior triangle avoiding all spines and using exactly one singleton edge. This edge is a contact side of its singleton. Assume

1. every contact uses at least one wing,
2. no diamond tip is a singleton vertex,
3. in each diamond one distinguished spine endpoint is incident to all wings of the diamond used by contacts.

Condition 1 follows if q is maximum, since a contact with no wing thickens its singleton. Let p0 be the count of singletons with no contacts. Write J for the simple graph whose vertices are the diamond tips and whose edges are their pairs in the diamonds. Repeated pairs are allowed. Fix a cyclic order separately on each triangle of J, inducing three directed edges on that triangle. A pair is consistent if all triangles of J through it direct it the same way. This includes edges in at most one triangle.

Buy one wing at the distinguished end of each diamond in any subcollection K. Let b count singletons with three contact sides still having unpaid contacts. Whenever exactly two sides of a singleton still have unpaid contacts, their two contact tips are the pair of tips of a diamond. Require that pair to be consistent.

**Proposition.** Under these conditions
\[
    \tau(G) \le q+|K|+2p+p_0+b = 2k-q+|K|+p_0+b.
\]
In particular any choice with |K|+p0+b≤q gives Tuza.

### Direct consequences

* If J is triangle-free, take K empty. Three distinct contact sides force a triangle of tips. Thus b=0 and τ≤2k−q+p0.
* If J is 3-colorable, use the order of the three colors on each triangle, so all pairs are consistent. With K empty this gives τ≤2k−q+p0+p3 where p3 counts the three-sided singletons. More generally no 3-coloring is needed if all pairs can be made consistent.
* One may always take K to consist of the diamonds determined by the pairs of contact sides of singletons. Each such pair uses the two distinguished-end wings of its diamond, one apiece. This leaves no singleton with two or three unpaid contact sides, recovering same-end.md. It also suffices to restrict that choice to diamonds whose tip pair lies in a triangle of J. Indeed all pairs of contact sides at a three-sided singleton have this property. Any two surviving sides of another singleton then correspond to a pair in no triangle of J.

## Contact structure

A singleton meets a diamond at most once. The two tips are nonadjacent, and the remaining pairs of that diamond are its block edges. A triangle avoiding spines uses at most one wing from any diamond. If a triangle avoided both the spines and all singleton edges, choose one page per diamond missing its edge, use all singletons and append the triangle. This is impossible. For a collection of triangles meeting singleton edges and avoiding spines, one can orient each diamond to avoid all their legs in that diamond provided there are no demands for wings on opposite pages.

Write a contact as xyd on singleton edge xy and call d the contact tip. By 1 and 2, d is a diamond tip outside all singletons. Its legs are xd,yd. If xya is the singleton, ad is absent by K4-freeness. Thus contacts on two sides of the same singleton have distinct tips. They are disjoint in edges. Since we cannot replace that singleton by both contacts while orienting the diamonds to avoid them, the contacts require opposite pages of one diamond. The diamond meets the singleton only at the two sides' shared endpoint, so each leg there is a wing, the tips of the diamond being precisely the two contact tips. The leg of either contact at that endpoint determines the diamond uniquely. In particular each contact is unique on its side when at least two sides have contacts, and three contact sides give a triangle in J.

Two witness contacts of different owners conflict if they share an edge or demand opposite pages in the same diamond. They can conflict only at a shared endpoint of their contact sides. Indeed a shared leg has the same singleton endpoint by 2, and opposite wings have the same distinguished spine endpoint by 3. At that common endpoint the two tips either agree or are the two tips of a diamond.

## Initial purchases and witnesses

Buy the q spines, the |K| wings and all three sides at each of the p0+b exceptional singletons. At each other singleton proceed as follows.

* If at most one side has unpaid contacts, call the singleton ordinary. Buy the side with such contacts or any original contact side if there are none unpaid. Write xy for this base, choose any original contact xyd on it as witness, and call the third singleton vertex a the center. The two remaining sides xa,ya are spokes. Even a paid contact is a valid packing witness.
* If exactly two sides have unpaid contacts, call the singleton fixed. Buy both of these sides. The only remaining side xa has a third vertex z opposite it. Its two witnesses xze and azf use the two purchased sides. Refer to these witnesses as the choices at x and at a respectively. They are not to be used simultaneously. The pair e,f is consistent by hypothesis.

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

Thus the claim holds and T,R have a shared contact-side endpoint, necessarily z=w. The three contact sides xy,xz,yz form a triangle. No two of d,e,f coincide since that common tip would see all of x,y,z and give a K4. Hence the three conflicts are all opposite-wing demands. At x the witness legs xd and xe are opposite at one spindle, at y the legs yd and yf are opposite at one spindle, and at z the legs ze and zf are opposite at one spindle. In particular d,e,f form a triangle of J. When T is fixed, f must be exactly the tip of T's other witness. Both that other tip and f are the unique opposite tip of the diamond determined by ze.

## Consistent purchases

If an ordinary owner has just one involved spoke buy it. If none, buy neither. For an owner with two involved spokes inspect its two witness legs. If both are wings and the two corresponding opposite tips are distinct and give a triangle of J with the witness tip, use the prescribed cyclic order on this triangle. Buy the spoke whose base endpoint has a wing from the witness tip to its successor in this order. Otherwise buy either spoke.

Consider an ordinary pair at x where both owners have two involved spokes. At least one of the two was marked in this pair. Apply the exchange claim to that owner and any pair at its other spoke. Both owners see the same triangle of tips d,e,f in their rule. At x one sees d to e and the other e to d, so exactly one has a successor here. This covers the pair.

Consider instead a pair xb,ab through the fixed owner xza, whose contact tips are e at x and f at a. Again assume both ordinary owners have two involved spokes. Both are marked here. Apply the claim to each ordinary owner and a pair on its other spoke. The first sees a triangle of tips d,e,f, where d is its own tip, and buys xb precisely when d to e is a successor step, equivalently when e to f is. The second sees a possibly different triangle g,f,e and buys ab precisely when f to e is a successor step. By consistency of the pair e,f, exactly one of these conditions holds. The arbitrary fallback never needs to resolve any pair with both owners doubly involved.

The remaining purchases number at most one spoke per ordinary owner. Each nonexceptional singleton has cost at most two, so the total is at most q+|K|+2p+p0+b.

## Remaining restrictions

The witness-conflict rule uses the same-end condition on the wings. When opposite wings at different spindle endpoints are both demanded, conflicts may arise even between disjoint contact sides, and the proof of the exchange claim fails. If tips lie in other singletons, additional mixed wing triangles can occur and the proof does not apply.
