# Every triangle residual is connected

Private ordinary proof, 14 December 2026 UTC. No formal verification. Let H be a smallest failure of the combined inequality and canonical classification. Use the reductions in B/canonical-lift.md and B/rank-neighbor.md. In particular H is connected via shared sides, has rank h and cost 2h, every side has multiplicity at least two, every two sides can simultaneously be avoided by some maximum, and every proper subfamily satisfies the inequality with equality only on allowed block unions with pair-disjoint complete shadows.

**Claim.** For each T in H the family J of members sharing no side with T is connected via shared sides.

By the reductions J has rank h−1 and cost 2h−3. Thus exactly one component has deficit one and all other components are tight. It suffices to exclude any tight component K. Denote the remaining members of H, including T, by H₀.

Every contact of H₀ with K (an H₀ member using some K side) must use a side of T as well, since no other component of J shares a side with K. The complete shadow of K contains at most one point of T, meaning at most one point of T occurs among the points of K. Since H is connected, there must be a contact. It follows that this common point exists, say T=zpq with z in K, and every contact is zpi or zqi for a point i of K other than z. Thus the only shared sides with K are spokes zi. In particular any packing uses at most two of these sides in H₀.

An allowed cone with three or more leaves has a pair of leaves avoiding z, so that side occurs just once in H, impossible. A complete four-point block admits a maximum missing z altogether, hence has additive rank with H₀. More generally additive rank is impossible here. Indeed the inequality on the two proper subfamilies and subadditivity would force both to be tight. Their covers can then both optimally purchase a shared side by the block description, saving one in their union.

The only remaining possibility is a five-point block K with four points besides z. It has rank two. Any packing of H₀ extends by a K member avoiding z, since at least two of the four triples not using z are present. Hence H₀ has rank h−1, using nonadditivity. Every maximum of H₀ must use two K spokes which cannot simultaneously be avoided in a K maximum. Indeed any single side is avoidable in K. For two spokes za,zb the simultaneous avoidance fails exactly when zcd is omitted, with c,d the remaining points. A two-packing must use all five points, and if zcd is present at least one of abc,abd can be added. Thus at least one such obstructing pair occurs in an H₀ maximum, say za,zb with zcd omitted.

Choose a maximum of H avoiding za,zb. It contains at most one K member, hence uses an H₀ maximum avoiding these spokes. Its two obstructing spokes must be zc,zd. Thus zab is also omitted, every one of the four spokes has an outside contact, and every H₀ maximum uses one of the two obstructing pairs in full.

Let L consist of the members of H₀ using neither za nor zc. Its rank is at most h−2 since these sides together meet every H₀ maximum. Its cost is at least 2h−4. Indeed an L cover supplemented by za,zc,ac,bd covers H, as the only remaining possible K member at z uses bd and the four points off z are covered by opposite pairs ac,bd. Hence L is tight by the inequality on proper subfamilies.

But L contains T and a contact through each of zb,zd. Both contacts share a side with T. By the tight classification the corresponding component has complete shadow, so bd is supported in L. This is impossible because no member of H₀ can use a K rim. This proves the claim.

For comparison, the single-side residual H minus all members through a fixed pair uv is connected by an easier argument. It again has a unique deficit-one component and otherwise tight blocks. Each deleted uvx must have both ux,vx in one surviving component, since a single side can be avoided in each component by the rank border. No tight block can contain both sides when uv is missing. Connectedness of H then leaves only the active component.
