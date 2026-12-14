# Lifting two omitted pair resources in a tight critical triple family

Proposed ordinary proof, 14 December 2026 UTC. Coordinator's argument. The classic setting here is the r=3 case of the Aharoni–Zerbib question. The classification in this note is a proposed auxiliary strengthening. Only the reduction is claimed.

A family is a finite set of three-element subsets of a ground set. A cover meets each triple in a pair, and a packing uses each pair at most once. Their optimum sizes are τ and ν. A component is connected via shared pairs, and the shadow consists of all pairs in members. Critical means removal of any one member lowers τ. Tight means τ=2ν. Write e=ab for a pair and H−e for deletion of every member using it. A blocking pair of resources e,f consists of two distinct pairs such that every maximum packing uses at least one of them.

## Target and reduction

Call the following families canonical cores.

* All triples oxy with x,y distinct among 2r+1 leaves and o a fixed apex, r≥1.
* All triples on five points except zab and zcd, where the five letters are distinct.

An allowed block consists of a core with optionally the fourth face on its four points, or either or both missing faces on its five points, as applicable. A cone with at least five leaves can add nothing.

**Reduction.** Suppose the pair-cover conjecture for triple families, or the assertion that every critical tight family splits into pair-shadow disjoint canonical cores, fails. Let H minimize number of members over failures of either assertion. Then H is connected, critical and tight, satisfies the inequality hereditarily, and has no blocking pair of resources.

**Local lemma.** If H is connected critical tight of rank h and R=H−e−f consists of allowed blocks with pair-disjoint shadows of total rank h−1, then H is a canonical core.

Here and below rank means packing number. Every block has complete shadow on its points. It has rank r on a cone and two on five points, with cover cost twice that rank. For cones a packing is a matching of the leaves, and a cover omitting t spokes must buy at least t choose 2 rim pairs. On four points no two triples coexist and two opposite pairs cover. On five points three compatible triples would use at least six points. The two triples zac,zbd coexist. Any 2+3 partition gives a cover by its four internal pairs. Three pairs on five points have an incident pair of pairs, wasting at least one of their nine possible incidences. To cover eight triples they can waste only one. This forces a two-edge path and a disjoint edge (even a triangle wastes two). The two triples then missed share a pair, impossible. This proves the cost claims. The cores themselves are critical. In a cone omit the two spokes at a deleted rim and buy the rest. On five points after one more omission X, one of the first two omissions shares a pair uv with X, since every triple contains at least two points in zab or two in zcd. Write these two shared-pair omissions as uvp,uvq. The path with middle point the fifth point and endpoints u,v, together with pq, leaves just these two uncovered. Thus three suffice.

For the reduction, a subfamily of a proper subfamily, minimal at the full cover cost 2k of that proper family of rank k, is itself critical tight of rank k by minimality of H. Hence that proper tight family is a union of allowed blocks. In fact given a union of cores, any family containing it at unchanged rank lies within the allowed blocks. A new triple has to meet every maximum packing of one core, by independence. All single pairs are avoidable by block maxima (details below), so at least two sides lie in the same core, placing all three points inside it. A new triple on three leaves of a cone with 2r+1≥5 leaves is avoidable by exposing one of them, matching the other two to distinct leaves outside and matching the rest arbitrarily. This proves the extension claim. In particular a strict failure H is impossible. Removing a single triple gives τ≥2h and rank at most h, so a proper critical tight core union of cost 2h exists in H and its allowed closure covers H at cost 2h. A smallest failure must therefore be critical tight and connected, by additivity over components and the inequality on every proper subfamily. If two resources block, buying them shows τ(R)≥2h−2, and ν(R)≤h−1. Single resources cannot block by the same argument with one resource. Hence R is proper, tight, of rank h−1, and has the required decomposition. Apply the local lemma.

This reduces the family problem to ruling out the no-blocker case at a smallest failure. A solution of the family problem would in particular apply to the family of all graph triangles, since pairs outside the graph are useless. This implication does not equate graph minimality with family minimality.

## Block facts

In a block B choose c(v) so any set of at most c(v) distinct pairs of B through v can be included in a minimum cover. Use c=1 on a complete four-set, c=2 on a five-set, c(o)=2r at a cone apex, c=1 on each leaf. Use the partitions above, and in a cone use all spokes except one, or all except two and their rim pair. In particular every single pair can be purchased optimally.

Call s and t in one block in conflict if equal, or if every maximum packing uses at least one of them. For distinct pairs the complete table follows.

