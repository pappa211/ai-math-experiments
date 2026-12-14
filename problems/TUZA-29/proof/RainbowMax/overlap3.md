# Four-clique-free graphs with at most three triangles per edge

Private TUZA-29 argument, 14 December 2026 UTC. This result uses an arbitrary maximum packing. It has no hypothesis about which members admit private pages.

**Theorem.** If G is a finite simple graph without a four-clique and each edge lies in at most three triangles, then its minimum triangle edge cover has size at most twice its maximum triangle packing size.

The proof buys the bases of owners with private pages. The remaining sides have at most two exterior constraints each. Two obstructions to rounding those constraints come from odd cycles and the original packed triangles. On certain cycles we buy a common witness leg to release two bases. This replaces the cycle by a single choice with at most two further constraints. Sections 1 and 2 give the rounding lemmas. Sections 3 through 6 implement the replacement, including what happens when a new constraint returns to that choice.

## 1. An independent set with forbidden triples

Let D be a simple graph of maximum degree two. There are s ordinary vertices and p additional vertices. An ordinary vertex carries one slot, an additional vertex carries at most two. Disjoint triples of slots are specified. A selection takes all the slots on each vertex selected. We need an independent set selecting no entire specified triple.

**Lemma 1.** Such a selection of at least $(2s+p)/6$ vertices exists.

A triple gives a *binary* restriction if two slots are on the same vertex, and a *ternary* restriction otherwise. A binary restriction involves a repeated additional vertex and a distinct vertex. We may enforce either kind of restriction by putting one edge, called a bond, between distinct vertices in it.

Build a multigraph R with the restrictions as vertices. For each additional vertex carrying slots of two distinct restrictions, put an edge joining those restrictions, marked by that additional vertex. A repeated additional vertex marks no edge. We discard some additional vertices, ruling out their selection. This kills every restriction in which they occur.

In each connected component of R with at least two edges, choose a maximal matching M satisfying $2|M|\le |E|$ in that component. To see existence, start with any maximal matching. A violation requires a tree with a perfect matching since the component is connected. The perfect matching of a tree is unique, as two of them would give an alternating cycle. Choose an edge outside that perfect matching, which exists here, and extend it to a maximal matching. This matching cannot be perfect, giving the desired bound. Discard the marks of M. Maximality ensures that every remaining marked vertex in this component has at most one surviving restriction. Reserve all marks in the component to pay for these discards, at two marks per discard.

In a component of R with one edge, if both endpoints are binary, discard its mark. Both restrictions die. Reserve that mark and one of the repeated vertices in these dead restrictions to pay for this discard. Otherwise choose a ternary endpoint and at that endpoint prescribe the bond between its two vertices other than the edge mark. Charge this prescribed bond to the mark, which need not be discarded.

Use the unique bond for each surviving binary restriction, charging it to its repeated vertex. All charges so far are to distinct additional vertices outside the reserves. For each surviving ternary restriction without a prescribed bond, choose any bond except a diagonal of a four-cycle component of D on the remaining vertices. This is always possible, since the forbidden diagonals form a matching.

The bonds together form a matching. Indeed only a mark of a one-edge component can be in two surviving restrictions, and in at least one of the two we prescribed a bond missing that mark. The graph obtained by adding the bonds is subcubic. Each four-clique component requires a four-cycle of D with both diagonal bonds, hence two charged bonds. If d vertices were discarded and c four-clique components appear, the reserves and charges show that $2d+2c\le p$.

Each remaining component other than a four-clique admits a three-coloring by Brooks' theorem. For completeness, if a connected subcubic graph has a vertex of degree at most two, greedily color in decreasing distance to that vertex. A cut vertex permits separate colorings of the pieces, permuting colors there to agree. In the remaining two-connected cubic graph other than a four-clique, there are two nonadjacent neighbors x,y of some v whose deletion leaves the graph connected. For a three-connected graph this follows by taking any two nonadjacent neighbors. Otherwise take a separating pair v,w. In each of two distinct components C after deletion of v,w, choose a neighbor x of v maximizing the size of the component of w in the graph on $(C\cup\{w\})\setminus\{x\}$. The graph on $C\cup\{w\}$ is connected. If a component remained away from w after deleting x, that component would contain another neighbor of v by connectivity of the original graph minus x. Choosing this neighbor would enlarge the component of w, which would now include x. Thus deleting one such neighbor from each of the two components preserves connectivity through w, and v still has its third neighbor. Color x,y alike, then greedily color the rest in decreasing distance to v in the connected remainder. At v, two neighbors have the same color.

