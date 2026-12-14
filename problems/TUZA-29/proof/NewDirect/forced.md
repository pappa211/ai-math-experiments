# A restricted exchange argument

The first claim fails on K5. Every maximum packing consists of xab and xcd. Both opposite edges ab, cd are forced. Any two kept sides from the two members meet at x, and their other ends are joined by a residual edge. There is a cover of size four, obtained by deleting all edges within the classes of a 2+3 partition.

## Proposition

Let G be K4-free and P a maximum packing in which every member has a witness, i.e. a triangle using exactly one edge of that member and none from other members. Then there is a cover consisting of exactly two edges from each member of P.

Write R for the residual edges outside P. Every member has a unique forced side, meaning a side with at least one witness. This follows from maximality of the packing size, since witnesses on distinct sides would either be disjoint or give a K4. Call the other two sides free. Each free side has an endpoint on the forced side, called its assigned endpoint, and a remaining endpoint called its label. Both free sides of a member have the same label.

Call a nonmember triangle relevant if all packed sides it uses are free. It uses two or three such sides, since R is triangle-free and a single packed side would be forced.

### Pair structure

For each relevant triangle there is a unique pair of its free sides whose assigned endpoints coincide. The two corresponding members each have a unique witness and their witnesses have the same outside vertex.

Indeed write two such sides as xa and xb, their members as xau and xbv, with the triangle xab. The four vertices a,b,u,v are distinct by edge-disjointness, and neither ub nor av is present, by the K4 exclusion. A witness for either member avoids xab. The only possible issue is ab in R, and using ab in a witness would require ub or av. If the assigned endpoints are distinct, the forced sides are disjoint. At most two residual edges go between their endpoint sets. For xu and bv the pairs xb and xv are packed, for au and xv the pairs ax and ux are packed, and for au and bv the pairs av and ub are absent. Intersecting witnesses on disjoint sides would require three residual edges across the sets, since their shared edge would join one end of each side and the other two witness edges must also cross. Thus the witnesses cannot intersect. If both assigned endpoints are x, intersections occur precisely when the outside vertices coincide.

There can be at most one coincident pair, since no vertex of xab belongs to all three sides. If there were none, or if one could choose disjoint witnesses on that pair, replacing all involved members by their witnesses and xab would enlarge P. Consequently there is exactly one such pair and both witnesses are unique with the same outside vertex. Call the pair the principal pair. If a third free side occurs call it the third side.

### Both choices in principal pairs

Call a member constrained if each free side occurs in at least one principal pair. For such a member, consider any two relevant triangles exhibiting those occurrences. They cannot both have just two packed sides. Moreover whenever either has a third side, the assigned endpoint of that third side must be the label of the constrained member.

To prove this, write the member as xvb with xv forced, and write its two partners as xua and vwc with xu and vw forced respectively. The relevant triangles are xab and vbc. By the pair structure the three witnesses use the same outside vertex y. The vertices x,v,u,w are distinct, since u=w gives a K4 together with x,v,y. None of a,b,c is adjacent to y, since it would complete a K4 at its member and witness. Thus none of a,b,c equals x,v,u,w or y. Also a=c gives a K4 on x,v,a,b, and neither u nor w is adjacent to b by the K4 exclusion at xab and vbc.

The four triangles xab, vbc, xuy and vwy are edge-disjoint. They can replace the three members plus any additional members bearing ab, bc, provided one can restore each additional member with a disjoint witness. If both ab and bc are residual this is already an augmentation. Any additional member avoids y since it contains b, and every witness for it avoids y since its forced side meets one of the labels a,b,c. In particular its witness is disjoint from both end witnesses. If ab and bc are in the same additional member, its witness also avoids both relevant triangles, yielding an augmentation.

If just ab is packed, say in abd, a witness for this member must therefore use bc. Its forced side must be bd, since otherwise no endpoint of the forced side is b or c. This assigns ab to b. The case with only bc packed is symmetric. If both are packed in distinct additional members, their witnesses cannot be disjoint. Apply the two-member intersection argument above at b to the sides ab and bc. That argument only requires that the two other endpoints be adjacent to b, with the following adjustment when ac is absent. For disjoint forced sides ad and ce of abd and bce, three cross edges would give a triangle in the neighborhood of b, which is impossible. If only one forced side contains b, two cross edges are already packed. Hence both forced sides contain b. This proves the assertions.

### Choice of kept edges

For each unconstrained member keep a free side occurring in no principal pair. For each constrained member keep a free side occurring in no principal pair of a relevant triangle with just two packed sides. The preceding argument guarantees the latter choice. Delete all other packed sides.

A surviving triangle would be relevant with its principal pair from two constrained members. It cannot have just two packed sides. Its third side would have to be assigned to both distinct labels of the principal pair, by the result for constrained members applied at each one separately. This is impossible. The deletions give the claimed cover.

This does not address members having no witnesses or graphs containing K4.
