# Independent statement-first review of the canonical-block reduction

Private TUZA-29 review. Frozen before reading any proposed proof, prior results, or other reviews. The problem statement is as supplied by the coordinating agent. This is an ordinary mathematical argument, without Lean verification.

**Verdict.** My independent argument establishes the proposed reduction. It leaves open the existence of a noncanonical connected critical tight family with universal simultaneous two-pair avoidance. All conclusions about the unrestricted inequality below are conditional on what this reduction establishes.

## Setup and the smallest obstruction

Write s(H) for the pairs in H and use the stated meanings of ν, τ, critical, tight and connected. An optimal packing avoids a pair if no packed triple uses that pair. A block will mean one of the residual families listed in the brief, allowing the stated augmentations.

Every shadow pair of a critical family belongs to a minimum cover. Delete a triple containing it, cover the remaining triples optimally, and restore the pair. Both optima add over families with disjoint pair shadows. A canonical cone on 2r+1 leaves has ν=r by matching leaves and τ=2r. Indeed choosing s apex spokes leaves at least binomial(2r+1−s,2) individually necessary leaf pairs, while 2r spokes suffice. Deleting one triple permits leaving off its two spokes. On five points the specified eight-triple family has ν=2 and τ=4. The packing upper bound follows since three triples meeting pairwise in at most one point span at least six points. For a packing, with missing 012 and 034, use 013 and 024. Three pairs cover at most eight triples of the full five-set. Equality requires exactly two pairs meeting, with the third disjoint from both. In that case the two uncovered triples have a common pair. This follows by counting the three triples through each selected pair, noting that a triangle of three selected pairs loses two by overlap. Four pairs inside a partition into sets of sizes 2 and 3 cover all triples. Conversely two omitted triples with a common pair, say abc and abd, permit the three-pair cover ae, be, cd. Among any three omitted triples two have a common pair since their complementary pairs cannot all be disjoint. This proves criticality of the eight-triple family, and shows that every critical family of cover number four supported on five points is of the specified type.

Any listed block has full pair shadow on its support. Each pair belongs to some minimum cover, and each pair is avoided by some maximum packing. On four points a complementary pair of edges covers the entire four-set and each individual pair misses a cone triple. On five points use a 2+3 partition for covers and the packing check below. On larger cones one may use all but one spoke, or all but two spokes plus the edge between the two omitted leaves. A maximum matching can leave any one leaf unused.

If a tight family K contains a canonical critical subfamily J with τ(J)=τ(K) and ν(J)=ν(K), then K is a disjoint-shadow union of the listed blocks. Indeed an additional triple outside every single block support meets each constituent shadow in at most one pair. Avoid these pairs separately to pack this additional triple, impossible. A new leaf triple internal to a cone on at least five leaves can also be packed by leaving one of its leaves unused and matching the other two to distinct outside leaves. The remaining leaves pair arbitrarily. This leaves exactly the permitted augmentations. Here and below a canonical subfamily may be a union of canonical components.

Take H smallest by number of triples as in the question. Every proper subfamily satisfies the inequality and every proper critical tight subfamily is canonical. If τ(H)>2ν(H), deleting any one triple t produces a tight family K with ν(K)=ν(H) and τ(K)=τ(H)−1. Shrink K to an inclusion-minimal subfamily J with its cover number. J is critical and tight by the inequality on proper subfamilies of H and monotonicity of ν. Thus K has the block form just proved. If t uses a shadow pair of K then a minimum cover of K through that pair covers H. Otherwise t augments a maximum packing of K. Both are impossible. Hence H is critical tight. Its components are critical by additivity, and in the disconnected case each would be tight by the inequality on proper subfamilies, hence canonical. Therefore H is connected.

Suppose distinct shadow pairs e,f cannot be simultaneously avoided. Let R consist of the triples using neither. Then
     
    2ν(H) = τ(H) ≤ τ(R)+2 ≤ 2ν(R)+2 ≤ 2ν(H).

Thus R is tight and ν(R)=ν(H)−1. Shrinking as before gives precisely the residual block form. This establishes the input to the local argument, which also applies directly under the hereditary and residual hypotheses in the brief.

## Three local observations

1. Both exclusive sides (triples using e alone among the two specified pairs, and those using f alone) are nonempty. No minimum cover of R can hit all triples of either exclusive side, since one more pair would suffice. I call this the cover restriction.

2. If two exclusive triples on opposite sides share no pair, some single block B must prevent packing both together with an optimum of R. Each triple hits at most one pair per block because e and f are absent from the block shadows and these are full on their supports. As single pairs are avoidable, there are two distinct pairs, one in each of the triples, inside B which no optimal packing of B can avoid together. Call these two pairs forced in B.