Taking largest color classes and one vertex of each four-clique gives at least
\[
                  (s+p-d-c)/3\ \ge\ (2s+p)/6.
\]
Every surviving restriction is respected because its bond is respected. This proves Lemma 1.

## 2. Paths of unconstrained vertices

Consider a loopless multigraph Y of maximum degree two with vertex classes A, S and Z. Parallel edges count twice and form a two-cycle. Vertices of A have no slots. Those of S have one, those of Z at most two, with disjoint forbidden triples as in Lemma 1. A run of A between consecutive vertices outside A on a cycle may have length zero. Its length counts its A vertices.

Assume the following cycles are absent.

1. A cycle entirely in A.
2. A cycle with just one vertex outside A and an even number of A vertices.
3. A cycle with just two vertices outside A, both in S, whose two A runs have opposite parity.

**Lemma 2.** Y has an independent set selecting no entire forbidden triple of size at least
\[
              |A|/2+|S|/3+|Z|/6.                                      \tag{1}
\]

Call the vertices of $S\cup Z$ terminals. Each component induced on A is a path, possibly a single vertex, with up to two terminal attachments. Give an S terminal weight $1/3$ and a Z terminal weight $1/6$.

For direct terminal adjacencies and even A paths with two attachments put a conflict edge between the terminals. There are no loops by assumption 2. If the selected terminals respect these conflicts, each even path contributes half its vertices to an independent set. At most one end of an even path is blocked.

Every odd path contributes its length divided by two plus one half, less one if any attachment is selected. Record an odd path with two attachments by a link, allowing a loop. A single attachment gives a unary link. A path with neither attachment gives a free half unit. At each terminal the conflicts and links together use at most two incidences, a loop using two.

Partition the terminals into connected components of links, including isolated terminals. For a component with u vertices and e links, including unary links, we have $e\ge u-1$. The amount needed after allowing for the half unit on each link is
\[
                  \sum_{\text{component}} \text{weight}-e/2.
\]
If this is positive, the component is either a singleton without links, or two S vertices joined by a single link. In all such cases taking the entire component gains $u-e=1$ beyond the half units, and there is no internal conflict. For the two-vertex case an internal conflict would be exactly the cycle of assumption 3. We leave the nonpositive components unselected.

Contract each positive component to an item. The conflicts induce a graph of maximum degree two, since a link between two S vertices has already used two incidences in its component. Suppress duplicate edges. A singleton S gives an ordinary item of required weight $1/3$. The other items have required weight $1/6$ and at most two slots each. Discard triples rendered impossible by unselected components. Apply Lemma 1 to the items and extend along the A paths as above. This gives (1).

## 3. The packing and the free pairs

Fix a maximum packing P of k edge-disjoint triangles, called owners. An edge in P is packed, all other edges are free. Every exterior triangle, meaning one outside P, uses one, two or three packed edges, all from distinct owners. An exterior triangle with just one packed edge is private.

Three triangles pairwise sharing edges at three distinct edges form three faces of a four-clique. Indeed the second and third triangles would have to close two different sides of the first to the same fourth point. Consequently private triangles at two different sides of an owner would be edge-disjoint and could replace that owner, impossible. Call an owner with any private triangle active, and its unique side used by private triangles its base. Its two other sides are spokes. Owners without private triangles are bare. Write A for the set of spokes, B for the set of bare sides, so
\[
                       k=|A|/2+|B|/3.
\]

We use a special case of the private-witness exchange in [C2](../../C/C2-proof.md). A *free pair* is an exterior triangle with two packed edges, both active spokes, and a free closing edge.

Write an active owner as xya with base xy, center a, and one private witness xyd of tip d. Then ad is absent, by the four-clique exclusion. Direct the spokes from a toward the base. Two owners in a free pair intersect in a single point. Neither tip can belong to the other owner, since the edge from the shared point to that tip is either free or absent, whereas it would have to be packed. The free closing edge avoids both private witnesses, since its endpoints off the shared point lie on the two different owners. Replace the two owners by their witnesses and try to append the free pair. The witnesses must intersect in an edge. This requires their common owner point x to lie on both bases and the tips to coincide at d. Thus both spokes point at x. The witnesses share the free leg xd. Since this holds for every choice of witnesses, each owner has just one private triangle.

