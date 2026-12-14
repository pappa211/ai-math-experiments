# Excluding a spanning incidence tree under the canonical induction

A side means a pair of ground vertices. Families are finite sets of triples. Packing means disjointness of sides. A pair blocker is a set of at most two sides whose deletion, along with all members using them, lowers maximum packing size.

## Conditional theorem

Assume that F has packing number k ≥ 3, has no pair blocker, is connected by overlap in sides, and has cover number at least 2k. Assume that every proper subfamily obeys τ ≤ 2ν and that every tight proper subfamily splits into blocks with pairwise disjoint side sets of these types.

* A cone with center h and 2r+1 leaves, consisting of every hxy for distinct leaves x,y, of rank r. For r = 1 the fourth face on the four vertices may also occur.
* A block on five vertices of rank two, with all triples present except possibly up to two. If two are missing, they share exactly one vertex.

Then F has no spanning maximum packing whose incidence graph is a tree. In combination with SPANNING.md and COMPONENTS.md, this gives at most 2k ground vertices, also after splitting vertices into link components.

**Scope.** The induction hypothesis about all tight proper subfamilies is essential to this argument. This note does not prove it. If it is known only for cover-critical cores, one must additionally establish the transfer to all tight subfamilies before applying this theorem.

### Preparatory observations

Every side occurs at least twice, since otherwise the other two sides of its sole triple would be a pair blocker. Every member and its side-neighbors together require at least three sides to cover, since every maximum packing must include one of them.

In every allowed block each side belongs to an optimum cover. For a cone one can select all but one of its spokes, or all but two spokes together with the edge between the omitted leaves. For a full tetrahedron use an opposite pair, and on five vertices use the edges internal to a partition into parts of sizes two and three. These covers have the required size by the tightness of the blocks. Thus F has no nontrivial additive rank partition, and every maximum packing is connected through ground vertices by COMPONENTS.md.

Suppose M is a spanning maximum packing with incidence graph a tree. Two private alternatives for the same packed triangle, each meeting no other packed side, must share a side. Otherwise they would simultaneously replace that triangle, increasing the packing. Call a vertex low if it occurs just once in M. No packed triangle can have three low vertices, since that triangle would be an isolated packed component.

### The branches at a packed T

Delete the three sides of any T in M and call the remaining family G. Its rank is k−1, and τ(G) ≥ 2k−3. The nonempty ground components Q of M without T are trees. Each attaches to T at exactly one corner z of T. For each Q let A(Q) consist of the members of G meeting a packed side of Q. These families partition G, and each has rank |Q| by extension with the other packed components. Since all obey τ ≤ 2ν, at most one of them can be non-tight.

We prove that each tight A(Q) has a very specific form. It is a union of rank-one blocks on four vertices, one per packed triangle zxy of Q, whose fourth vertices w lie in other branches of M without T and are outside T. The vertices x,y are low. We use the following contact observation.

Each block in A(Q) contains as many packed triangles of Q as its rank, by equality in the sum of ranks. Its side set is the complete graph on its block vertices. A five-vertex block has all its vertices represented by the two packed triangles. A cone has all but one vertex represented by its packed triangles, and the same holds for a full tetrahedron. Denote the possible unrepresented vertex by w. Here represented means represented by this block's own packed triangles.

An exterior member using a side of the block must either meet a side of T, or belong to A(Q′) for another branch Q′. In the first case the shared side uses a block vertex in T. At most one such vertex exists, since no side of T is in G. In the second case the shared side uses a block vertex in Q′, necessarily w, because the packed ground components are disjoint. Thus all exterior contacts with the block use sides incident to at most two block vertices. Two distinct contact vertices are possible only when they are z and w, with w in another branch and outside T.

#### Five-vertex blocks

Such a block K could have contacts only through z. If none occur it is an isolated proper component. Write T = zab. The contacts are pages zai and zbj for leaves i,j among the other four vertices of K. Any packing outside K of size at least k−1 must use both kinds of pages, with distinct indices. Otherwise it uses at most one K-side, and could be augmented by two members of K. The latter observation follows because K admits a size-two packing avoiding any single spoke. Indeed for a given forbidden spoke choose a second one so that the triple on z and the remaining two leaves is present, and apply the next paragraph.

