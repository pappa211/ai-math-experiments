# All external triangles when the wings of contacts use one end of each spine

Ordinary proposition for checking, 14 December 2026. This adapts the C2 exchanges to the diamond blocks in C6 and C7. In contrast to the binary bound in diamonds.md, this controls three-singleton triangles within the basic budget. It requires a new assumption on which wings support contacts.

## Statement

Let G be a finite simple K4-free graph with maximum triangle packing size k. Take k pairwise edge-disjoint blocks, consisting of p singleton triangles and q diamonds. A diamond comprises two triangles on a common edge called the spine. Its two nonspine vertices are its tips. Its other four edges are wings. A contact is an exterior triangle avoiding the spines and containing exactly one singleton edge. A contact side of a singleton is one of its edges in a contact. Assume the following.

1. Every contact uses at least one wing. This holds if the number of diamonds is maximum among k-block families, since a contact with no wing would thicken its singleton.
2. No diamond tip belongs to a singleton.
3. For each diamond D, one endpoint of its spine belongs to every wing of D used in any contact.

Let p0 count the singletons without contacts. At each singleton, every pair of distinct contact sides determines a diamond, as shown below. Write h for the number of distinct diamonds so determined over all singletons.

Then
\[
 \tau(G)\le q+h+2p+p_0 = 2k-(q-h-p_0).
\]
In particular τ≤2k whenever p0≤q−h, including p0=0. Singletons with contacts on only one side may have many contacts there, and contacts can use two wings. Tips and even pairs of tips may be shared among diamonds. No restriction is imposed on the number of triangles using three singleton sides.

## Witnesses and preliminary purchases

A singleton intersects a diamond at most once. The two tips of a diamond are nonadjacent, and all its other pairs are block edges. A triangle avoiding spines uses at most one wing of any one diamond. In fact, two incident wings of one diamond require either a spine or the missing edge between tips. Thus any triangle avoiding spines uses at least one singleton edge, since otherwise we could choose a page of each diamond avoiding the triangle, use all singletons and append the triangle. More generally, in a replacement by several triangles we may choose a page in each diamond avoiding them all if no two of the new triangles demand wings on opposite pages.

Write a contact as xyd, where xy is a singleton edge and d its contact tip. The other two edges are called its legs. Hypotheses 1 and 2 ensure d is a diamond tip outside all singletons. If xya is the singleton, ad is absent by K4-freeness.

Contacts on two different sides of one singleton have distinct tips by the missing-edge fact. Hence they are edge-disjoint. Since they cannot replace that singleton simultaneously, they must use opposite wings of one diamond. That diamond meets the singleton only at the shared endpoint of the two sides, and its tips are the two contact tips. The leg at the shared endpoint in either contact determines that diamond uniquely. Whenever at least two different sides have contacts, the contact on each such side is unique. Indeed fix the contact on another side. Its leg at the shared endpoint must be a wing, which fixes the diamond and thus also the opposite contact tip. The contacts on every pair of different sides use both wings at the distinguished endpoint of their diamond, one in each contact.

Buy every spine. For each of these h diamonds buy one of the two wings at its distinguished spine endpoint. These h purchases leave at most one contact side with any unpaid contact in each singleton, including singletons with three contact sides. Buy all three sides at the p0 singletons. At each remaining singleton buy the side supporting the surviving contacts, or any original contact side if all contacts are paid. Call this side its base. Choose a witness, any original contact on the base, even a paid one. The singleton vertex off the base is the center. A spoke is a side joining a base endpoint to the center. The proof will buy at most one spoke at each of these remaining singletons.

## Conflicts and marks

For witnesses of different singletons, call a conflict either a shared edge or opposite wing demands in a diamond. A conflict requires a common base endpoint x. Indeed witness legs join singleton vertices to nonsingleton tips and a shared leg must have the same singleton endpoint. By hypothesis 3 opposite wing demands from witnesses must also use the same spine endpoint x. In such a conflict the tips are equal or are the two tips of a diamond with x on its spine.

Every unpaid triangle at this point is either two spokes and an edge outside all blocks or three spokes. It has at least two singleton sides, and they come from distinct owners because two sides of a singleton determine it. In the case of two singleton sides the remaining edge cannot be a wing since all triangle vertices belong to singletons. If the witnesses of its spoke owners were free of conflicts, replace the owners by their witnesses and append the triangle, orienting the diamonds to avoid all selected legs. Witness bases cannot occur in the unpaid triangle and all other witness edges have a nonsingleton tip. This would be an augmentation.