Three facts follow.

* Components on spokes joined by free pairs have at most three vertices. Along such a component the same shared point x and tip d persist, and xd lies in at most three triangles. A triangle of free pairs on three spokes is impossible by the four-clique exclusion.
* The two bases in a free pair cannot occur together in any triangle. With bases xy,xz and common tip d this would require the four-clique on x,y,z,d.
* No owner has both spokes in free pairs. Otherwise let its free pairs be xab,yac at the owner xya. The other owners must have forms xzb,ywc, with bases xz,yw and the same witness tip d. The points x,y,z,w are distinct by packing and the four-clique exclusion on x,y,z,d if z=w. The centers a,b,c are nonneighbors of d, distinct from those four points. Also b and c differ, since b=c would give a four-clique on x,y,a,b. The four triangles xab,yac,xzd,ywd are therefore edge-disjoint. All their packed edges come from the three displayed owners, and they replace those three, a contradiction.

In particular a collection of free pairs disjoint as pairs of spokes uses disjoint pairs of owners.

## 4. Exterior constraints and the exceptional cycles

Provisionally buy all active bases. A vertex of $A\cup B$ selected in our independent set means that side will be left unbought. Each bare owner forbids selection of its entire triple of B slots. All exterior triangles avoiding the active bases yield constraints of size two or three on $A\cup B$, forbidding selection of all their packed sides. Every side belongs to at most two such constraints, since the owner already uses one of its three possible triangles.

Project every constraint to an edge between any two of its vertices. Requiring independence for those edges suffices. We use the following rule throughout, also when the projections become multigraphs. If some cycle uses the projected edge of a three-vertex constraint, reroute this edge to join one of its ends to the omitted third vertex. That third vertex has projected degree at most one, since its omitted incidence counts toward its bound of two. It lies outside the cycle and its component is acyclic. Rerouting therefore destroys the cycle and creates none. Repeat until every cycle uses only two-vertex constraints.

Initially the projection is simple and triangle-free. A pair of packed sides determines its triangle, and a three-cycle would give three exterior triangles sharing three distinct sides. All A runs on cycles now use free pairs internally, so they have length at most three. There is no all-A cycle, and a cycle with just one B side and an even A run would have to be a three-cycle. This leaves the third obstruction in Lemma 2. Call the cycles with just two B sides and opposite-parity A runs exceptional. Their run lengths, odd first, are $(1,2),(3,0),(3,2)$. The possibility $(1,0)$ is excluded by triangle-freeness.

Every vertex on any projected cycle has both exterior incidences used. In particular **no other exterior triangle uses that side**, even one through a provisionally bought base.

We replace each exceptional cycle by a choice z. On the cycle let u,v denote the B sides and the lowercase letters a through e denote spokes. The following table lists the sides left unbought on the cycle for either value of z. The last column names a free pair whose two spokes are bought if z is selected.

| Cyclic order | z absent | z selected | Designated pair |
| --- | --- | --- | --- |
| u a v b c | a,c | u,v | b,c |
| u a b c v | a,c | u,c | a,b |
| u a b c v d e | a,c,d | u,v,b | d,e |

Each entry is independent on the cycle and leaves exactly half the number of A sides there plus one half unbought. The choice z carries the one or two B slots listed under its selected value. The other B slots in that cycle, if any, are permanently bought. Ignore any forbidden triple rendered impossible by permanently bought sides.

When z is selected we additionally release the two bases of its designated pair, buying instead the common free witness leg. This gains one more unit. The two owners are covered by their two bought spokes and their private triangles by the shared leg. When z is absent keep both bases. All designated pairs have disjoint owners by Section 3.

Remove these cycles from the projection, retaining their choices as new vertices Z. The baseline saving of a removed cycle relative to buying all packed sides is its A count divided by two plus one half. Its contribution to k was its A count divided by two plus two thirds. Thus in the remaining problem we need $1/6$ per z in addition to half the remaining A count and one third the remaining B count. Selecting z gives one unit toward this target, subject to its further constraints below.

## 5. Propagating the choices

Each choice z controls a last pair of bases, initially those just designated. If selected, z releases both and buys their common private leg. Each base has at most one further exterior triangle besides its unique private triangle. Past pairs of bases controlled by the same choice, if any, will already have all their triangles accounted for. Bases not controlled by a choice remain bought.

