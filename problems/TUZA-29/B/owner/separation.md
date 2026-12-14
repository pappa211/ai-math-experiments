# Separating the owners of a maximum packing

Mathematical draft, 14 December 2026. This concerns the smallest combined family failure H in [the reduction](../canonical-lift.md). Let h be its packing number. In particular τ(H)=2h, H is member-critical, its supported pairs occur at least twice, and every proper subfamily satisfies the packing inequality, with equality only for unions of the allowed blocks on disjoint pair shadows. We use [connectedness](../../proof/ClosedExtension/connected.md) of every H−T, the family avoiding all three sides of T. It has rank h−1 and cost 2h−3. A side is a pair of points.

Fix an arbitrary maximum packing P. Call its members owners. Put an edge between two owners when they share a point. This graph J is distinct from the graph on *all* members defined by sharing a pair.

If the members of H are partitioned into pieces with additive packing number, then each piece must be tight, by subadditivity of cover cost and the inequalities on proper subfamilies. Each piece is a union of allowed blocks in which every side may be bought in an optimum. Therefore distinct pieces cannot share a side, or we could save one. This contradicts connectedness of H for any nontrivial partition.

For a set A of owners write H[A] for all members using one or more sides of P, only on owners in A. Every member uses sides of P, and the owners whose sides occur in one member form a clique in J since any two of those sides meet. Also H[A] has rank exactly |A| by appending the remaining owners. Thus J is connected, since otherwise the H[A] for its components would give such a partition.

## Branches at a cut vertex

Suppose deleting T from J leaves at least two components A. The corresponding H[A] partition H−T. The sum of their costs is at least 2(h−1)−1. Hence either all are tight or all but one are tight. In the all-tight case, sharing a side saves one, so one must still consider this case. Call each allowed block in a tight H[A] a piece K, and let P_K be the owners it contains. Every P_K is a maximum of K by additivity of ranks inside H[A]. It uses all points of K, except possibly one z. The only possibilities for a missing point are a leaf of an odd cone and the fourth vertex of a complete four-set.

**Claim 1.** Every such K consists of three or four faces on four points, with a single owner wuv. Here w is the unique point of K in T, u,v are outside T, and the fourth point z lies on an owner in another component of J−T. Both wuv and zuv occur. No other owner of A uses z.

Indeed members of H outside K using a side of P_K must use a side of T as well. Otherwise they belong to H[A] and would have to lie in K by disjointness of the block shadows. There must be such a member, since otherwise a maximum on the rest of H combines with P_K and packing number is additive. Such a member witnesses a point w on both T and an owner of K. K has complete shadow and avoids T sides so this is the unique such point.

By connectedness of H−T some member of H−T outside K uses a K side. It belongs to a different component's family H[B]. It uses a side of an owner there, so it contains a point on both that owner and K. This point cannot lie on P_K and must be the single missing point z. In particular z is not used by any owner of A. Every such contact uses a side through z. A pair of leaves avoiding w,z of a cone has multiplicity one in H, since an outside member using it could involve neither a T side nor a side of another component's owner. This excludes cones with at least five leaves as well as a three-leaf cone with apex w. A five-point block would have no missing point. The only possibilities are therefore the four-point pieces claimed. The two points besides w,z are u,v. The side uv has no external contact, forcing both stated faces by its multiplicity. ∎

Without acyclicity, every owner in A is at distance one from T. Hence at most one component of J−T contains an owner at distance at least two from T. When the point-owner incidence graph of P is acyclic the owners in A all share one point w of T. Indeed if two owners in A sharing a point used different points of T, the three owners would form an incidence cycle. The points u,v of each owner then occur in that owner alone.

## Exactly one branch has deficit one

Two pieces K,K' from different tight components can share a side only when z of K is one of u',v' of K', and conversely z' is one of u,v. Both missing points are outside T and form that shared pair. Indeed the owner point sets are disjoint, every common side must contain both missing points, and each piece contains just one T point.

