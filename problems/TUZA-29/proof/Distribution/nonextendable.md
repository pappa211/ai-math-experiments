# Adjacent obstructions at slack one

Ordinary argument. Frozen 2026-12-14. No formal verification.

For a family F of triples write ν for the most that can be packed with no common pair, and τ for the fewest pairs covering them. A member T is nonextendable if no maximum packing of F contains T. For a member T of F write R(T) for all members sharing no pair with T. Use the allowed blocks from B/canonical-lift.md. They have disjoint pair shadows, each complete on its own points. A block is a cone over all pairs of 2r+1 leaves (r≥1), all four triples on four points, or a five-point block with at most two triples omitted, any two omissions meeting in just one point.

**Local claim.** Let T=abc and suppose τ(F)≥τ(R(T))+3, with R(T) a union of allowed blocks. Given any member S=abx with x outside T, there is a member acy or bcy with y outside T and y≠x that can be appended *together with S* to a maximum packing of R(T).

**Consequence.** Suppose τ(F)=2ν(F)−1, all proper subfamilies satisfy the pair-packing inequality, and every proper tight subfamily is a union of allowed blocks. Then all nonextendable members of F are pair-disjoint. It suffices that each R(T) for a nonextendable T satisfies the inequality and, in the tight case, is a union of allowed blocks.

Indeed for a nonextendable T, ν(R(T))≤ν(F)−2. Buying the sides of T and using the inequality on R(T) shows
\[
  2ν(F)-4 ≤ τ(R(T)) ≤ 2ν(R(T)) ≤ 2ν(F)-4.
\]
So R(T) is tight and the local claim appends every S sharing a pair with T to a packing of total size ν(F).

## Local proof

Each single pair can be avoided by some maximum packing of its block. In a cone expose one endpoint of a marked rim or the leaf of a marked spoke. In a complete four-set take a face omitting a marked endpoint. In a five-set any two pair-disjoint members form a maximum packing. To avoid a marked pair, center at a point outside it and consider the three perfect matchings on the other four points, adjoining the center to each matched pair. At most one matching uses the mark and at most one is spoiled by omissions. If two omissions contain the center, the two omitted leaf pairs are complementary in the same matching.

Fix a point a of a block and a pair ax in it. Call another pair ay with y≠x forbidden if no maximum of that block avoids ax,ay. The whole set of forbidden pairs is contained in a minimum cover of the block. In a cone, at the apex all spokes except ax suffice and form a minimum cover. At a leaf, exposing that leaf avoids all incident pairs in the packing. In a complete four-set the triple omitting a avoids both pairs. In a five-set a packing avoiding ax and ay exists if the triple azw on the remaining two points z,w is present, as at least one of xyz,xyw is present and can be added. Thus at most one ay can be forbidden by the omission rule. A minimum cover containing that pair comes from a partition into two and three points putting its endpoints together. For the size claims, a cone cover omitting s spokes needs at least binom(s,2) rim pairs. Four points cost two by opposite pairs. Five points cost four. Three pairs on five points meet at most eight triples since two must be incident. Equality of eight requires exactly one incidence lost to overlaps, thus the three pairs form a two-edge path and a disjoint edge. Then the two missed triples share a pair, contrary to the omission rule.

Write R=R(T). No R block can contain two of a,b,c since its shadow is complete. Hence a member abx, acy or bcy uses at most one pair in each R block. For y≠x the members abx and acy are compatible. To fail simultaneous appending to an R maximum there must be an R block in which their pairs cannot both be avoided. This follows by the single-pair fact and independent choices in the blocks. Such a block must contain a,x,y since it cannot contain two of a,b,c. Therefore ay is forbidden for ax. Similarly a failure to append abx,bcy makes by forbidden for bx.

If all such appends fail, buy all forbidden ay and by within the old block budgets. The block through ax, if present, differs from the one through bx, and each of them can be chosen independently of the others. Add ab and cx. This covers T, every ab-page and every ac- or bc-page at x. Every other ac- or bc-page is covered by the forbidden pairs just purchased. Hence τ(F)≤τ(R)+2, a contradiction. A purchase outside the shadow can be discarded.

## Connection to weighted representation

For a minimum cover C and nonnegative prices a let F_t comprise the members T with some side c in C of price at least t. Then τ(F_t) is precisely the number of such sides, since a smaller cover would replace them in C. Thus the proposed weighted representation is a special case of
\[
  2\max_{M} \sum_{T\in M} w(T) \ge \int_0^\infty τ(\{T:w(T)\ge t\})\,dt,
\]
for arbitrary member weights w≥0. The latter is only a proposed sufficient condition.

For example when F has slack one as above and weights are 2 on a subfamily H of packing number one, 1 otherwise, a potential failure requires τ(H)=2 and every H-member nonextendable. The consequence rules this out since a pair-disjoint H of rank one has cost one. This step does not prove the representation for unrestricted weights.