For every outstanding exterior nonprivate triangle touching a controlled base and no permanently bought base, take its packed sides as a constraint. Represent each controlled base by its choice z. This is a correct constraint since that base is left unbought precisely when z is selected. An exterior triangle can have at most one base from a given last pair by Section 3. No past pair occurs in an outstanding triangle, as verified in the step below. No side removed with an exceptional cycle occurs either, by saturation of those vertices. Thus all these constraints have two or three distinct vertices.

Add these constraints to those remaining from Section 4. Each z occurs at most twice since only its last pair contributes, and all other vertices still have at most two incidences. Project each new constraint using a choice vertex and apply the rerouting rule of Section 4. Keep the old projections unless rerouting. Every new cycle therefore involves a choice vertex. No cycle without a choice vertex can reintroduce an obstruction to Lemma 2. In particular any cycle edge with both ends in A is a free pair, since a three-vertex constraint cannot contribute a cycle edge.

The only outstanding obstruction is a cycle with just one terminal z and an even number of A vertices. The projection has no loops. By the three-vertex bound on runs of free pairs, this cycle has form
\[
                           z,\ X,\ Y,\ z
\]
where X,Y are spokes forming a free pair. The two constraints at z use its two last bases, one each. Since every constraint on the cycle is binary, the corresponding exterior triangles have exactly the indicated packed sides. In particular these are the only outstanding obligations of both last bases. X and Y likewise have both exterior incidences used.

**Absorb this cycle.** If z is absent, buy one of X,Y and leave the other unbought. Its two boundary constraints are covered by the two old bases. If z is selected, buy both X,Y, covering the boundary constraints, and release the bases of the owners of X,Y in exchange for their common witness leg. Both owners and their private triangles are covered as before. In either case the net new saving is one, exactly the half-count of X,Y. The choice z still has its original unit gain when selected. The two new owners have not been used in any designated pair or prior absorption, since the disjoint free pairs use disjoint owners.

Remove X,Y and the three constraints of this cycle, keeping z. Its old last pair becomes a past pair and the bases of the owners of X,Y become its new last pair. This verifies the stated invariant. All triangles using past bases have been accounted for, as have all triangles on the removed spokes other than the owners, which are covered in either state. No omitted incidence at a removed vertex is possible, by its degree bound.

Now include any outstanding triangles newly requiring attention because the new last bases can be released. This includes triangles previously ignored because these bases were then permanently bought. Each new constraint contains z and may be projected using z. The count of two incidences remains valid at every vertex, including those of other choices, because every such incidence belongs to an actual distinct exterior triangle at the corresponding side or last base. Apply the rerouting rule again. This process never creates a new cycle without a choice vertex. Every absorption removes two previously unused spokes, so it terminates. Parallel edges, if present, pose no problem in the rerouting rule and do not give a loop.

## 6. Finishing

Write $A'$ for the remaining spokes and S for the remaining bare sides, with Z the choices. The final projected graph satisfies all hypotheses of Lemma 2. All its cycles use binary constraints. The cycles without a choice are among the nonexceptional cycles of Section 4, and the loop obstruction through a choice was removed in Section 5. Slot triples still come from the bare owners. A choice carries at most two slots, so no triple has collapsed to one vertex.

Apply Lemma 2. Buy unselected sides of $A'\cup S$, use the two states of each choice as specified, and keep all other bases bought. Every owner is covered. Every private triangle is covered by its base or the purchased common witness leg. Every other exterior triangle was covered in a removed cycle, is hit by a permanently bought base, or has a final projected pair respecting independence. This is a cover of G.

Relative to buying all $3k$ packed sides, an independent set of size m in this last problem saves at least m units, in addition to the baselines of the removed cycles and one unit per absorption. Each selected choice contributes its unit by releasing two more bases than in its absent state and buying their common leg, with the further absorptions already charged at their constant net savings. Any duplicate purchase only decreases cost. By (1),
\[
                m\ge |A'|/2+|S|/3+|Z|/6.
\]
Together with the baselines this saves at least $|A|/2+|B|/3=k$. The resulting cover costs at most $2k$, proving the theorem.

The degree-three hypothesis is used twice. After paying for an owner each of its sides has at most two exterior incidences. A base released by a free pair has already used two incidences, so only one more obligation can propagate. The four-clique exclusion ensures the free-pair structure and the initial three-cycle exclusion. This argument does not eliminate either hypothesis in ordinary graphs.
