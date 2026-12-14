# Independent statement-first argument

TUZA-29. The argument below precedes opening the two target notes or any campaign mathematical material. Source is the investigator's stated problem alone. Status is an ordinary proof under its residual hypotheses.

Write bad for a member belonging to no packing of maximum size. Let T=abc be bad. Its residual R has packing number at most n−2. Adding ab,ac,bc to any cover of R shows
2n−4 ≤ τ(R) ≤ 2ν(R) ≤ 2n−4.
Thus n≥2, every bound is sharp, and the given block decomposition applies. For each pair ij in T there is at least one outside point x with ijx in F. Otherwise two pairs with a minimum cover of R suffice. Let S_ij denote all such outside points.

Each block has complete pair shadow on its points, including the five-point case where at least one of three triples through any pair persists. Hence each block of R contains at most one point of T. Every block is connected by shared pairs. For five points, two present triples not already adjacent meet at a point and have four possible intermediate triples through that point, at most two missing. Thus the decomposition agrees with the components for adjacency by shared pairs.

## Avoiding two spokes

Block packings and covers add independently because the shadows are pair-disjoint. Each block admits a maximum packing avoiding any specified pair, and a minimum cover containing any specified pair in its shadow.

* In the odd star a maximum packing matches all but one leaf, so one may leave either chosen leaf unused. With 2r+1 leaves, take all but one apex pair for a cover of size 2r, or omit two apex pairs and include the corresponding leaf pair. The packing size is r.
* On four points take one triangle, and cover with two complementary pairs.
* On five points, to avoid bx choose a present bUV from the three choices U,V on the other three points. With Y the remaining point, at least one of UxY,VxY is present because two omissions cannot share xY. This gives a packing of size two. A larger one would use nine pairs leaving a single edge uncovered, impossible by parity of vertex degrees. A cover of size four containing a given pair comes from all internal pairs of a partition into groups of size two and three.

These covers are minimum by equality on R, additivity and the displayed individual upper bounds of twice each packing number.

Fix b in T and an outside x. There exists a minimum cover of R covering the pair by for every outside y distinct from x such that no maximum packing of R avoids both bx and by. Here covering a pair means including that very pair in the cover. If there is such a y, the two pairs must be in the same block. In a star with b a leaf, leave b unused, and on four points use the triangle opposite b, excluding both cases. In a star with apex b simply take every apex pair except bx. In a five-point block failure to avoid bx,by requires the triple bUV on the remaining two points U,V to be omitted, by the packing construction above. For fixed x at most one y works, since two candidate omissions would share b and another point. A minimum cover containing that one by exists. No choices are required outside the block containing bx.

Now suppose abx is also bad. For y in S_bc other than x, abx and bcy are pair-disjoint. A maximum packing of R avoiding both bx and by could also avoid ax and cy by choosing the other blocks independently, since the three points of T lie in separate blocks whenever involved. This would extend abx to size n. So all such by can be included simultaneously in a minimum cover of R. Likewise for az with z in S_ac other than x. The two block choices are independent. Adding ab and cx covers F for cost 2n−2, a contradiction. Hence bad triples are never adjacent.

## Two nonadjacent bad triples

Suppose T and U are distinct and bad with at most one common point. Let P be the block of R(U) containing T, and Q the block of R(T) containing U. Neither can be a five-point block. In P the pair complementary to T would have at least two present extensions by points of T, both lying in R(T). They must be in one block of R(T), whose complete shadow then contains a pair of T. Interchange T,U for Q.

If T and U are disjoint, every neighbor of T lies in P. A star P misses all outside extensions of the pair of T opposite its apex, contradicting the nonempty sets S_ij. A four-point P can be covered by two pairs, so adjoining those to a cover of R(T) contradicts τ(F). This leaves only T=abc and U=ade with b,c,d,e distinct.

All extensions bcx in F other than T belong to P. Consequently P is either on four points, or is an odd star with apex b or c. Similarly Q is on four points or has apex d or e. Both P and Q meet the opposite distinguished triple in a alone, by completeness of shadows. Put D=R(T)∩R(U). Removing all members sharing a pair with T from R(U) changes only P. On four points the block disappears. In the star one deletes two leaves and retains a smaller odd star or the empty family. In either case the packing number drops by one. The analogous operation in R(T) changes only Q, so ν(D)=n−3. The remnants of P and Q, if nonempty, are distinct components of D. Indeed any retained P member contains its apex b or c, absent from Q. Denote the other components by H, taking their union. Thus
ν(H) + ν(P) + ν(Q) = ν(D)+2 = n−1.
Every H component is still a full original block, as seen by either decomposition of D. Its shadow is disjoint from both P and Q by using the decomposition through R(U) and the one through R(T), respectively. In particular H blocks contain at most one point of each of T and U.

The only members outside H,P,Q meet both T and U in pairs, hence are aij with i in {b,c}, j in {d,e}. Regard ij as a bipartite graph. If no two edges are disjoint, they all meet one point (vacuously so when empty). Choose the minimum cover of the corresponding P or Q to include the pair joining that point to a. This covers all remaining triples as part of a cover of cost 2(n−1), impossible.

Otherwise take two disjoint edges ij,kl. Choose maximum packings of P,Q omitting a entirely, using the opposite triangle on four points or leaving the leaf a unmatched. Choose a maximum packing of H avoiding ij,kl. Each H block sees at most one of these two pairs. These choices together with aij,akl form a packing of size n+1, another contradiction. This proves uniqueness.

## Sharpness and strategic scope

Take abc and all six triples extending ab,bc,ca by d,e. Then abc has empty residual. There are two compatible wings and no three, by the two possible outside points. A two-pair cover cannot hit all six wings since each pair hits at most two of them. The three central pairs suffice. Every wing extends, so exactly one bad triple occurs. This family need not be the full triangle family of its shadow.

For a graph viewed as its family of triangles, pair covers and packings give precisely edge covers of triangles and edge-disjoint triangle packings. The proved implication concerns families with one unit of slack and classified residual equality cases. Its use in induction requires both residual bounds and classification in the relevant category. Even if these premises hold, the claim by itself excludes no family with τ>2ν.