Call each conflicting pair of spokes in such a triangle a primary pair. For a primary pair, write their owners as xya and xzb with bases xy and xz. The spokes are xa and xb at their common base endpoint x. If the closing edge ab lies outside all blocks mark both spokes. If ab is a spoke of a third owner, mark the spoke of the pair whose center is also the center of ab. That is, if ab has center a, mark xa. Take the union of marks from all such conflicts.

## A marked spoke and a conflict on its mate

Let S=xyb with base xy and witness tip d have a mark at xb coming from a primary pair with the spoke xa of owner T=xza, witness tip e. Suppose the mate yb occurs in any primary pair with yc from R=ywc, witness tip f. We do not require a mark at yb. There are unpaid triangles xba and ybc giving these pairs. T and R are distinct, since the same owner would contain both x and y. The three centers a,b,c are distinct, because a=c gives the four-clique on x,y,b,a. Neither a nor c is x or y by edge-disjointness of the blocks. The two unpaid triangles are edge-disjoint.

**Claim.** The witnesses of T and R conflict. Suppose not.

For each of the closing edges ba,bc that is a spoke include its owner in a set L of additional owners, keeping a repeated owner only once. If ba is a spoke then its owner has center b by the mark rule. There is no requirement on the center for bc. None is S,T or R. For example ba is not in S by the packed spoke xa of T, is not in T by the packed spoke xb of S, and is not in R because R contains y and cannot contain b. The same reasoning handles bc. If there are two distinct additional owners they meet only at b, the center of the first, hence their witnesses have disjoint base endpoints.

An additional owner of ba meets T only at a, the center of T, so their witnesses have no common base endpoint. We check also that this owner has no base endpoint in common with R. Write its vertices as b,a,u. The point y cannot be there because by is packed at S. Also w cannot equal b because by is packed at S, and w cannot equal a, as then xa,ya,ba together with the triangle xyb give a K4. If u=w, then b,w are adjacent and y,w,c,b form a K4 using the triangle ywc and the edges by,bc,bw. These exclusions give the assertion. The additional owner of bc is treated symmetrically, since this argument only uses the three vertices of the additional owner. It also applies when one owner supplies both ba and bc.

Consequently all the witnesses at T,R and the owners of L are pairwise compatible. Remove S,T,R and the owners of L. Insert xba,ybc and these 2+|L| witnesses. The two inserted unpaid triangles avoid all bases and all nonsingleton tips, and any outside closing edge avoids every block. The appropriate diamond orientations therefore give 4+|L| packed triangles for 3+|L| removed, impossible.

This proves the claim. Thus T and R have a common base endpoint, necessarily z=w. In particular x,y,z are a triangle of bases. No two of d,e,f can coincide since such a tip would be adjacent to all three base vertices, giving a K4. The three witness conflicts therefore use opposite wings. More precisely, at x the witness legs xd and xe are opposite at a common spindle, at y the legs yd and yf are opposite at a common spindle, and at z the legs ze and zf are opposite at a common spindle.

## One consistent purchase per owner

For every unordered triple of distinct diamond tips, fix a cyclic order of the three tips independently of the other triples. At an owner with primary pairs on just one spoke buy that spoke. At an owner with none, the base already suffices.

For an owner with primary pairs on both spokes, look at the two legs of its chosen witness. If both are wings, each wing determines the other tip in its own diamond. If these two other tips are distinct, take the cyclic order on the set consisting of the witness tip and these two other tips. Buy the spoke at the base endpoint whose wing leads to the successor of the witness tip in this cyclic order. If this rule is undefined buy either spoke.

To verify coverage, take a primary pair and suppose neither owner bought its involved spoke by the one-spoke rule. Thus both owners have pairs at both spokes. At least one of the two spokes was marked in this pair. Call that owner's base xy and its tip d, and let x be the common base endpoint with the second owner, of tip e. Use any primary pair at the first owner's other spoke. The preceding claim supplies a third tip f, and shows that both of our owners use the very same cyclic order on {d,e,f}. The wing at x points from d to e for the first and from e to d for the second. In a cyclic order on three elements exactly one of these is a successor relation. Thus one buys the desired spoke. In particular the arbitrary fallback never needs to cover a pair whose other owner also has pairs on both spokes.

Every previously unpaid triangle is now hit, with at most p−p0 spoke purchases. The resulting cost is at most q+h+3p0+2(p−p0), as claimed. Nothing above guarantees that a general graph has such a block family. In particular if opposite demanded wings can use different spine endpoints, witnesses on disjoint bases can conflict and the augmentation argument needs more work.
