# C2 independent review, frozen before reading the proposed proof

## Claim and scope

Let \(P\) be a maximum edge-disjoint triangle packing in a finite simple \(K_4\)-free graph. For every \(T\in P\) suppose a triangle meets \(E(P)\) exactly in an edge of \(T\). Then a subset of \(E(P)\) of size at most \(2|P|\) hits every triangle. The private witnesses can overlap, and a triangle with all three edges packed is allowed.

**Verdict.** I obtain a proof from these hypotheses. In fact a packing admitting no exchange of \(k\) packed triangles for \(k+1\) for \(0\leq k\leq 5\) suffices, given the private witnesses. An exchange here requires the incoming triangles to be disjoint in edges from each other and from the retained packing. All arguments below are independent of the submitted proof.

## Independent proof

A *free* edge lies outside \(E(P)\). A private triangle of \(T\) has just one packed edge, belonging to \(T\). All private triangles of \(T\) use the same packed edge. Indeed, two using distinct edges could replace \(T\) unless they overlap in an edge. Such an overlap would force their vertices outside \(T\) to be equal and adjacent to all three vertices of \(T\), giving \(K_4\). Call the common edge the base, its opposite vertex the apex, and the other two edges the limbs. Fix any one private triangle \(U_T\) per \(T\) and call its vertex off the base the helper. Each limb points from the apex to the base endpoint it contains.

Here are two useful elementary observations.

1. If different packed triangles \(T,S\) meet at \(p\), the helper of \(T\) cannot be on \(S\). It cannot be \(p\) or any vertex of \(T\). For another vertex of \(S\), the edge to \(p\) is packed, impossible if \(p\) is on the base of \(T\). If \(p\) is the apex, this vertex would complete a \(K_4\) with \(T\). Thus \(U_T,U_S\) can share an edge only if both bases contain \(p\) and both helpers are the same, in which case they do share the edge from \(p\) to the helper.
2. If a triangle \(V\) contains two packed edges from different owners \(T,S\), the owners meet at the vertex shared by these edges. No private triangle of \(T\) uses a free edge of \(V\), since that edge would require the helper of \(T\) to lie on \(S\). This also holds with \(T,S\) interchanged.

Include all bases in the cover. Any remaining triangle \(V\) must contain two or three packed limbs of different owners. Zero violates maximality, one contradicts the base definition, and two edges from a single owner determine that owner. If all the corresponding private triangles were pairwise edge-disjoint, replacing the owners by them and \(V\) would improve the packing, by observation 2 and avoidance of the bases. Hence two private triangles overlap. By observation 1 the two corresponding limbs both point into the same vertex of \(V\). There is just one such pair, because the sum of indegrees is at most three. Call these two the paired limbs of \(V\). For each \(T\) mark every limb that occurs in a pair. A doubly marked \(T\) has both limbs marked. This designation only refers to membership in the pair and ignores any third limb.

**Key restriction.** If \(T\) is doubly marked, any witness using a paired limb of \(T\) with a packed third edge has that edge directed into the apex of \(T\). Two witnesses at opposite ends of \(T\) cannot both have a free third edge.

To prove this, write \(T=pqa\) with base \(pq\). Use the given \(V_1=pac\) at \(p\) and choose \(V_2=qae\) at \(q\) witnessing the opposite mark. Denote their other paired owners by \(S=pbc\) with base \(pb\) and \(R=qde\) with base \(qd\). Their private triangles are \(pbx,qdx\) with the same helper \(x\) as that of \(T\), by observation 1. The owners \(S,R\) are distinct, since otherwise they would both contain \(p,q\). All vertices \(p,q,a,b,c,d,e,x\) are distinct. In detail, \(c\) cannot be adjacent to \(q\) since \(c\) touches both \(p,a\) of \(T\), and \(e\) cannot be adjacent to \(p\) for the symmetric reason. This excludes \(c=d,c=e,e=b\). If \(b=d\), then \(p,q,b,x\) induce a \(K_4\). The other distinctions follow from edge-disjointness and the helper property. Also \(x\) touches none of \(a,c,e\), since it touches both base endpoints of each corresponding owner.

Let \(D\) consist of the distinct packed owners of \(ac,ae\) when those edges are packed. They lie outside \(T,S,R\), and each such edge is a limb. Remove \(T,S,R\) and the members of \(D\). Try inserting
\[
V_1,\quad V_2,\quad U_S,\quad U_R,\quad \{U_W: W\in D\}.
\]
This gives \(4+|D|\) candidates against \(3+|D|\) removals. They avoid the retained packing. The first four are pairwise edge-disjoint by the vertex distinctions. Each \(U_W\) avoids \(U_S,U_R\) since it cannot contain \(x\). Indeed \(W\) contains \(a\) and one of \(c,e\), neither adjacent to \(x\), so its third vertex is not \(x\) and its base contains a nonneighbor of \(x\). The only other edges of \(U_S,U_R\) are their packed bases. Each \(U_W\) avoids the packed limbs of both \(V_i\). 

Now exhaust the possible collisions.

* If both third edges are free, then \(D\) is empty and we have an augmentation.
* If exactly one is free, say \(ae\), write \(W=acf\) for the owner of \(ac\). The only way the augmentation can fail is for \(U_W\) to use the *opposite* free edge \(ae\). Since \(ae\) is free, \(e\) cannot lie on \(W\). Thus \(U_W\) has helper \(e\) and its base contains \(a\). Consequently \(ac\) points into \(a\), as claimed.
* If both are packed with the same owner, then \(D\) has one member and its private triangle misses both limbs, giving an augmentation.
* If they have distinct owners, their private triangles must collide. Since these owners meet at \(a\), both bases contain \(a\) by observation 1.

This proves the restriction.

**Choosing limbs.** A paired witness \(V=pac\) with *free* \(ac\) might have both \(T\) and \(S\) doubly marked. If so, each of them has on its opposite side a witness with a packed third edge directed into its own apex. Choose the limb at a free paired witness whenever such a witness exists. Outside this case choose the sole mark for a singly marked triangle and any limb for any other triangle. This is unambiguous by the key restriction. Every witness with free third edge is hit. For a witness with packed third edge, its paired owners cannot both be doubly marked, since the third limb would have to point to two different apices. At least one owner is singly marked, and that mark was chosen. Thus all triangles are hit with one base and one limb per packed triangle, as required.

## Adversarial checks and significance

An attempted shortcut would rule out free witnesses at a doubly marked owner entirely. The exchange argument alone does not do this. The private triangle of an auxiliary owner can use the *other* witness's free edge, even though each private triangle avoids its *own* witness. The weaker restriction and priority rule avoid relying on that stronger assertion. The coincident third owner case and the case when private triangles of nonintersecting owners coincide on a free edge are handled explicitly above. No restrictions on disjointness of all private triangles enter the proof.

The argument is local and potentially useful toward a reduction. It inherently uses a private witness for *every* paired owner and every auxiliary owner. A bare packed triangle can eliminate the surplus of one in the exchange, even when it appears only as the auxiliary owner of a third edge. A maximum packing of an isolated triangle already fails the private hypothesis. Removing entire bare triangles with all three edges in the cover would also exceed the target budget without savings elsewhere. The proof therefore does not supply a direct reduction to unrestricted Tuza, even in the \(K_4\)-free case. With \(K_4\)'s allowed, the unique base assertion and the shared-helper observation can fail immediately. Any claim of novelty or of an advance over the strongest literature still needs a separate check.
