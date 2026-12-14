# Restoring a disjoint blocking pair

Proposed self-contained ordinary proof, 2026-12-14 UTC.

Let H be a finite triple family with tau(H) = 2h and nu(H) = h. For a pair e, deletion removes all triples containing e. Suppose e = ab and f = cd have disjoint endpoints and N = H-e-f has nu(N) = h-1 and tau(N) = 2h-2. Assume N decomposes into blocks whose shadows are pair-disjoint, each of one of these forms.

* All triples through an apex on 2r+1 leaves, r >= 1.
* All triples on four points.
* The triples on five points with up to two omissions. If two are omitted their intersection is exactly one point.

Then all pages through e or f lie entirely on the four endpoints a,b,c,d, their union is pair-disjoint from N, and at least three of the four possible pages occur. If H is critical (deleting any triple lowers tau), exactly three occur, forming a three-leaf cone, and N is critical too.

The hypotheses on N hold when a critical tight subfamily of N at full cover number has the proposed classification, by the closure argument in independent-argument.md. The values assumed for N follow from the blocking condition nu(N)<h, the restoration bound tau(N)>=2h-2 and the family inequality for proper subfamilies of H.

## Local facts about one block

Its shadow is a clique. Each pair in this clique belongs to some minimum cover. For an odd cone, take all spokes except one, or to include a given rim pair uv take uv and every spoke except the two at u,v. For four and five points take both parts' internal pairs in any partition of sizes 2+2 and 2+3 respectively. These are optimal. In the cone an optimal cover needing t missing spokes must include all t choose 2 rim pairs between their leaves, giving cost at least 2r. The corresponding lower bounds for four and five points also follow at once if the block contains the specified critical core at full cover number. Directly, one pair covers at most two of the four triples on four points. On five points three pairs cover at most nine triples. If any two of the three chosen pairs are incident, they double-cover one triple, so at most eight are covered. To cover eight, exactly two chosen pairs must be incident and the third must be disjoint from both, since two repeated incidences already waste at least two counts (three pairs on one triangle waste two). In that case the two uncovered triples share a pair, impossible under the omission rule. Three disjoint pairs on five points are impossible.

Call two pairs blocking in a block if every maximum packing there uses at least one. Every single pair is avoidable. Every disjoint blocking pair requires a block on four points. For an incident blocking pair uv,vy on four points the block must be a cone with apex v. More generally, in any block and for fixed distinct u,v,y, the two systems {uv,vy} and {uy,vy} cannot both block.

Here are details. A maximum packing in an odd cone is any near-perfect matching of the leaves with the apex added to every edge. A single pair can be avoided by leaving one of its leaves exposed. For two incident marks exposing their common vertex works unless that vertex is the apex. For disjoint marks and r >= 2, expose the leaf of a marked spoke, if present, or one endpoint of a marked rim pair. At most one rim edge remains forbidden on at least four remaining leaves, and can be avoided. In a complete four-point block a single triangle omitting a given point avoids all pairs there.

In the five-point case a packing of three would have union of size at least six by inclusion-exclusion. For two disjoint marks, take the fifth point as center and partition the remaining four into two pairs. Of the three such partitions the marks exclude just one. The omitted triples exclude at most one further partition, since if both contain the center their other pairs are disjoint. This gives a size-two packing avoiding the marks and also establishes single-pair avoidance. For incident marks uv,vy let r,s be the remaining points. A size-two packing avoiding both exists exactly when vrs is present. Necessity holds because all five points occur and v can only go with r,s. Sufficiency uses vrs with one of uyr,uys, which cannot both be omitted. Thus both displayed systems blocking would require omissions vrs and yrs sharing a pair, impossible.

## External tips force incompatible block labels

Write A = {a,b}, D = {c,d}. An e-page is abx and an f-page is cdy. A tip outside A union D is external. Let E and F collect the external tips of the e- and f-pages respectively. A nonexternal tip is called cross. Both page sets are nonempty since cover cost increased by two.

Any e-page and f-page with at least one external tip are pair-disjoint. Their four legs (the pairs other than e and f) must hit every maximum N packing, lest both pages could be appended. As block packings combine independently, one block B obstructs these legs. Since B has clique shadow omitting both ab and cd, it can contain at most one leg from each page. By single-pair avoidance it must contain one from each, and that pair of legs blocks in B. Hence B contains exactly one point u in A and one v in D, and contains all external tips of the two pages. Label B by (u,v). No other block has that label, since it would share the pair uv. Distinct labelled blocks through a given external point have complementary labels (different in both coordinates), since otherwise they share a pair.

For distinct external tips x in E and y in F, the blocking legs ux,vy are disjoint. Thus B is a four-point block on exactly u,v,x,y. Write it B_xy. It is unique since it contains the pair xy. Distinct unordered pairs of external tips give distinct such blocks and labels. This notation is symmetric whenever both orientations of a tip pair occur.

Fix a particular external tip y in F. For each e-page, choose one obstructing block against cdy. Not all chosen blocks can be distinct. Otherwise choose an optimal N cover containing each of their respective e-legs, then buy f to cover H at cost tau(N)+1, impossible.

A repeated block, with label (u,v), can have been chosen for the following e-tips only.

1. The cross tip v, with blocking legs uv,vy.
2. The common external tip y, with blocking legs uy,vy.
3. An external tip x different from y, with blocking legs ux,vy.

The first and second cannot both occur, by the local incident-pair rule. The third forces the four-point block B_xy, so can occur for only one x. Consequently a repeated block must be B_xy for some x in E distinct from y and must be a cone with apex v or y (according as case 1 or 2 occurs). In particular, if the apex is v then v is a cross e-tip. Interchanging the two sides proves the symmetric statement. For every fixed x in E some distinct y in F forces B_xy to be a cone with apex u or x, and if the apex is u then u is a cross f-tip.

Suppose there is any external tip, say x0 in E after swapping sides if necessary. Apply the symmetric statement at x0 to obtain a distinct y0 in F and a four-point cone B0 on x0,y0 and its two label points, with apex in {u,x0}. Apply the original statement at y0 to obtain a distinct x1 in E and cone B1. We cannot have x1 = x0 since this would force the apex of B0 also to lie in {v,y0}, disjoint from {u,x0}. Similarly apply the symmetric statement at x1 to obtain a distinct y1 in F and cone B2 with y1 different from y0. Consecutive blocks B0,B1,B2 are distinct and share an external tip, so their labels alternate between complementary values. Consequently B2 has the same label as B0 and equals it. This is impossible since x1 lies in B2 but is neither of the two external points x0,y0 of B0. Thus there are no external tips.

## All-cross conclusion

If any cross pair uv with u in A, v in D lies in the shadow of N, take a minimum N cover containing it and buy the opposite cross pair. These cover every triple on A union D and cost only tau(N)+1. Thus no cross pair lies in N. Since e,f are absent there too, the pages are pair-disjoint from N and must have cover number two. This requires at least three of the four triples. All four violate criticality as any three still require two pairs. This proves the claim.
