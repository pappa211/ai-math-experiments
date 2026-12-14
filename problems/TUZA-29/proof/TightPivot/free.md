# Strictness at a free edge after a matching saturates the remaining cost

TUZA-29, 14 December 2026. Pure proof, pending independent check.

Let F,A be finite simple graphs on the same vertex set, with A triangle-free and uv an edge of A absent from F. Put D=A−u−v, retaining u,v as isolated vertices. Use the notation of [the apex note](../ApexBridge/separated.md), so t=τ(F), b(A) is vertex-cover number and

    p(F,A)=max {|M|+ν(F−M) : M a matching in A}.

Suppose b(D)=m is attained by a matching M of size m in D. Assume R=F−M satisfies ordinary Tuza, and that in case of equality every triangle component of R is a complete graph on four or five vertices.

**Claim.** We have t+b(A) < 2p(F,A).

In particular this applies to a least strict failure of the separated bound with b(A)−μ(A)=1, after deleting from the old graph one edge uv of any maximum active matching. Indeed the standard least-failure reduction gives t+b(A)=2p+1, t drops by one when the edge is deleted from F, and b(A−u−v)=b(A)−2. The remaining matching then saturates the remaining cover cost. The new pair has the same rank p by minimality and monotonicity. The ordinary residual in the claim is the original F minus a maximum active matching, a proper subinstance. This implication is conditional on the stated classification of its tight cases.

## Bare pages

Write h=ν(R). The inequalities

    2p(F,A) ≥ 2(m+1+h) ≥ m+2+τ(R)+m ≥ b(A)+t

follow by using the matching M plus uv, by ordinary Tuza in R, and by restoring the endpoints u,v and the edges of M. Suppose all three are equalities. Then R has the stated complete triangle components, called blocks, with any two meeting in at most one vertex. Also t=τ(R)+m, so every edge of M belongs to F. For each e=ab in M, call any triangle abw of F a page of e. Its legs aw,bw belong to R. A page is bare if neither leg is in a triangle of R.

Each e has a bare page. Indeed, any block of R can contain at most one leg among all pages of e. It cannot contain a and b together since ab is absent in R. If it contains aw and az for distinct page tips w,z, then bwz is a triangle of R touching the block at wz. This forces b into the block, a contradiction. Every single block edge can be purchased in some minimum cover of the block. On four vertices buy two opposite edges, and on five vertices buy the internal edges of a partition into parts of sizes two and three. Consequently if every e-page had a leg in some block, independent optimal purchases on the blocks could pay all e-pages. Adding M except e would save one in the old cover, impossible.

Choose one bare page per matching edge eᵢ, with tip tᵢ. A matched point is an endpoint of some eᵢ. Two indices i,j are mutual when tᵢ belongs to eⱼ and tⱼ belongs to eᵢ. Mutual pairs are disjoint. Two chosen pages for distinct indices can only share an edge when their indices are mutual.

## Paying for D

Every D-edge outside M is subject to these rules.

* An edge joining an endpoint of eᵢ to an unmatched point w requires tᵢ=w.
* An edge joining eᵢ to eⱼ requires tᵢ in eⱼ or tⱼ in eᵢ. If only the first holds, the edge must use tᵢ.

Indeed, in any violation remove from M the one or two touched matching edges. Add the D-edge and the chosen pages of the removed indices. They are compatible in the cases stated. The pages use no supported R edge and an R maximum can avoid the single new D-edge. This yields size m+h+1 for D, and appending uv contradicts p(F,A)=m+h+1. No edge can join two unmatched points since M is maximum.

An edge between distinct nonmutual indices, or between a matched and an unmatched point, can thus be assigned to the index whose tip it uses. Each index receives at most one such edge, since its tip cannot be adjacent to both its endpoints in the triangle-free graph D. Mutual indices receive none. A minimum cover of D can be chosen as follows.

* For each nonmutual index, choose its endpoint on its assigned edge, if any. If none, choose either endpoint.
* On each mutual pair choose two vertices covering all its internal edges. These four vertices span a triangle-free graph containing two disjoint edges, hence are bipartite with both parts of size two. Either part may be used, so any one prescribed vertex can be chosen.

This buys one vertex per matched edge. The choices for different groups are independent. In particular any index with tip u or v can choose either endpoint freely, since D contains no edge at u or v.

## Restoring the two stars

Write X=N_A(u) minus v and Y=N_A(v) minus u. These are disjoint independent sets. No optimum cover of D can contain all of X, since adding just v would contradict b(A)=m+2. The analogous statement holds for Y.

Call x in X available if it is unmatched or its index has tip different from u. Define availability for y in Y analogously with v. Both sets have available points. Otherwise all points of one set could be bought by the free endpoint choices just described, using independence.

Choose any available x,y. Replace the matching edges touched by x or y by their chosen pages, and add ux,vy as active edges. These pages avoid both new edges by availability, also when x and y lie on the same matching edge. If the pages are disjoint, they work with an R maximum avoiding ux,vy. Indeed those two edges cannot both lie in the same block because uv is absent from F, and each individual edge is avoidable in its own block. This would give size m+h+2, impossible.

Thus every available x,y lie on distinct mutual indices. Fixing one available y shows that all available points of X lie on the single matching edge mutual with its index. By independence X contains just one such point. We may buy this point on that mutual pair, and buy every other point of X using the free choices at indices with tip u. This contradicts the impossibility of buying X, proving the claim.

## A second strict case

Suppose instead that t=ν(F) and that (F,D) is tight. No hypothesis about a matching saturating b(D) is needed here. If (F,A) is tight too, then b(A)=b(D)+2 and p(F,A)=p(F,D)+1 by appending uv. Fix a maximum old packing Q and let B be D with all edges of its triangles deleted. Then

    ν(F)+2μ(B) ≤ b(D) ≤ ν(F)+b(B).

The first inequality takes an active matching of B alongside Q. The second uses that each triangle meets D in a star, possibly empty. Any nonempty triangle-free graph has b(B)<2μ(B). To see this, take any maximum matching. The two endpoints of one matched edge cannot both have unmatched neighbors, since equal neighbors would yield a triangle and distinct ones an augmentation. Thus at least one endpoint can be dropped from the cover of all matched vertices. We conclude B is empty and b(D)=ν(F). Every triangle of Q must carry a nonempty D-star, and picking one center of each gives a minimum cover.

If every ux with x in X were packed by Q, then each such triangle carries its D-edge at x, since u is isolated in D. Choosing x as its center for every such triangle would buy X, impossible. Thus some ux is unpacked. Similarly some vy with y in Y is unpacked. These give a matching and can be appended to Q. Since p(F,D)=ν(F), this contradicts the asserted tightness of (F,A).