Suppose every component tight. Take the graph of pieces joined by shared pairs. It is connected by connectedness of H−T. It cannot contain disjoint edges since we could save two by making the two pairs of pieces buy their respective common sides. If one piece K has two neighbors they have owners using its missing point z, hence are in the same component of J−T and cannot share a pair. Thus there is no triangle in this graph. A connected graph with edges meeting pairwise and no triangle is a star. Remove the center's sole owner S as well as T. All the remaining pieces survive in their entirety since common pairs are never on either owner. The remainder is tight, contradicting [the two-member result](../../proof/ClosedExtension/double.md).

Consequently exactly one component B has τ(H[B])=2|B|−1, and the others are tight. All costs must add to the cost of H−T. No two tight pieces can share a side, and no minimum cover of H[B] can contain a piece side, or we could save one. Every tight piece shares a side with H[B] by connectedness of H−T.

## A cut count without a tight remainder

More generally suppose P has no nonempty proper Q⊂P for which H−Q is tight. Delete any nonempty proper set D of owners from J and let c be the number of remaining components. Each component A has τ(H[A])≤2|A|−1. Hence

    2h−3|D| ≤ τ(H−D) ≤ 2(h−|D|)−c,

so c≤|D|. In particular J has no cut vertex. When the incidence graph of P is a forest, connectedness and absence of cut vertices force one common point in all owners unless P is empty. Indeed two disjoint owners give an internal owner separating the unique incidence path between them, and three pairwise incident owners with no common point create an incidence cycle. A maximum through one point is impossible by [the fan result](../../proof/ClosedExtension/fan.md).

If a maximum P of a smallest combined failure has acyclic incidence graph, J has diameter at most three. A shortest path of length four would have a middle owner separating two components with an owner at distance two on each side, contrary to Claim 1. This proves a reduction of the acyclic case only.

## Acyclic packings and contacts at different cut vertices

Assume from here that the incidence graph of P on points and owners is acyclic. Suppose T,U are distinct cut vertices of J, with a tight branch at T not containing U and a tight branch at U not containing T. Let K,L be one four-point piece in each of these respective branches, with owners I=wuv, I'=zcd where w belongs to T and z to U. These owners are disjoint, with u,v,c,d used by no other owner. The following argument is used when the pieces are on different sides of the path between T,U, so w does not belong to U and z does not belong to T. This last condition is automatic since otherwise U would belong to the branch of I or conversely.

**Claim 2.** K and L cannot share a pair consisting of one of u,v and one of c,d.

Suppose they share uc. Then K has fourth point c and L has fourth point u. In particular L contains no point of T. Write B for the branch of J−T containing U and I'. It has deficit one since I' is at distance at least two from T. Put b=|B|. The only piece in the other branches of J−T that can use an L side is K. Indeed a common pair needs a point of an owner from those branches because any four-point piece there has just one additional point. Only u is such an L point, belonging just to I. The intersection of K,L on pairs is exactly uc.

Put F=H[B] with the members of L removed. Every external contact of F with L goes through z and uses a side of U. To verify this, relative to J−U a member using an I' side but no U side must already be in L. A contact through the fourth point u without any I' side or U side would require a side of a different owner in B. But no such owner uses u,c,d, and the only other possibility is a member of the same tight branch at U through a side of another owner containing z. Members of that branch outside L cannot use L sides by the block decomposition. This proves the assertion.

The face ucd of L thus extends any packing of F, so F has rank b−1. Since no optimum of H[B] can purchase uc, the cost of F is at least 2b−2. Otherwise an optimum of F and a two-purchase L cover containing uc would cover H[B] optimally or better. Hence F is a union of allowed blocks. It contains U, and all its contacts with L must be in the F block of U. The owners of B other than I' are a maximum of F, and none uses u,c,d. Each block misses at most one point in a maximum, so among these three points at most one occurs in the U block. There is at most one shared pair g, and L has no other external contact in H except uc, since T is disjoint from its point set.

If uc and g together do not cover L (including if g does not exist), a member avoiding all external contacts extends any packing of the family outside L. Rank additivity is impossible. If they do cover L, use this optimal cover of L, a K optimum containing uc and an optimum in the U block containing g. These two savings, supplementing with arbitrary optima of all other blocks, cover H−T for at most 2(h−1)−2. This contradicts the cost of H−T. ∎