Whenever both pages occur for distinct i,j, take M without K's two packed members and T, and add the two pages. This is a packing of size k−1 outside K. The loose sides ai,bj cannot be packed in M, since they cross between the branch at z and another corner of T. Hence zi,zj block size-two packings of K. This is equivalent to absence of the triple zcd on the complementary two leaves. A packing avoiding zi,zj must use zcd, since four vertices alone cannot support two members. Conversely if zcd is present, at least one of ijc,ijd is present since both cannot be missing together.

There exists such a pair i,j, since otherwise the partition into K and its complement would have additive rank. Take a maximum packing of F avoiding zi,zj. It uses at most one member of K and therefore must use two contact pages with complementary indices c,d. The same argument forces zij to be absent too. But mixing the two realized pairs, taking the a-page from one and the b-page from the other, gives a third distinct pair and would force a third absent triple. This is impossible.

#### Cones of rank at least two

A packed leaf in such a cone that occurs also outside its own packed triangle cuts off a nonempty branch at that leaf in the incidence tree. Replacing the leaf by the unrepresented leaf w in that triangle is a valid change of maximum packing. Indeed the changed sides belong to the block and cannot be packed by the rest of M. Connectivity therefore forces w into the detached branch. These branches at different packed leaves are disjoint, so at most one packed leaf occurs elsewhere.

Consequently some packed hxy has both leaves low. The two members hxw and hyw are private alternatives. A second member on xy exists and is private as well, since x and y are low. It must have tip w by compatibility with hxw. But xyw avoids all sides of T, belongs to A(Q), and shares xy with the cone, which excludes it. This is a contradiction.

#### Rank-one blocks

If all contacts were through one vertex p and a block member avoided p, the complement's every packing would extend by that member, giving an additive rank partition. If all block members contain p, they are the three faces of a cone centered at p. Any maximum packing avoiding two of its spokes contains no block member. It uses at most the third spoke in exterior contacts, so one of the three block members can be added, a contradiction. A block with no contacts is excluded by connectivity.

Thus both z and w are required as contact vertices. Each block consequently has a packed member zxy, and w lies outside Q and T. Since this applies to every block, Q is a star of packed members through z, and every x,y is low.

The faces zxy and wxy are both present. Indeed if xyw is absent, both zxw,zyw are present as private alternatives, so minimum multiplicity at xy forces xyw as before. At least one of zxw,zyw is present. We label the two low vertices so that zyw is present. We do not assume zxw is present.

There are no other members on xy. Any such member would avoid T and lie in this block. Each of zx and zy must have a member with an outside tip. Otherwise its only alternative to zxy would have tip w, as does the only alternative on xy. The shared spoke to w together with the remaining side of zxy would then cover the whole neighborhood of zxy. The same reasoning at wxy shows that both wx and wy have outside contacts.

This proves the claimed branch shape and contact properties.

### The fourth vertex is on the immediate next packed triangle

Fix a tight branch block as above. Since w is in a different branch of M without T, write T = zab so that w lies in the branch attached at a. Let U be the next packed triangle after T along the tree path to w.

Deleting U, the branch containing T also contains zxy through z. This branch is not a star through its attachment a, so by the branch description it is the unique non-tight branch there. If w is not in U, the branch from U towards w is therefore tight. Its packed triangles form a star, and w is low in one of them, say V.

An exterior member wxt at wx must meet a packed side. Since x is low, t lies outside the four-set of the block, and wx is not packed, the shared side must be wt. Thus t is a partner of w in V. The member wxt avoids U and lies in the canonical block of V. Since x is outside V and that block has only one extra vertex, x is that vertex. Applying the same argument to an exterior member at wy forces y to be that same vertex, impossible. We conclude that w belongs to U. Write U = awd.

