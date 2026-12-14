# A border one packing unit below a smallest family obstruction

Proposed ordinary proof. The definitions and the smallest failure H are those of [canonical-lift.md](canonical-lift.md). We use connectedness, criticality, rank h and cost 2h, minimum side multiplicity two, and that no pair of resources blocks all maxima. The block and conflict facts are recalled there.

**Claim under investigation.** No subfamily of H has rank h−1 and cost 2h−2. This would imply that *every* subfamily of H of cost at least 2h−2 still has full rank, without prescribing which members or resources are removed. It changes the remaining task to ruling out a jump of three in the maximum attainable cover cost as the allowed packing rank increases by one.

Suppose such a subfamily exists. Shrink to a critical tight one by minimality. Take R to be its canonical components augmented by any further H faces inside their four- or five-point supports. It has rank k=h−1 and cost 2k. Call all remaining members of H exterior. A side in the shadow of R is old. Old blocks have complete pair shadows and intersect in at most one point. In any block, two pairs are in conflict if equal or not simultaneously avoidable by a maximum packing.

## Excluding cones with at least five leaves

For a cone in R with at least five leaves, each pair ij of leaves needs an H face through it besides oij. Such a face is internal on leaves (a lid), or else ijt with t outside the block.

Suppose there is a lid L. Choose two leaves i,j outside L. An additional member on ij, either another lid or an exterior face with third point outside, is compatible with L. Both could be appended to block maxima. Indeed in any other block there is at most one side to avoid. In the cone a near-perfect matching of leaves can avoid all edges inside L and the additional lid, or just ij as the second constraint. To see this when there are two triples with one common point, expose that point and match the other two on each side across to the other triple. For disjoint triples match all three across and take a near-perfect matching on the remaining odd set. For L and ij, expose a point of L and match its other two points to i and j. Pair all remaining leaves. This contradicts rank h.

Consequently there are no lids. Take two disjoint leaf pairs and additional exterior faces on them. These two members are compatible, even if their exterior tips agree. No other block can contain a leg from each since that would place two points of the cone in it. Two forbidden leaf pairs are avoidable by a cone maximum. Again the two exterior members could both be appended, impossible.

## Contacts with the remaining blocks

Every exterior member now has at most one side in each block. Any two exterior members share an actual pair or have sides in conflict within some old block, since otherwise one could append both to independently chosen old maxima. We include equality of supported pairs in the conflict convention.

For an old pair s denote all its conflicts in its block by N(s), including s. Call s affordable if a minimum block cover contains all of N(s). Every old pair is affordable except the spokes in three-leaf cones. In a full four-set or at a cone rim the opposite pair suffices along with s. In a five-set N(s) is just s with at most one more pair at each endpoint as in the basic table. If there are at most two pairs, use a 2+3 partition. In the three-pair case one may label the omitted faces 012,034, with s=13 and N(s)={13,14,23}. Adding 24 makes a cover, since the four pairs between {1,2} and {3,4} hit every face except the two omissions. By symmetry this is the only case. Therefore an exterior triangle whose three sides are affordable old pairs would allow choosing their neighborhoods at zero extra cost and cover all exterior members as well. Even two affordable old pairs and one new pair would cost at most one extra, still impossible.

At a fixed point v, conflict restricted to pairs incident to v is an equivalence relation. Nontrivial classes are the three spokes in a cone at its apex and pairs of spokes in a five-set, the latter forming a matching among the spokes. Pairs not in R have singleton classes. At most one of the three points of any triangle inside one block can be the center of a conflict of its two incident sides. In a five-set two centers would require two omitted faces sharing a pair.

## Excluding the three-leaf cones

Fix one such block B with apex o and leaves x,y,z. Each rim pair, say xy, has an exterior face xyp since it belongs to just one B face. For any two distinct B pairs incident at x (a leaf), the pairs themselves are not in conflict. Exterior faces with these respective pairs must have their two exterior legs at x in the same conflict class at x. Indeed, if the tips agree they share this leg. Otherwise another block forcing a conflict cannot contain any other two distinct points of B and so the only eligible comparison uses the two legs at x.

