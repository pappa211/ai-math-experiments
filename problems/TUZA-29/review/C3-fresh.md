# C3 independent attack

Written before opening the author's proof, statement file, or other project research. I use the C3 formulation supplied directly for review.

## Basic reductions

Write an owner as (c; a,b | d), centered at c, with base ab, page tip d. The residual edges form a triangle-free graph. Pages at different bases of one owner would have to intersect in a free edge (else replace one by two). This forces the same tip and gives a K4 on the owner and that tip with all three extra edges free. It contradicts the block hypothesis. In particular no center has a residual edge to its tip.

Pay for all bases. Every surviving triangle has two or three spokes, all from distinct owners. Two owners with incident spokes at v can have intersecting pages only in the following cases.

* If both center at v, their bases are disjoint, and the two tips have to lie in the other bases. Thus they are reciprocal. Such partners are unique since any given tip determines the spoke from v.
* If v belongs to both bases, pages can share the free edge to the same tip. The tips cannot be the opposite base endpoints because those edges to v are packed.
* In the mixed case the bases are disjoint and the owner with base containing v cannot point to the other base because those edges to v are packed.

For a triangle of three spokes, the three chosen pages would augment unless some two intersect. A reciprocal overlap here is excluded by C3, because the third spoke could only join the two nonreturned endpoints. For a triangle of two spokes there is also the possibility of a page using the residual third edge. Write the spokes as xu,xv with the page at xu using uv. The owner has center x, base uz, tip v. The K4 on x,u,z,v together with the other page would replace two blocks unless the other page uses a K4 edge. Since the other owner has only xv inside the K4, that overlap must use one of the free edges uv,zv. Thus it has center x, base containing v, and tip u or z. This is again reciprocal.

Consequently all remaining constraints apart from reciprocal triangles join two owners with a shared base endpoint and a common tip. Call these conflicts at that endpoint. The joining edge between the two centers, called the carrier here, may be residual or a packed spoke.

## Paying for reciprocal owners

For (a; x,z | w) with partner (a; w,r | x or z), consider a conflict at x with (c; x,y | w). If the partner has a private page at z, the K4 on a,w,r,z is available. Here c cannot equal r, because xc would either be a page edge or a prohibited opposite spoke. Also y is outside the K4 since xy belongs to the second owner, yw is free, and xz,xa,wr are packed. The conflict triangle xac is disjoint from the K4 and from the second page xyw. If ac is another owner's spoke, add that owner's page as well. That owner shares only a with the K4 and cannot use any of its edges in its page, since every K4 edge incident to a is packed. Its page is disjoint from xyw by the incident-spoke classification and C3 applied to xc and ca. This yields a forbidden block packing.

Hence, when all four cross edges are residual, reciprocal owners have no external conflicts and we can pay for both spokes of one owner. Otherwise pay for the spoke at each returned endpoint, covering all internal triangles and any possible external conflict. The fourth cross edge is absent or a packed base.

## Attempt to resolve the rest

Peel any unpaired owner whose conflicts involve at most one base endpoint, paying one spoke there. In the surviving graph consider consecutive conflicts at opposite endpoints x,y of (c; x,y | w), with outer owners (a; x,z | w) and (b; y,t | w). If a=b the carriers coincide. Suppose a and b differ. The centers are disjoint from all base endpoints in this diagram since each endpoint is a free neighbor of w and each center is not. Both conflict triangles can be used together. The outer pages xzw,ytw are disjoint if z differs from t. If z=t, the three bases together with w instead give a K4. Thus if both carriers ca,cb are residual we gain a triangle or a forbidden block packing.

For packed carriers there are complications. A carrier owner's page cannot have tip w because its base contains at least one center. It cannot contain w in the base either, because one center would have a packed spoke to w, forcing reciprocity via the two-spoke classification. Thus it avoids the outer pages' residual edges. If there are two distinct packed carrier owners whose pages are disjoint, the exchange works. Coincident owners or intersecting pages force the carrier edges to be both centered at c, or both based at c. In a mixed residual/packed case, however, the packed carrier owner (a; c,s | b) can use residual cb on its page, blocking the exchange.

If every surviving owner were of one of three kinds (only outward carriers, only inward carriers, or a single residual carrier), the conflict graph would be bipartite and we could spend two spokes on its smaller side. The mixed case above breaks that immediate inference. It suggests labeling a vertex at c by the free edge cb, whether cb itself occurs as a carrier or an inward carrier uses it as its page edge. A valid proof must then handle transitions through outward carriers to different free labels. Another possible difficulty is that a=b can give the same packed carrier twice, producing no page overlap information.

## Verdict prior to comparison

The statement looks plausible. I have no counterexample and the above is a partial argument, not a proof. I will check the mixed-carrier and equal-outer-center cases in particular. Even if true it does not prove unrestricted Tuza without a reduction for instances outside the stated hypotheses.