3. Disjoint forced pairs occur only in four-point blocks. Adjacent forced pairs occur in cones only at the apex, never in the complete four-set. In a five-point block the forced pairs at each fixed center form a matching on the other points, and in any three-point subset at most one point can be the center of two forced incident pairs. In this last sentence a forced incident pair of edges means two edges jointly unavoidable. The one-center property also holds in every cone.

For cones the assertions follow by leaving the endpoint of a prohibited spoke unmatched. On at least four remaining leaves even two prohibited leaf edges can be avoided, as can be seen from the three edge-disjoint perfect matchings on four leaves containing their endpoints, followed by pairing the rest. The three-leaf cone can be read off directly. For the five-point property it suffices to consider the least block (012 and 034 omitted), since additions preserve all old maximum packings. Its complete list of forced edge pairs is

    (01,02), (03,04), (13,14), (13,23), (14,24), (23,24).

Here is reproducible exhaustive pseudocode for this tiny check, also checking individual avoidability.

    T = all 3-subsets of {0,1,2,3,4} except 012 and 034
    P = [(i,j) for unordered i,j in T with |i intersect j|=1]   # 10
    for each pair x:
        A[x] = {(i,j) in P with x not subset i and x not subset j}
        check A[x] is nonempty
    output unordered x,y with A[x] intersect A[y] empty

## Intersecting e=ab, f=ac

The exclusive triples are abx, acy for x in X and y in Y, both outside a,b,c. The common triple abc is optional. Every disagreement x≠y forces one of the following.

* A block contains a,x,y with ax,ay forced.
* A four-block has support b,c,x,y with bx,cy forced.

Indeed no block can contain ab or ac. The second option applies to at most one unordered edge xy since bc determines a unique block. The two options cannot coexist on one edge because they would share xy.

If X is a singleton and some disagreement exists, the single exclusive triple meets the shadow of R, violating the cover restriction. The same holds for Y. If there are no disagreements then X=Y={x}. The common triple is necessary as ax alone covers both exclusive triples. No pair ax,bx,cx belongs to R by the cover restriction, and bc cannot belong to R because then one can add ax to a minimum cover containing bc. By connectedness R is empty, leaving a three-leaf cone.

Now both sets have size at least two. On their union form the graph of unordered disagreements. It is connected. For at least three vertices it has no bridges. In detail, points in the intersection are universal, points on opposite exclusive sides are adjacent, and each side separately is independent outside the intersection. With no common points this is a complete bipartite graph with both sides of size at least two. With one common point there is at least one point on each exclusive side, so every edge lies in a triangle. With at least two common points the same triangle conclusion holds. Removing a possible second-option edge therefore leaves a connected first-option graph, whose blocks all coincide because incident edges share a pair through a. Any removed edge would lie within this same support, impossible since its endpoints determine a pair unique to a block. With only two vertices we simply use the unique edge's option.

In the first option all points of X and Y lie in one block with a. A five-block permits at most two points in X by the matching property, fixing any y in Y. A 2+3 partition covers all of that block while including both requested spokes, contradicting the cover restriction. The remaining possibility is a cone with apex a. Every leaf must belong to X and to Y because any proper subset of the spokes extends to a minimum cover. No bx or cy for a leaf can occur in another block, since omitting that leaf's spoke and selecting the other block's corresponding pair would cover one exclusive side. Using all spokes costs just one extra pair, so abc must occur and bc must be absent from R. Connectedness leaves just this cone block and the indicated additions, a larger odd cone.

In the second option X=Y={x,y} and there is a four-block on b,c,x,y. Neither ax nor ay can occur elsewhere in R. For example a minimum cover using ax in another block and by in the four-block would hit both abx,aby. All possible attachments to the exclusive and common triples are now accounted for, so connectedness leaves just this single block and the additions. H is critical with cover number four on five points, already classified above.

## Disjoint e=A={a,b}, f=C={c,d}

Write P⊆C and Q⊆A for the internal third points of the respective sides. Write X,Y for their third points outside A∪C. Thus the two sides are A+t for t∈P∪X and C+s for s∈Q∪Y, where + adds a point. There is no common triple. The following argument uses only the three local observations and uniqueness of a block through any given pair in R.

Each obstruction block obtained from two compatible triples (one from each side) must contain exactly one point u of A and exactly one v of C. Call (u,v) its index. Each index determines at most one block since it specifies the pair uv. For any fixed outside point x, two distinct indexed blocks containing x must have opposite indices (both coordinates different), since neither ux nor vx can repeat. Denote opposite coordinates by u',v'. The full list of compatibility requirements is as follows.

