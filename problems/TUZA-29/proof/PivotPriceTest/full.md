# Full vertex cost on a saturated induced set

TUZA-29 working note. Ordinary argument pending independent review.

Let P be an edge-disjoint triangle packing of size n in a finite simple graph F, let C be a minimum triangle edge cover, and let J=F[S] be induced. Write A=J−C. Suppose

1. E(J) is contained in E(P), the union of the packed edge sets.
2. Every triangle outside P meets at least two members of P in edges, except possibly triangles sharing the base in S of a packed triangle not contained in S.
3. The ordinary vertex cover number b(A) is n.

Then τ(F)=ν(F)=n.

## Shape

Each packed triangle meets A in at most two edges, coverable by a single vertex. Hence all n must have a nonempty intersection with A. In particular each packed triangle has at least two vertices in S. If the intersection consists of two edges, call their common endpoint a center and call the edges rays. The two outer vertices are joined by a purchased side. Otherwise the intersection is one edge called a single. Neither endpoint of a single is a center, the singles are vertex disjoint and centers are distinct. Indeed any collision among these choices of covering point would use fewer than n points.

Call centers and single endpoints marked. For a triangle with two rays at least one outer vertex is unmarked. If both were marked, one could buy them as covering points for the other packed triangles to which they belong and skip this center. The two could not belong to the same other triangle since their common side is already packed.

A packed triangle not contained in S has a single xy as its base and an exterior vertex t. The only packed edges leaving S are the legs of these triangles. At each vertex of S there is at most one such leg, and then the vertex is an endpoint of the corresponding base. A triangle with at most one vertex in S cannot exist because it would meet at most one packed edge. Thus every exterior triangle has a side in J, and by hypothesis 2 any exterior triangle off the bases uses a packed leg. A base can have arbitrary additional pages.

## No internal triangle can have a single

Suppose xyz in P is internal with single xy, so xz and yz are purchased. Each purchase is needed on some triangle containing no other purchase. Consider such a witness for xz. It differs from xyz.

* In an internal witness xzh both xh and zh are active. Since x is a single endpoint and h is not y, xh must be a ray centered at h. The active side zh cannot be a single or another ray at h. Indeed a second ray at h would put xz in the packed triangle centered there. Thus z must be a center and zh a ray at z.
* In an exterior witness xzt a packed leg is needed, and x has none. Thus z is a base endpoint with leg zt.

The two witnesses for xz and yz must therefore be of the same kind. In the internal case, the centers h and h' obtained for x and y are distinct, since otherwise their packed triangle would contain xy. Now z has rays to two marked points, impossible. In the exterior case, the same leg zt is required twice, so xyt is a triangle meeting just one member of P. This contradicts hypothesis 2.

## Build a cover of size n

Buy all bases. For each packed triangle with rays cx,cz, buy xz unless a ray has an exterior triangle on it. In that event buy that ray, say cx. Indeed a triangle cxt needs the packed leg xt, so x is a base endpoint and z is unmarked. Thus only one ray here can have an exterior triangle. Furthermore xz then has no exterior triangle. Any such triangle would have to use the same xt, so czt would meet just one packed member, since neither c nor z has a packed leg. Consequently these purchases cover all exterior triangles, as well as P itself.

If an internal triangle remains, it has some old purchase xz that was moved to cx. Here x is a base endpoint, z unmarked. Write the third vertex as h.

* If xz is the only moved side, then xh and zh are active, and neither is a base since all bases were bought. Thus both are rays at h, so the triangle was its packed triangle, already covered.
* Three moved sides are impossible, since each joins a base endpoint to an unmarked vertex. Two moved sides leave a third side joining two base endpoints or two unmarked vertices. This side can only be active if it is a base, already bought.

Hence the n purchases cover F. This proves the claim.

## Application

Write N=ν(F), T=τ(F), k=max over maximum P of μ(J−E(P)), and c=min over minimum C of b(J−C). The target is T+c≤2N+2k.

For k>0 choose P attaining k. The graph J−E(P) is triangle-free. Any nonempty triangle-free graph has b≤2μ−1. In a maximum matching one endpoint of a given matched edge has no unmatched neighbor, as a common neighbor gives a triangle and distinct neighbors give an augmentation. Omit this endpoint from the set of matched vertices. The packed triangles contribute at most N further covering points. Thus c≤N+2k−1.

For k=0 every maximum P packs all edges in J, and c≤N. If c=N, every minimum C gives b(J−C)=N. Every packed triangle then has at least one edge in J. An outside triangle must meet a packed member, since P is maximum. If it meets just one member, the one-for-one exchange cannot expose any edge of J. Thus that member has only one edge in J, the shared edge, and this is the base of an exterior packed triangle. This verifies hypothesis 2. The claim gives T=N.

Consequently the target holds for every F with T≤N+1. If it fails in general, then T≥N+2.
