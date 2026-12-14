# Prescribing three members of a link matching

Ordinary proof, 14 December 2026. Work at the smallest combined failure H as in connected.md. Take any three members
\[
 T=xab,\qquad S=xcd,\qquad U=xuv
\]
with the seven letters distinct. Thus they correspond to a matching of three edges in one link, which may itself be arbitrarily large.

**Claim.** If T,S,U do not extend together to a maximum, then each pair, say T,S, satisfies
\[
 \tau(H-T-S)=2h-6.
\]
Equivalently for each pair the union of its six sides is contained in a minimum H cover. The covers need not be the same for the three pairs.

## The active component

Let F=H−T−S. By the known extension of any compatible two members its rank is h−2. The cost lies between 2h−6 and 2h−4. Tightness is excluded by double.md. Suppose for a contradiction the cost is 2h−5. The member U is nonextendable in F, so by proof/Distribution/classification.md it lies in the special component W of two cones on U, with disjoint nonempty odd tip sets, plus the allowed optional faces when a tip set is a singleton. The other components are ordinary allowed blocks.

Each point of W other than x is adjacent to x in its shadow. Thus no a,b,c,d occurs in W. Consequently any member outside W sharing a side with W must share a side with T or S and therefore uses a spoke at x, with its other two points one in W and one in {a,b,c,d}. No W side off x gains any occurrence this way.

A cone of W with at least three extra tips would have a pair of those tips used only once, impossible by minimum side multiplicity. Hence there are two singleton tips, say y,z. For each missing optional fourth face, the corresponding tip would have two incident sides used only once in W, at least one not at x, also impossible. Thus W consists of all seven faces on x,u,v,y,z avoiding yz.

## Deleting two spokes

Write H₀ for H with just the members of W removed. W costs three and contains members avoiding x, so
\[
 2\nu(H_0)\ge\tau(H_0)\ge 2h-3,\qquad \nu(H_0)\le h-1.
\]
Hence every H₀ maximum must use both spokes of at least one of
\[
 \{xu,xv\},\qquad \{xy,xz\}.
\]
Otherwise at least one spoke of each pair is free, say xu,xy. Append xuy and uvz. The latter member has no outside contact, and uy cannot be used outside W either. This would give h+1 members.

Conversely a maximum of H avoiding xu,xv can use at most one W member, since all W members at x require u or v and any two W members off x share uv. Hence there is an H₀ maximum using xy,xz. Likewise a maximum avoiding xy,xz can use at most one W member, since the only W member at x then possible is xuv and all members off x use uv. Thus an H₀ maximum uses xu,xv. In particular all four spokes have outside contacts.

Now put L=H₀ minus all members using xu or xy. Its rank is at most h−2 by the preceding obstruction. Its cost is at least 2h−4. Indeed restore xu,xy and add uv,vz. These cover all W members, since the only W member at x avoiding xu,xy is xvz. Therefore L is tight by the inequality, and its components have the allowed block description.

There are members of L using xv and others using xz, since the outside contacts use just one W spoke each. They lie in different L blocks. Otherwise the complete shadow of that block would include the W rim vz, impossible in H₀. Hence a minimum L cover can buy xv and xz together. Add xu,xy and uv. This covers H for only 2h−1, a contradiction.

This proves the claim. In fact the argument excluding 2h−5 for a bad three-member fan does not use the exclusion of 2h−4. At the latter value F would itself be a union of allowed blocks, in which every member extends. Thus one may use the three-fan conclusion independently of double.md.