Exterior members on zx,zy must have tip a or b, by the contact observation. Exterior members on wx,wy must have tip a or d. To see the latter, a member wxt must use a packed wt. If that side belongs to a triangle V other than U, then V is in a tight branch at w upon deletion of U, and x must be its block's fourth vertex. But the immediate-next-triangle conclusion just proved, applied at U and V, would put x on T, which is false. The same argument applies to y.

### A link restriction from a single unrepresented vertex

We use the following general fact. Let N be a connected maximum packing whose incidence graph has one cycle, and let x be a ground vertex absent from N. Call a packed triangle a cycle triangle if its node is on that incidence cycle. Every edge of the link of x is a packed side by maximality. In fact each such edge belongs to a cycle triangle.

Suppose a link edge pq belongs to a packed triangle pqr away from the cycle. Replacing pqr by pqx is a valid maximum packing. Since the incidence edge between pqr and r is a bridge, r must have packing degree one, or the new maximum packing would disconnect. If p also had degree one, a second member on pr would be a private alternative to pqr, forcing its tip to be x by comparison with pqx. Replacing pqr by prx would similarly force q to have degree one. This would isolate the packed triangle, impossible. The same holds with p,q interchanged. Therefore each non-cycle triangle contributes at most one link edge, since its opposite vertex is low and the link edge's endpoints are not.

The link edges contributed by non-cycle triangles form a forest in which each component meets the set of vertices of the cycle triangles in at most one vertex. Indeed replacing each such edge by the two-edge path through its distinct packed triangle node embeds these paths in the incidence graph off the cycle triangles. A cycle there or a path between two vertices of the connected union of the cycle triangles would give a second cycle. Any nontrivial component of this forest has a leaf outside the cycle triangles, of degree one in the entire link. This contradicts minimum side multiplicity and proves the fact.

### The contacts are through the common corner a

Replace zxy in M by wxy. This is possible because wxy belongs to the packed block in the tight branch. In the resulting maximum packing all the exterior members at zx,zy are private alternatives for T, since x,y are now paired with w and each other only. Both zx and zy have exterior contacts. Comparing the different tips x and y forces all those alternatives onto the same side of T, either za or zb. In the original packing the analogous alternatives at wx,wy are private alternatives for U, so all use the same side wa or wd.

Instead replace zxy in M by zyw. This is a maximum packing omitting x and retaining every other vertex. It has exactly one incidence cycle, with cycle triangles T, U, zyw, since z,w are joined through T and U. By the preceding link restriction all edges of the link of x belong to these three triangles. If zbx were present then b has no other possible neighbor in this link except a, so abx must be present as well. But in the packing with wxy replacing zxy this is a private alternative for T incompatible with the private alternative zby, in the sense that the two could simultaneously replace T. Thus the choice zb is impossible. Similarly wdx would force adx, contradicting the private alternative wdy for U in M. Consequently zax,zay,wax,way are all present. There are no members abx or adx, by comparison with zay or way in the same private-alternative arguments. In particular the side ax has no exterior contact beyond zax and wax. This also follows directly from the link restriction, since the only neighbors of a among sides of T,U,zyw are z,b,w,d.

### The blocking pair

Take as the local family the members on z,w,x,y together with the four contacts zax,zay,wax,way. A packing avoiding za,wa uses at most one local member, because any two triples of the four-set share a side. On the other hand its exterior portion can be enlarged by the two side-disjoint local members zax and wxy. Indeed za is avoided, and no member exterior to the local family uses zx,ax,wx,wy or xy, by the contact analysis. This gives an augmentation of any proposed maximum packing avoiding za,wa. Hence those two sides form a pair blocker, a contradiction.

Finally there is a tight branch to which to apply the argument. If some packed T has two or more nonempty branches, at most one of them is non-tight. Otherwise every packed triangle contains at most one high vertex. Connectivity for k ≥ 3 would make the packed triangles a single star of thin members, excluded by THIN.md. This last invocation uses cover criticality only to exclude the full five-vertex family, which has rank two and cannot occur here. This completes the conditional proof. ∎