1. In a complete four-set exactly opposite pairs conflict. In a cone all pairs of spokes conflict. For three leaves add every opposite spoke and rim. There are no more conflicts. Indeed expose a common leaf if possible. For disjoint pairs in a larger cone expose the leaf of a marked spoke or an endpoint of a marked rim and avoid at most one forbidden rim in a perfect matching on at least four leaves. On three leaves one can simply inspect the three faces.
2. In a five-set opposite (disjoint) pairs never conflict. Center a packing at the fifth point using one of the three perfect matchings on the other four. The marks rule out only one matching and the omissions at most one other. Incident pairs uv,vy conflict exactly when vrs is omitted, where r,s are the remaining points. Necessity for avoidance follows since v must occur in a two-packing. Conversely vrs coexists with uyr or uys since these two cannot both be missing.

In each block every single pair is avoidable by a maximum. Call s exceptional toward v if more than c(v) pairs t through v (including s itself if incident) conflict with s. In a five-set if s is incident to v, at most one additional pair through v can conflict since two requisite omissions would share two points. Otherwise at most two pairs through v can meet s. In a full four-set none are exceptional. The cone exceptions are precisely spokes toward their apex, and in the three-leaf case spokes toward a leaf other than the spoke's own. In particular all pairs through u exceptional toward v can be paid simultaneously by a minimum block cover, except possibly if u=v is the apex. This last statement allows u=v. For the three-leaf cone when u is the apex and v is a leaf there are just two exceptional spokes, affordable together.

## Restoring the two marks

An e-page is a member containing e alone of the two marks, an f-page is defined symmetrically. There may also be one joint member J. The two other pairs of a page are legs. In R no block contains both ends of a mark, so a page has at most one leg per block. Legs of distinct pages on the same side are distinct. No minimum R cover can hit all e-pages, since adding f would then cover H with 2h−1. Symmetrically for f. In particular both sides have pages.

An e-page and an f-page either share a leg or are compatible. If compatible they must have legs in conflict in some common old block. Otherwise independent choices of maximum block packings avoid all their legs and we could append both, giving h+1. Call a shared leg outside the shadow of R a bare clash.

### No bare clash

Fix an e-page. Every f-page must have a leg in conflict with one of the fixed page's old legs, now including equality. In any one of these blocks every f-leg must be at the unique possible f endpoint v in the block. Some old leg s must meet more than c(v) such distinct f-legs in conflict. Otherwise choose optimal block covers containing those f-legs independently, covering all f-pages. Thus every e-page has an exceptional leg toward an f endpoint, with more than c(v) actual f-legs in conflict there.

In each block all e-legs are incident to the same endpoint u. The simultaneous-purchase fact above would pay all these exceptional e-legs, contradicting the e-page requirement, unless some block used for this purpose is a cone with common apex u=v=x. Thus write e=ax,f=bx. The cone has 2r+1 leaves, none a,b. More than 2r actual f-legs there forces f-pages bxq at every leaf q.

An e-page axp with tip outside the cone is disjoint in pairs from all those f-pages. Its legs are outside the cone block. In any other block at most one of the leaf tips occurs because two old blocks share at most one point. The two legs therefore account for at most two f-pages, fewer than 2r+1. Thus all e-tips are leaves and every leaf occurs, since otherwise buying their spokes is affordable. Symmetry now excludes further f-tips as well. If J is absent, buy all old spokes, at cost just one over the cone budget, and use optima elsewhere. Hence J is present. The enlarged cone on adding a,b covers all the restored members and the old cone, with its cost increased by two. Any pair shared with another old block lets the two optimum covers buy a common pair, saving one, impossible. Connectedness leaves only the enlarged cone.

### Bare clash with incident marks

Write e=ax, f=bx, and let p give a bare clash at xp. If p is the sole tip on both sides then J must occur, since xp suffices without it. Neither ap nor bp can be old, by the single-page payment requirement. Nor can ab be old since then an optimum buying it could be supplemented by xp. Thus the three new triples are a separate three-leaf cone and we are done by connectedness.