There is exactly one exterior face per rim pair. Two tips p,p' on xy would, by comparison with a face on xz, put xp,xp' in one class at x. Similarly yp,yp' lie in one class at y. This would put pp' in two different blocks, impossible. Of the three resulting tips, either all agree, or all are distinct. Exactly two equal with the third different would again put the same pair of tips in two different blocks.

**Three distinct tips.** Write the faces xyp, yzq, zxr. The conflict requirements produce distinct blocks D_x on x,p,r, D_y on y,p,q, D_z on z,q,r, with the two indicated tip legs in conflict at each leaf. For example D_x and D_y meet precisely at p. If D_x is a cone, it is centered at x. Its rim pr has an exterior face prt, with t outside D_x. This face has no B pair. To account for xyp, the only possible contact is in D_y via pt and yp. Indeed in D_x the two pairs pr and xp meet at a leaf and do not conflict, D_y does not contain r, and equality at yp is included. Likewise the only contact with zxr is in D_z via rt and zr. Therefore t belongs to D_y and D_z, so t=q. But pq and yp cannot conflict since yp and yq already conflict at y in the same triangle. This contradiction excludes a cone at any of the three locations. They are thus five-point blocks. The sides of xyp are now all affordable, a contradiction.

**A common tip p.** Each exterior face Q not using any B pair must interact with at least two of xp,yp,zp, in order to interact with all three rim faces xyp,yzp,zxp. Here interaction means equality or a conflict with some side of Q. In particular Q contains p. Indeed two different old blocks supplying such contacts both contain p and hence cannot also share the common endpoint of their two distinct sides of Q unless that point is p. They cannot be the same block, which would contain two points of B. Equality itself already puts p in Q.

If xp is old it must be affordable, and in fact cannot belong to a three-leaf cone D. If it is a rim pair in D the two exterior faces xyp and xzp violate uniqueness of the rim tip in that block. If a spoke in D, the opposite rim uv has an exterior face uvt, with t outside D. Neither u nor v is in B since D meets B at x. Hence uvt uses no B pair and must contain p, impossible. The same applies to yp,zp.

If at least two of xp,yp,zp are old, buy their whole conflict neighborhoods in their distinct blocks, and buy all three B spokes at cost one over budget. This covers all exterior members by the previous paragraph and the list of B attachments. Thus at least two, say yp,zp, are new.

Every spoke of B has an exterior face. For example choose a maximum H packing avoiding ox,oy. No internal B face occurs. The packing must use some B pair on every B face, since otherwise one could add that face. The only possible rim users are the three faces at p and they are pairwise incompatible. The face oxy forces xyp, so oz must be used to meet oxz and oyz. This proves the assertion by symmetry. By comparison at a leaf, any exterior face on oy must have tip p since yp is new, and likewise oz. For ox the only alternatives are tip p or a tip t with xt in conflict with xp.

If none of xp,yp,zp is old, all exterior faces are therefore inside the five-set on o,x,y,z,p. In fact a face avoiding B would need two of xp,yp,zp literally and so meet B. The only possible attachment to another block is op. If op is old we may cover the five-set by a minimum four-pair cover of the complete five-set containing op and save one via that other block. Otherwise connectedness leaves this five-set alone. It contains at least nine faces, contradicting criticality.

If xp is the only old leg, buy N(xp) in its block. Every exterior face avoiding B is then hit, since contact with just yp and zp would require a B pair. Any extra face oxt with t≠p is hit too. All remaining faces inside the five-set can be covered by a four-pair cover of the complete five-set including xp. Sharing xp saves one over the total budget. This last contradiction excludes three-leaf cones altogether.

## Remaining case

All old blocks are complete four-sets or the indicated five-sets. Each exterior face now has at most one old side by affordability. The closure of this last case is being investigated independently.
