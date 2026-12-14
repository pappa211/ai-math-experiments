# Further necessary conditions at a cut of the owner graph

Ordinary deduction, 14 December 2026. Conditional on the hypotheses and conclusions of [separation.md](../../B/owner/separation.md), the no-blocker and member-with-one-avoidance reductions, and the [double residual theorem](../../proof/ClosedExtension/double.md). This note does not assume acyclic incidence. It does not exclude cuts in general.

Let T be a cut of an arbitrary maximum P at a smallest combined failure H of rank h. Let B be the unique component of J−T with a deficit in its assigned family. Fix one block K from a tight branch A. Write T=wab, K on w,u,v,z with owner wuv and fourth point z in the packed support of B outside T. Its members include wuv,zuv and at least one of wzu,wzv. The side uv occurs only in wuv,zuv in H.

## The external contacts through w

Each of wu,wv,zu,zv must have an occurrence outside K, as in the previous [tight branch note](../../proof/Family/TIGHT_BRANCH.md). For example without an external occurrence on wu, the whole side-neighborhood of wuv is hit by wv and uz, a forbidden blocker of maxima. Interchange u,v and use the same argument on zuv for the other sides.

Every member outside K on wu or wv uses a T side, so is of the form wau,wbu or wav,wbv. **After exchanging a,b, the only two are wau,wav.** Otherwise e.g. wau,wbv both occur. Replace T and K's owner by wau,wbv,zuv and keep all B owners. In the other tight blocks choose maxima avoiding au,bv. No block sees both, because it would contain a and b. The other possible marks wu,wv,zu,zv,uv are K sides, so no other tight block sees them. No retained B owner sees any of these marks or au,bv since neither u nor v is on a B owner. The resulting packing augments, impossible.

Moreover neither abu nor abv is present. If abu occurs insert abu,wav,zuv instead of T and K's owner. The marks to avoid in the other tight blocks are au,bu,av. No block can contain two since it cannot contain ab or uv, by completeness of its shadow. The same augmentation works, and interchange u,v for abv.

Consequently a is on an owner in J−T. Indeed au and av have additional occurrences outside wau,wav by multiplicity, and these are in H−T. If a is outside the B support, the additional occurrences must be in tight blocks at a. Each such block has its fourth point in B, so its owner contains a and the respective u or v. In particular it is in A. These are two distinct neighboring owners of K's owner.

More precisely, every time two tight owners share a nonterminal u, they attach at different T points w,a. Their respective external occurrences on wu and au must both be wau, since abu is absent. Thus the contact side is wa for both blocks. A fixed T point and nonterminal determine at most one packed owner, and B uses some point of T, so no third tight owner can contain u. For the owners whose second T point a lies on a tight owner, adjacency by a common nonterminal therefore gives disjoint alternating cycles of even length at least four. Each has degree two in that graph because both nonterminals are shared, and no two owners share both. Other tight owners can lie in the same branch through a common terminal. If the second T point a belongs to B, neither u nor v lies on any other packed owner.

A useful additional restriction holds when w,a both belong to tight owners. Every page wbt or abt off T has bt in a B owner. Indeed t is outside K by the first two conclusions. For wbt insert wbt,wau,zuv instead of T and K's owner. The potentially troublesome sides off K and T are wt,au,bt. The first two cannot occur in a common tight block since it would contain both w and a. The last is in no tight block as b must be the T terminal in B. Thus bt has to be packed in B or an augmentation works. For abt choose one of wau,wav so its a-leg and at lie in different tight blocks whenever both supported. This choice is possible because au and av never lie in the same other block. The same augmentation applies.

## Exact residual costs

Write H−s for deletion by a side and H−X for deletion of the side-neighborhood of a member X. Define
```
F = H−wuv
R = (H−wa) with all members of K removed
W = R−zu−zv.
```
Then R=F−wa. Put q=2h−3. The family R has rank h−1 and cost q. For rank, H−wa has rank h by one-side avoidance. The face wuv extends any packing of R and a packing in K has size at most one. For cost, H is covered by wa, two purchases for K, and any R optimum. Conversely R is inside F of cost q. No optimum of R buys a side of K, since it could be bought again in K saving one from 2h. In particular R−zu and R−zv separately retain cost q.

A maximum of H containing zuv while avoiding wa exists by the single-member extension with one forbidden side. Removing zuv gives rank h−1 for W. **Every maximum in W uses au and av.** If it avoids au, append zuv,wau. The only other relevant sides are wa,wu,zu,zv,uv, all absent in W. Use wav for av.

In addition
```
W−au = H−zuv−wau
W−av = H−zuv−wav.
```
In fact zuv eliminates every K face, the side wu outside K occurs only in wau, and analogously for wv. The double residual theorem yields cost at most 2h−5 on the right. On the other hand W plus the four purchases wa,uv,zu,zv covers H, so W costs at least 2h−4. Consequently
```
τ(W) = 2h−4,    τ(W−au) = τ(W−av) = 2h−5.
```
The latter two families have rank h−2 by simultaneous extension of two compatible members.

Also τ(F−au−zu)=τ(F−av−zv)=q. For the first, restoring au,zu,wv covers everything deleted from H. For the second use av,zv,wu. Both have rank h−1 by the proper-family inequality. In the first every maximum uses wa or zv, since simultaneous avoidance leaves W−au, and similarly in the second every maximum uses wa or zu.

## Remaining obstruction

The two sides zu,zv are unpurchasable in every R optimum, but deleting them together lowers cost by one. This is a real distinction in covering problems. Two triples sharing only one side have cost one and neither of their private sides can be bought optimally. Removing one such side from each triple empties the family. Passing to a critical restriction of R does not fix this, since an optimum there need not pay for omitted members. Thus this route leaves a deficit-two family W with two incident compulsory sides, outside the hypotheses of the known deficit-one classification.