If there is any other tip q, comparing its page with the opposite page at p forces a block C on a,b,p,q (possibly with other points). For example axp against bxq must use ap, since xp is bare, and bq, since C cannot contain x as well as a. Every such comparison uses this same C by uniqueness of the block containing ab. Thus all tips lie in C. Every supported xt at these tips can be paid independently in another old block, since another block contains at most one point of C. The remaining tips on the e-side must be more than c(a) in number, and on the f-side more than c(b), or an optimal R cover would hit all pages on the corresponding side. In particular choose distinct remaining tips p',q' on opposite sides. The disjoint pairs ap',bq' must conflict in C. This forces a four-point block. Therefore both tips p,q occur on each side, both xp,xq are bare, and capacities at a,b are one. No new pair meets any other old block. By connectedness there are no other blocks.

If C is complete, the resulting five-set misses pqx and possibly abx. Both must be missing for criticality, because the eight-member subfamily already costs four. Otherwise C is a cone centered, say, at p, missing abq. With J the missing faces are abq,pqx as desired. Without J, xq,ap,bp cover all at cost three, a contradiction.

### Bare clash with disjoint marks

Write e=ab,f=cd and let abc,acd clash at bare ac. If every new page is on the four endpoints, no cross pair there can be supported in R. Otherwise an old optimum buying it plus its opposite pair covers all new pages. Hence the new family is separate, and by connectedness, cost two and criticality it consists of three of the four possible triples, as desired.

After relabelling suppose there is some f-page cdv with tip outside the four endpoints. It must conflict against abc through bc and cv in a block C containing b,c,v but excluding a,d. Every external f-tip is in C by the same argument. If there is no external e-tip, abc can be paid by bc, so abd must occur and both ad,bd must be unsupported (each would be payable outside C). Then abd and cdv are compatible with no possible conflict of old legs. Thus there is also an external e-tip and by symmetry a block D on a,d containing all such tips u, excluding b,c, with au and ad in conflict.

The f-page acd can be paid by ad in D. All remaining f-pages have legs through c in C, at b or an external v. For each external v the distinct incident pair bc,cv conflicts. In the full four-set and at a cone leaf this is impossible. In a five-set at most one such v occurs, so the entire list would be affordable with capacity two. Thus C is a cone with apex c, and every leaf must occur as an f-tip, including b, by capacity. Likewise D has apex a, all its leaves e-tips, including d.

Choose an external v in C outside D, possible since there are at least two and C,D meet in at most one point. The pair dv is unsupported, as any supporting block would be different from C,D and could pay dv while D pays ad and C all the remaining required spokes. Likewise choose an external u in D outside C with bu unsupported. The pages abu,cdv are now compatible, with only old legs au and cv in different blocks, impossible. This completes the local lemma.

## Additional consequence at any smallest failure

Every shadow pair is in at least two triples. Indeed for a triple T and side e choose a maximum avoiding its other two sides. It must use e, else add T. It therefore contains another triple through e with both remaining pairs outside T. Replacing that triple with T shows that every triple extends to a maximum.

**All three sides.** For each member T=abc, deleting every member meeting it in a pair leaves a family R of rank h−1 and cover cost exactly 2h−3. Equivalently all three sides occur together in some optimum H cover.

In fact the only other possible cost is 2h−2 by the hereditary inequality. Then R is an allowed block union by the reduction. For a terminal a let S_a consist of tips p outside T with bcp in H. Define S_b,S_c cyclically. All are nonempty. Each block of R contains at most one terminal. If p in S_a and q in S_b are distinct, the two pages bcp,acq are compatible. Their simultaneous extension by a maximum of R would exceed h. A block must therefore contain one leg of each (a single leg is avoidable). Its only possible terminal is c, so it contains c,p,q. In particular the pair pq lies in that block and no other.

Suppose first the tip sets overlap, say a common p in S_a and S_b. Every r in S_c has to equal p, since otherwise pr would have to occur in two blocks with different terminals. Now p is in all three sets, so all three are the singleton {p}. Then all four faces on a,b,c,p occur. If any leg to p is supported in R, buy it optimally and add the opposite side of T. Otherwise the four faces are a separate complete four-set, impossible by criticality.

Thus the three sets are disjoint. Fix q in S_b and r in S_c. All p in S_a belong to the block through c,q and also the block through b,r. These are distinct and meet in at most one point. Thus all three sets are singletons by symmetry, say p,q,r. Buy bp in the block through b,p,r and cq in the distinct block through c,p,q. These optimal choices cover bcp and acq. Add ab for abr and T, contradicting τ(H)=2h. This proves the assertion.

This proof does not require the detailed conflict table. A decomposition of the tight triangle residual into complete-shadow blocks with every single pair individually avoidable in packing and individually affordable in covering suffices.