* For x∈X, y∈Y, x≠y, there is a four-block on u,v,x,y with ux,vy forced. Its index is unique because of xy.
* For x∈X∩Y, there is a block on at least u,v,x forcing ux,vx centered at x.
* For v∈P and y∈Y, there is a block on at least u,v,y forcing uv,vy centered at v. For u∈Q and x∈X one analogously needs uv,ux centered at u.
* An internal point on each side gives incompatible triples, so no requirement arises from that combination.

In particular, whenever a block contains u,v and an outside x, a required center at v on this triangle (v∈P and x∈Y) must be realized in this very block, by uniqueness through vx. Likewise for u. A self requirement centered at x may choose a different block, since its two coordinates are initially unspecified.

If X is empty and Y nonempty, fix y∈Y. For all v∈P the required blocks through v,y are distinct, since no block contains both members of C. Choosing uv in these blocks' optimal covers hits the entire first side, impossible. Interchange sides for the reverse case. If both X,Y are empty the added triples form a subset of the complete four-set on A∪C. At least three occur because any two share a pair. For three, any attachment to a shadow pair in R lets an optimal cover hit one triple and one further pair hits the other two. For four, any such attachment hits two triples and the complementary pair hits the remaining two. Hence R is empty by connectedness. Criticality rules out the full four-set, leaving a three-leaf cone.

Assume X,Y nonempty. Each exclusive side has at least two triples, since with any opposite external point each of its triples engages a block and hence can individually be hit by an optimal cover of R.

Draw the graph on X∪Y with edges xy for x∈X, y∈Y, x≠y. When it has at least two vertices it is connected, by the same description as in the intersecting case. Different edges require different indices, since every indexed four-block for a disagreement has exactly those two outside points. Incident edges require opposite indices. Thus a connected graph has at most two edges, by propagation along incident edges and uniqueness of the two opposite indices.

For three vertices the graph is a path. After exchanging sides we must have X={x}, Y containing both leaves y,z, possibly also x. Indeed the two leaves cannot be on opposite sides or in the intersection. Since the first side needs at least two triples, choose v∈P. The two edge blocks have opposite indices, so label them (u,v) on x,y and (u',v') on x,z. The required block through v,z can use neither u nor u'. The index (u,v) is occupied by a four-block without z, and u'z already belongs to the second block. This is impossible.

For two vertices x,y let the edge block have index (u,v).

* If X={x}, Y={y}, then both P and Q are nonempty. Unless v belongs to P, cover the external first-side triple using ux in the edge block and the sole possible internal one via a different required block through v',y. Thus v∈P. Symmetrically u∈Q. The edge block must then be a cone centered at v (for the triangle u,v,y) and at u (for u,v,x), impossible on four points.
* If X={x}, Y={x,y}, then P is nonempty. If the self requirement at x is realized outside the edge block, it uses the opposite index. This forbids v'∈P by the one-center property on u',v',x. Hence P={v}, and one may cover A+v via uv in the edge block and A+x via u'x in the other. If the self requirement uses the edge block, then v∉P by the same property. Now v'∈P requires blocks through v',x and v',y. Both must use u' since ux,uy are already in the edge block. But that repeats xy across two blocks. The reverse case follows by exchanging sides.
* If X=Y={x,y}, at most one self requirement can use the edge block since this would require two different cone apices. At most one can use a different block because both would have the same opposite index and repeat xy. Thus one uses each. Their two distinct indices rule out both members of P by the one-center property at the respective self triangles. Cover the two first-side triples separately in these two blocks.

For a single vertex X=Y={x}, choose the block meeting the self requirement at x with index (u,v). The one-center property forbids v∈P and u∈Q. Thus P={v'} and Q={u'} since each side needs two triples. The required contacts with x force the same opposite block, where both v' and u' must be centers on u',v',x. This is the last contradiction.

This closes the independent proof.

## Scope

The smallest-obstruction argument is a reduction for finite triple families. Excluding connected critical tight families with the resulting simultaneous avoidance property suffices for the unrestricted inequality and the indicated critical equality classification. A minimal failure of the enlarged assertion need not be a violation of the inequality. The reduction alone does not exclude its remaining obstruction, classify all tight families unconditionally, or prove the graph inequality. It specializes to graphs via their triple family of triangles whenever the needed hypotheses are met. No inference is made that an arbitrary triple subfamily of a graph's triangles itself has to be a graph's full triangle family.

A tempting shortcut fails. Equality in τ(D∪E)≤τ(D)+τ(E) for a partition of a critical family does not by that inequality imply that D and E are individually critical. The inequality after deletion is an upper bound in the wrong direction. All exclusions of attachments above use actual covers.

