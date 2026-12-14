# Two cases of Tuza’s triangle packing–covering conjecture under local multiplicity bounds

**AI Math Experiments**

**Abstract.** We prove that a finite simple graph admits a triangle edge cover of size at most twice its maximum triangle packing number if each edge lies in at most three triangles. Four-cliques are allowed. For four-clique-free graphs we prove the same inequality when the multiplicity bound holds on the edges of just one maximum packing. For the global bound we optimize an exterior packing together with the packing capacity it leaves inside overlapping cliques. For the packing hypothesis a sequence of exchanges identifies edges that can be omitted together for a single payment. Both arguments reduce the final choice of edges to a weighted selection problem with at most two clause incidences per variable, in addition to separate restrictions on the choices at a packed triangle.

**Research disclosure.** This work is part of an AI-led mathematical research experiment. AI systems developed the arguments, wrote the formalizations and conducted the mathematical reviews. The human participant set the objectives and coordinated the experiment. No human peer review has taken place. The two principal theorems have been checked in Lean 4.33.1 with pinned dependencies. They concern restricted graph classes and do not settle the unrestricted conjecture. No claim of historical priority is made.

## 1. Statements and proof overview

In a finite simple undirected graph $G$, a *packing* is a set of pairwise edge-disjoint triangles. A *cover* is a set of edges of $G$ meeting every triangle. Denote the maximum size of a packing by $\nu(G)$ and the minimum size of a cover by $\tau(G)$. Write $b_G(e)$ for the number of triangles of $G$ containing $e$. All multiplicities in the hypotheses are measured in the original graph. Write $E(P)$ for the union of the edge sets of the triangles in $P$.

**Theorem A.** If $b_G(e)\le 3$ for every edge $e$ of $G$, then $\tau(G)\le 2\nu(G)$.

**Theorem B.** Suppose $G$ is $K_4$-free and there is a packing $P$ of size $\nu(G)$ for which $b_G(e)\le 3$ for every $e\in E(P)$. Then $\tau(G)\le 2\nu(G)$.

Theorem A allows four-cliques and imposes no additional assumption on order, degree or density. In B the comparison defining the maximum ranges over **all** packings. The edges outside $E(P)$ may have arbitrarily large multiplicity. Empty families are allowed throughout. If $G$ has no triangles, take the empty packing and cover.

Tuza's conjecture asks for this inequality in every graph [Tuza]. Taking the three sides of each triangle of a maximum packing immediately gives $\tau\le3\nu$. To save one edge per packed triangle *on average*, we shall occasionally omit two sides of one packed triangle and pay for an edge outside the packing. For instance, omitting two sides at different triangles in exchange for one common edge saves one edge overall. We need to arrange many such choices without leaving another triangle uncovered.

Section 2 records how triangles can meet. Section 3 solves the finite selection problem that governs the savings. Section 4 proves B first. A maximum packing there admits exchanges along a sequence of triangles with a common vertex. Even when such sequences meet, they specify consistent payments. Sections 5–8 prove A. We separate the four-cliques into blocks and maximize the sum of exterior packing size and available internal packing sizes. A strict increase of one outside then requires a loss of at least two inside. This gives a way to budget for the exceptional triangles left after the blocks are treated. For a first reading one can take Lemma 3.4 as a selection theorem and return to its proof after seeing the applications.

### Related results

The multiplicity of an edge counts the common neighbors of its endpoints. The maximum edge multiplicity is also called the book size. Haxell, Kostochka and Thomassé [HKT, Theorem 2] give factor $3/2$ for $K_4$-free graphs of book size at most two. Munaro [M, Theorem 9] gives $193/98$ under the global cap three and $K_4$ exclusion when every triangle shares edges with at most four other triangles. Zhou [Z, main theorem] states the stronger inequality $177\tau\le353\nu$ on the full intersection of A and B, including a version for specified subfamilies of triangles in such hosts.

The book-size-three result in Kandasamy's supplement [K] assumes maximum average degree at most $45/4$. The maximum average degree is the maximum of $2|E(J)|/|V(J)|$ over nonempty subgraphs $J$, taken as zero for the empty graph. Tsujimura [T, Theorems 1.1, 1.2, 1.4 and Corollary 1.3] permits certain edges of multiplicity four and localizes the density test. Under the global cap three one may take the vertex set of the 4-core of the edges of multiplicity at least three and test the graph **induced in $G$** on that set, with strict threshold $25/2+2/56775$. Section 9 gives examples outside these hypotheses.

Other recent statements include the general factor $8/3$ of Vuong [V], the general and $K_4$-free bounds of Peng and Wu [PW] and the exchange bounds of Shi [S]. The supported-cover theorem of [PW] assumes two vertices meet all triangles. The all-bare criterion of [S] uses a maximum without private pages and a further contact bound. Neither additional condition occurs in B. The comparisons with recent manuscripts concern their stated results. Our proofs do not use these bounds.

## 2. Geometry of a packing

Write $xy$ for an unordered edge, $xyz$ for a triangle and *side* for an edge of a triangle. A triangle is **exposed** if it lies in no four-clique of $G$. Let $P$ be any packing of exposed triangles. Its members are called *owners*. A side in $E(P)$ is packed and every other edge is free. The *contacts* of a triangle outside $P$ are its packed sides. Distinct contacts have distinct owners, since two sides determine a triangle. We will specify the family of outside triangles under consideration each time. A *page* has one contact, its *base*. Its third vertex is its *tip*. The other two sides of a page are its legs.

**Lemma 2.1 (intersections).** Three triangles meeting pairwise in three different edges belong to one four-clique. Consequently two distinct triangles meeting an exposed owner in different sides cannot share an edge.

*Proof.* If the owner is $xyz$ and the other triangles are $xyu,xzv$ with $u,v$ outside it, a common side requires $u=v$. The four points are pairwise adjacent. This also proves the first assertion after naming one of the triangles as owner. $\square$

**Lemma 2.2 (common leg).** Suppose two owners $I,J$ meet at $x$. A page of $I$ has tip outside $J$. If a page of each owner shares an edge with the other page, their bases have the form $xy,xz$ and the pages are $xyd,xzd$ for one $d$ outside both owners. The shared edge $xd$ is free. If these pages are exposed, no triangle contains both bases.

*Proof.* The owners share at most one vertex. If $I=uva$ has page $uvd$ on $uv$, then $ad$ is absent by exposure of $I$. Thus $xd$ is either absent or a free leg, whereas it would be packed for $d\in J$. Each page therefore misses both vertices exclusive to the other owner. A shared side must consist of $x$ and a common tip. The edge $yz$ would put the pages in a four-clique with $x,d$. $\square$

We will use the following exchange test repeatedly. Delete a set of owners and insert distinct new triangles which are pairwise edge-disjoint and whose contacts all belong to the deleted owners. This is a packing since the remaining owners are untouched. For a maximum packing an increase in size is impossible. In A we will instead test the change of an explicit score.

## 3. Selecting omissions

Everything in this section is finite. A selected variable represents an edge to be omitted. A *clause* is a set of variables which cannot all be selected. A two-element clause is a *conflict*. There are also separate restrictions ensuring that an owner keeps at least one side. We keep track of these by distinct names called *slots*. A slot is selected exactly when the item carrying it is selected. As items are combined, one item can carry two slots. A restriction requires at least one of its slots to be unselected. Restrictions are disjoint as sets of slots. They do not contribute to clause degrees.

All weights are in twelfths of an edge. A selected ordinary item earns 12 units. In the proofs we need a simultaneous guarantee on the total saving.

### 3.1. A stable set with slot restrictions

A stable set is a set of pairwise nonadjacent vertices. We first prove a subcubic estimate.

**Lemma 3.1.** A graph of maximum degree at most three with no $K_4$ has a stable set of size at least one third of its order.

*Proof.* In a triangle-free graph take a largest stable set $S$. Every outside vertex has a neighbor in $S$. At most one outside vertex can have a given $s\in S$ as its only neighbor in $S$, since two such vertices are nonadjacent and could replace $s$. Counting across the cut gives $2|V\setminus S|-|S|\le3|S|$.

For the induction step we use a simple observation. Among vertices of degree at most two, call a pair bad if joining them creates a new four-clique. They must be nonadjacent and have the same two neighbors, themselves adjacent. Bad pairs form a matching. Indeed, three distinct vertices with those two common neighbors would give each of the neighbors degree at least four, including the edge joining the neighbors.

Now remove a triangle. Each corner has at most one outside neighbor. If some corner has none, extend a stable set obtained by induction by this corner. Otherwise the outside neighbors have degree at most two after removal. There cannot be just one, by exclusion of $K_4$. If there are two, one was attached twice and now has degree at most one, so the pair is safe. If there are three, choose a safe pair by the observation. Join this pair, allowing an existing edge, and use induction. One of the two vertices is missed, so a corner attached to it can be added back. We gained one vertex for the three removed. $\square$

**Lemma 3.2 (terminals).** Let the conflict graph on a set $U$ of items have maximum degree two. Slot restrictions are pairs or triples. High items have weight 4 or 3 and at most one slot. Low items have weight 2 or 1 and at most two slots. Each item has at most one slot in the union of all pair restrictions. If it has such a slot its weight is 3 when high and 1 when low. There is a stable set respecting all restrictions with twelve times its size at least the sum of the weights.

*Proof.* First let $J$ be any family of two- or three-element subsets of $U$, possibly intersecting. Put $D=\bigcup J$. We claim there is a stable set $S$ containing no member of $J$ in full, with
$$
4|U|+2|D|\le12|S|+6|J|. \tag{1}
$$

Suppose first that the sets are disjoint, with $q$ pairs. Join the two entries of each pair. For each triple in turn, join two of its entries without creating a new four-clique, using the observation in Lemma 3.1. Its three vertices still have degree at most two when considered. The graph stays subcubic. Every four-clique is a whole component and was already present after the pair operations. At that stage only the at most $2q$ endpoints of the added pairs could have degree three. Thus the number $c$ of four-cliques satisfies $4c\le2q$. Select one vertex in each and apply Lemma 3.1 to the rest. Then $12|S|\ge4|U|-4c\ge4|U|-2q$, giving (1) since $2|D|=6|J|-2q$.

In general induct on the sum of the set sizes. If a triple shares a point with another set, remove that point from the triple. The union is unchanged, the stronger condition suffices, and removing a duplicate can only reduce $|J|$. Otherwise any overlap is between pairs. For a point in $j\ge2$ pairs leave the point unselected and delete it and all these pairs. The left side of (1) falls by at most $4+2(j+1)\le6j$. The inductive bound therefore suffices.

Project each slot restriction to the set of items carrying its slots and suppress duplicate sets. Each projection has size two or three by the slot bounds. Apply (1) to these sets. If $x$ carries $m_x$ restricted slots of which $p_x$ are pair slots, its weight satisfies
$$
w_x+2m_x+p_x\le\begin{cases}4 & \text{if }m_x=0,\\6 & \text{if }m_x>0.\end{cases}
$$
Each original restriction contributes six to the sum of $2m_x+p_x$. There are at least $|J|$ original restrictions, and the items with $m_x>0$ form $D$. Summation followed by (1) proves the lemma. $\square$

### 3.2. Spokes and longer clauses

Allow in addition *spokes*, items of weight 6 with no slots. Call the high and low items terminals. Use the following parity test on the simple conflict graph.

* The graph induced by the spokes and any set of at most one terminal is bipartite.
* The graph induced by the spokes and any two high terminals is bipartite.

**Lemma 3.3.** Suppose the parity test holds and each item has conflict degree plus number of occurrences in longer clauses at most two. Occurrences in a longer clause count with repetition, and its length is at least three. Then one can meet the target of Lemma 3.2 for all items, respecting all clauses and slot restrictions.

*Proof.* First eliminate longer clauses. A connected component with $n$ items has at least $n-1$ edges, hence room for at most two long-clause occurrences. Choose entries of one long clause in different components and replace the clause by a conflict on those entries. This suffices to satisfy it, preserves capacity and preserves each bipartiteness test. Whenever both ends are in a tested subgraph, flip colors on one side if necessary. Repeat until only conflicts remain.

Induct on the number of spokes. With no spokes use Lemma 3.2. If two spokes are adjacent, remove both and join their two other neighbors if both exist. These neighbors cannot coincide, since that would give a triangle with at most one terminal. Degree stays at most two. Every required coloring restricts to one for the smaller problem, since the path of length three through the removed spokes had oppositely colored ends whenever both were present. At most one of the outside neighbors is selected. Add back a spoke with no selected outside neighbor, gaining 12 for weight 12.

We may now take a spoke whose neighbors are all terminals. If their total weight is at most six, remove the spoke and its neighbors, dropping every restriction touched by a removed terminal. Select the spoke on return and leave these neighbors unselected. This satisfies the dropped restrictions and gains 12 for weight at most 12.

Otherwise the spoke has two distinct high neighbors of weights $i,j$ with $i+j>6$. They are nonadjacent by parity. Replace the three items by a single low terminal of weight $i+j-6$ with the slots of both ends and their remaining conflicts. Its degree is at most two. If there is a pair slot, the weights must be 3 and 4, giving weight 1 and only one pair slot. The new parity tests involving this low terminal involve no other terminal. Color the old spokes and the two high ends. The ends have the same color through the intervening spoke, so the merged terminal can take that color. All other tests are inherited by restriction. If the merged terminal is selected, select both ends on return. Otherwise select just the spoke. Slot decisions agree in either case. One selection has been gained and the total weight restored increases by 12. This proves the induction. $\square$


### 3.3. Bases that may be released

For the two applications take three disjoint sets of variables, **spokes**, **ordinary terminals** and **marked bases**. Each original terminal has at most one slot. The restrictions are disjoint triples or pairs of those slots. Original terminals have weight 4 except that an entry of a pair has weight 3. Spokes have weight 6. A marked base $b$ has no initial weight. Its mark $(a,d)$ specifies a spoke $a$ and a payment label $d$ (later an actual graph edge). Releasing $b$ means selecting it while leaving $a$ unselected and paying $d$. Paying a label once suffices for every release using it.

Clauses are sets of size at least two. A clause containing a permanently unselectable side is harmless and may be kept. Each spoke and original terminal belongs to at most two clauses, each marked base to at most one. The original binary clauses form a triangle-free graph. We need the following rule in both applications.

**Seed rule.** A conflict between two spokes supplies distinct marked bases designating those spokes, with the same label and no conflict between the two bases. Each base has a unique mark. Each designated spoke determines its base.

There are two alternatives for the remaining hypotheses.

* **A.** No four distinct spokes occur in order along three consecutive conflicts.
* **B.** There are only triple restrictions. No two marked bases conflict. If a marked base with label $d$ conflicts with a spoke, some base designates that spoke with label $d$.

**Lemma 3.4 (selection with payments).** Under either alternative, let $s$ count spokes, $u$ ordinary terminals and $p$ slots in pair restrictions. There are a selection $S$ of variables and a set $H$ of payments which respect every clause, restriction and release rule and satisfy
$$
6s+4u+12|H|\le12|S|+p. \tag{2}
$$

*Proof.* Start with singleton items for all spokes and ordinary terminals. The bases are initially absent. An item subsequently introduced is a *bundle* of one or two marked bases with one common label. It represents a joint choice of its entries. The algorithm replaces odd cycles by fewer items and solves the resulting problem recursively. We give the invariant first because the bases of one replacement may participate in a later cycle.

**Current items.** Items are disjoint sets of variables. No item contains both ends of an original conflict. As long as a spoke is present, the base designating it, if any, is absent from every item. Spokes remain singletons of weight 6. All other items are terminals satisfying the weight and slot conditions of Lemma 3.2. In A all bundles are low. In B the possible terminal weights are 4 and 2. Each slot still in use has a unique carrier. B retains all slots. In A we require a restriction only while all its slots have carriers.

Keep the **original clauses** fixed. Two different items conflict if an original binary clause joins their entries. When all entries of a longer clause are present, list the items carrying them, with repetitions. An item has total incidence capacity two, even counting occurrences in clauses with absent entries. For a singleton this follows from the hypothesis. A bundle has at most two entries of capacity one each. Suppressing duplicate conflicts can only reduce the degree.

**What the recursion returns.** Let $W$ be the total weight of the current items. We seek selected items $Q$, pending bases $E$ and payments $H$ with
$$
W+12|H|\le12(|Q|+|E|). \tag{3}
$$
No original clause may be contained in $(\bigcup Q)\cup E$. Each required restriction must have an unselected carrier. Each pending base designates a present unselected spoke, so the base itself lies in no current item. Its label must either be in $H$ or be the label of a selected bundle. A selected bundle thus backs a payment until the step which created it is undone. At the initial stage there are no bundles. Hence the selected singleton entries together with $E$ give the desired $S$, and (3) gives (2).

If the parity test holds, apply Lemma 3.3 to the current conflicts, longer lists and required restrictions. Take $E=H=\varnothing$. A clause with an absent entry is then automatically satisfied. This includes the empty problem.

**A failed parity test.** In the tested induced graph take a minimal nonbipartite vertex set. It is an odd cycle $C$ since degree is at most two. Indeed a component of maximum degree two is a path, a cycle or a singleton, by following successive unused edges. Paths and even cycles admit alternating colors. Put $n=|C|$. There are no terminals on $C$, one terminal, or two high terminals. Each item of $C$ already uses its entire capacity on the two distinct neighbors. In particular **every original clause touching a variable of a cycle item is binary and goes to another item of this cycle**, even when clauses with absent entries are counted. This saturation will protect the reverse step.

We use the following count. If at most $2m$ positions of an odd cycle are forbidden, $m\ge1$, a stable set avoiding them has size at least $(n+1)/2-m$. Delete the forbidden positions, or one arbitrary position if none is forbidden. The remainder is bipartite, so a larger color class suffices, rounding up. In particular we can avoid all the terminals and take at least $(n-1)/2$ spokes.

**Replacing the cycle.** Each new bundle uses bases designating spokes on $C$. They are fresh because these spokes are still present. Distinct designated spokes give distinct bases. The new items satisfy the disjointness and absence conditions, since their designated spokes now disappear. We specify the cases, denoting total cycle weight by $W_C$ and the sum of the new weights by $W_N$.

1. **No terminals.** The original conflicts exclude a triangle. Thus $n\ge5$ and A is impossible by the four-spoke restriction. In B the seed rule gives a common label around the cycle. Indeed each shared spoke determines the same base and mark on both incident conflicts. Choose four distinct spokes and partition their four bases into two pairs. Introduce the pairs as bundles of weight 4 each without slots. All marked bases are mutually nonconflicting in B.

2. **One terminal.** There are adjacent spokes. Introduce the pair of their bases from the seed rule, giving the new terminal the old terminal's weight and slots. In A, length at least five would give four consecutive spokes. At length three the terminal must be an older bundle, since the original conflicts contain no triangle. Its weight in A is therefore at most 2, as required. In B either terminal weight is allowed.

3. **Two high terminals, $n\ge5$.** There are more spokes than terminals, hence two adjacent spokes. For weights $i,j$ of the terminals put $w=i+j-6$. If positive, introduce the seed pair of bases on these spokes as a bundle of weight $w$, transferring both terminals' slots. It has at most two slots. A pair slot forces one old weight to be 3, so in the positive case there is only one such slot and $w=1$. In B the new weight is 2. If $w=0$, which occurs only in A, introduce nothing and temporarily discard the cycle slots. On return we will leave both terminals unselected.

4. **Two high terminals, $n=3$.** At least one terminal is a bundle, by the original triangle exclusion. This leaves only B. Choose such a bundle $X$ with label $d$. Its conflict with the single spoke comes from one of its bases. The propagation hypothesis supplies a base designating that spoke with label $d$. Introduce this one base as a singleton bundle of weight 2 carrying the old terminal slots.

In all cases the number of items strictly decreases. The seed rule, or the prohibition of conflicts between bases in B, ensures that no internal conflict is introduced. Only the two bundles of case 1 share a replacement step, and they have no slots. The remaining slot and weight conditions are exactly those checked above. The construction thus preserves the invariant and terminates.

**Reverse step and cost.** Solve the new problem first. Let $U$ be the chosen new bundles, $m=|U|$, and $B_U=\bigcup U$. Remove these $m$ items from the selection and add their entries to the pending bases. We select a stable set $L$ of old cycle items and add a set $K$ of payments. It suffices for (3) that
$$
W_C+12(m+|K|)\le W_N+12(|L|+|B_U|). \tag{4}
$$
Indeed, this accounts for the changed weights and for the disappearance of the selected new items. The new pending entries are disjoint from the recursive pending set, which lies outside all recursive items. Payments are combined by union.

In cases 1–3 we have
$$
W_C+6\le 6n+W_N.
$$
For case 1 the extra weight is 8. In case 2 the new weight equals the sole terminal weight. In case 3 it equals $i+j-6$, including zero. If $m=0$, pay nothing and select at least $(n-1)/2$ spokes, giving (4). For $m>0$, pay the one common label, so $|K|=1$. Avoid the $2m$ designated spokes and take $|L|\ge(n+1)/2-m$. Since $|B_U|=2m$, the right side of (4) is at least $W_N+6n+6+12m$, as needed.

In case 4, $W_C=14$ and $W_N=2$. If the new item is unselected, take the spoke. If selected, take just $X$, leaving the spoke unselected. The old bundle $X$ now backs label $d$. No payment is added in either choice. The two comparisons in (4) are $14\le2+12$ and $14+12\le2+24$.

**Reverse step and feasibility.** A recursively pending base still designates a present unselected spoke outside $C$. In fact the new items are all terminals, so every recursive spoke is a surviving old spoke. Consequently the old pending bases, like the entries of $B_U$, lie outside the entire old item set. The newly pending bases have their spokes unselected by construction. If a pending payment was backed by a selected new bundle, the payment has now been made or backed by $X$ of the same label. This handles chains of such obligations. The recursion is undone one step at a time in reverse order.

Before adding $L$, the union of selected entries and pending bases has not changed. Any newly violated clause would have to meet $L$. By saturation its other entry belongs to a different item of $C$, and cannot be pending. A violation would therefore select two conflicting items of $L$. For slots, an unselected carrier outside the cycle remains unselected. If a restriction relied on an unselected replacement carrier, the old terminals of this cycle are all left unselected. The only step with two new bundles carries no slots. With no replacement, all old terminals are again left unselected, securing every newly reinstated restriction. These observations prove the full return invariant, hence (2). $\square$


## 4. Theorem B

Fix the maximum packing $P$ supplied by B. Every triangle outside it has a contact, since otherwise we could add it. All triangles are exposed. Pages of an owner must have the same base, since by Lemma 2.1 two on different sides could replace the owner and increase the packing. Call an owner with pages active and its other two sides spokes. An owner with no pages is bare. Throughout this section we use this one $P$ for contacts and test against arbitrary larger packings. We place no multiplicity condition on a competitor.

Call an outside triangle with exactly two contacts *binary*. Mark the two spokes in each binary triangle on two active spokes. If a binary triangle has as contacts the base of an owner with a marked spoke and a spoke of another active owner, mark the latter spoke too. Take the least closure under this rule. It is obtained after finitely many additions. A base is marked when one of its owner's spokes is marked.

### 4.1. Exchange certificates

**Lemma 4.1.** For each marked spoke $xa$ of an owner $xya$ with base $xy$, there is exactly one page $xyd$. Here $x$ is the common endpoint of the base and spoke. The ordered pair $(x,d)$ agrees at the ends of each initial marking and at the source and target of each propagation step.

*Proof.* At an initial binary triangle $X$ take an arbitrary page of each owner. Each avoids $X$ in edges by Lemma 2.1. The two chosen pages must meet along an edge, since otherwise they and $X$ would replace the two owners. Lemma 2.2 gives a common root $x$ on both bases and common tip $d$. The two spokes also meet at $x$ since it is the only common point of the owners. Fixing either page forces the other, so both are unique.

We will certify a marked spoke using a *route*. For an owner $I$ with the stated base, spoke and unique page, a route consists of a set $D$ of owners containing $I$ and a set $R$ of $|D|$ pairwise edge-disjoint outside triangles with all contacts in $D$. Require also that

* no member of $R$ uses the terminal base $xy$ of $I$,
* every member contains $x$, and
* for each $T\in R$ and each point $z\in T\setminus\{x\}$, either $z=d$ or $xz$ is packed.

The initial marking gives routes in both directions. Use both owners for $D$ and take $X$ together with the **other** owner's page for $R$. In each certification we keep a set $M$ of owners containing $D$ such that every owner of $M$ has a route with the same $(x,d)$, using owners only in $M$. The initial two owners meet this condition.

We need a separation fact. Suppose a binary triangle $Y$ uses the terminal base $xy$ and a side $k$ of an owner $J\notin D$. For this fact $k$ may be any side. Write $u$ for the intersection of $xy$ and $k$. The edge $ud$ is free from the page at $I$, so $d$ lies outside $J$ and outside $Y=xy\cup k$ (viewing edges as vertex pairs). For $T\in R$, a common point $z\ne x$ of $Y,T$ would give a packed side $xz$ by the route condition. It would have to be $xy$, unused by $R$, or $k$, whose owner is outside $D$. Thus $Y$ meets $T$ only at $x$.

Also $J$ and $T$ have no common point $z\ne x$. Otherwise $x$ cannot lie in $J$, since $xz$ would be a packed contact of $T$ owned outside $D$. And $z$ cannot lie in $Y$ by the preceding paragraph. Now $Y,J$ share $k$ and their remaining points $x,z$ are adjacent in $T$, giving a four-clique. This proves both separation assertions.

Consider a propagation step with this $Y$ and with $k$ a spoke of $J$. First suppose $J\notin M$. Enlarge the route by $J$ and $Y$. The new triangles are pairwise edge-disjoint and still balance the number of owners. Any page $Z$ of $J$ must meet one of these triangles along an edge, since otherwise we could also insert $Z$ for a strict improvement. It avoids $Y$ by Lemma 2.1. Its shared edge with some $T\in R$ meets its base in $J$, hence contains $x$ by the second separation assertion. It is free since the sole packed side of $Z$ belongs to $J$. The route condition now forces this shared edge to be $xd$. Thus $x$ lies on the base of $J$ and $d$ is its page tip. Since $I,J$ meet only at $x$, also $u=x$, so $k$ contains $x$. This proves uniqueness for every choice of $Z$.

The enlarged route at $J$ leaves its base unused. The old triangles had no contact at $J$, and $Y$ uses only its spoke there. Both sides of $Y$ at $x$ are packed. We can therefore add $J$ to $M$ while retaining all prior certificates.

If $J\in M$, the existing route there already has root $x$ and tip $d$. Since both owners contain $x$, their only meeting point is $x$, so $k$ is the unique spoke at that endpoint of the base of $J$. Use its existing certificate. This covers revisits without assuming the propagation sequence is simple. Finally the base and spoke determine $x$ and the unique page determines $d$, so certificates reaching the same spoke agree. $\square$

### 4.2. Two simultaneous routes

**Lemma 4.2.** No owner has two marked spokes. No binary triangle has two marked bases as its contacts.

*Proof.* We use a consequence of $K_4$ exclusion. If two families of triangles have distinct adjacent roots $x,x'$ respectively, each triangle contains its own root and none contains the other root, then triangles from different families cannot share an edge. Its two endpoints together with $x,x'$ would give a four-clique.

If an owner's two spokes were marked, take their routes $(D,R),(D',R')$. Their roots are the two endpoints of its base. Neither family uses this base, so each misses the other root. The families are edge-disjoint by the observation. Their union has $|D|+|D'|$ triangles and deletes fewer owners because the terminal owner belongs to both. This contradicts maximal size.

Now let $Y$ be binary on two marked bases. Take routes for them with roots and tips $(x,d),(x',d')$. As in the separation proof, both tips are outside $Y$, since the edges from the meeting point of the bases to the tips are free. The tips differ, or all of $Y$ would be adjacent to that common tip. The two certifying sets $M,M'$ must be disjoint since a common owner would have its unique page with both tips. Thus $D,D'$ are disjoint.

The separation fact in Lemma 4.1 applies to $Y$ at both ends, so it avoids both replacement families in edges. When $x\ne x'$, the roots are adjacent in $Y$ and the same fact shows that each replacement family misses the other root. The opening observation applies. When $x=x'$, a shared point $z\ne x$ would give $xz$ packed in both routes, impossible since the owner sets are disjoint, or free in both, forcing $d=d'=z$. A packed edge cannot also be free. Thus the two families are again edge-disjoint. Their union together with $Y$ gives $|D|+|D'|+1$ triangles in place of $|D|+|D'|$ owners, impossible. This argument only excludes a triangle with **exactly** two contacts of the indicated kind. $\square$

### 4.3. The cover

Keep every unmarked base. The variables are the spokes, the bare sides as weight-4 terminals, and the marked bases. Each bare owner gives a slot triple on its three sides. Give a marked base its unique marked spoke and payment label $xd$ from Lemmas 4.1 and 4.2. The spoke determines its owner and base. For each outside triangle with at least two contacts use its full contact set as a clause, ignoring those already met by a kept base.

The binary conflicts have no triangle. Three such conflicts would come from three different outside triangles meeting pairwise in three distinct packed edges, contrary to Lemma 2.1. The seed rule and propagation are exactly the marking rules with the common label just proved. Lemma 4.2 excludes conflicts between marked bases. Here are the only uses of the cap in B. After its owner, a packed side has room for at most two further triangles. On a marked base its page uses one of those places, leaving at most one clause. These counts cover the full original family. In particular the leg $xd$ need satisfy no cap.

Apply Lemma 3.4 in alternative B. Writing $s$ for the number of spokes and $u$ for the number of bare sides, we have $6s+4u=12|P|$, since an active owner gives two spokes and a bare owner three sides. Use the cover
$$
(E(P)\setminus S)\cup H.
$$
An active owner keeps its base or its designated spoke. All its pages are covered by the base, or its unique page is covered by the paid leg. Each bare owner keeps a side by its triple. Every other outside triangle has a kept contact. Thus the edges are actual graph edges and
$$
\tau(G)\le 3|P|-|S|+|H|\le 2|P|=2\nu(G)
$$
by (2) with $p=0$. This proves Theorem B. $\square$


## 5. Theorem A. Blocks and the choice of a packing

Assume from now through Section 8 that $b_G(e)\le3$ on every edge. A triangle contained in a four-clique need not obey the exchange geometry used in B. We will handle these triangles inside small blocks and use Lemmas 2.1 and 2.2 outside.

### 5.1. Separating the four-cliques

**Lemma 5.1.** The four-cliques split into blocks with pairwise disjoint edge sets. Each block induces a $K_4$, a $K_5$ minus one edge, or a $K_5$. Every triangle in the induced graph of a block lies in a four-clique of the block.

*Proof.* Group four-cliques by chains of shared edges. Two distinct ones sharing an edge share exactly three vertices. Otherwise the edge would have four different common neighbors. On the five vertices of this pair we have a common triangle $abc$ and two tips $s,t$ adjacent to all of $a,b,c$. The only undecided edge is $st$.

Every edge of $abc$ already has three common neighbors. If another four-clique shares an edge with either original clique, it either equals it or shares a triangle with it. That triangle contains an edge of $abc$, so saturation forces the fourth vertex into the same five vertices. If $st$ is absent there are just the two original four-cliques there. If it is present all ten edges are saturated. Thus the entire group stays inside these five vertices. Every edge of the induced graph belongs to a four-clique there, and so does every triangle by inspection. Isolated four-cliques give the remaining groups. This proves both the classification and edge disjointness. $\square$

No outside triangle uses an edge of a five-clique. Set the five-cliques aside, removing their triangle families. In each we can pack two triangles sharing only a vertex and cover by four edges, namely all edges within the classes of a partition of sizes two and three. Each triangle has two vertices in one class. These choices combine with any packing and cover of the remaining triangles, even if pieces share vertices.

Call the remaining blocks **singles** and **doubles**, respectively a $K_4$ and the union of two four-cliques on common core $abc$ with nonadjacent tips $s,t$. A triangle inside a block is a *face*. The remaining triangles are **exterior**, exactly the exposed triangles of Section 2. Block edges are *tags*, and other edges in the remaining triangles are *ordinary*. Each tag has at most one exterior triangle since there are already at least two internal faces through it. In a double only the six *wings*, joining a tip to a core vertex, can be used outside. An exterior triangle has at most one tag of a given block, since two would place the whole triangle in that block.

### 5.2. The optimum

For an exterior packing $P$ let $T_U$ be the tags of block $U$ used by $P$, called occupied, and set $k_U=|T_U|$. Let $\ell_U$ be the maximum number of pairwise edge-disjoint faces of $U$ avoiding $T_U$. Call it the rank of $U$. We use two elementary tests.

* A single has rank one if the occupied tags form a star, meaning that they have a common endpoint, with the empty set allowed. Otherwise it has rank zero. Indeed, omitting a vertex gives a face avoiding precisely the three edges at that vertex. Two faces always share a side.
* A double has rank at least one since the core is available. Its rank is two exactly when $T_U\subseteq\{sx,ty\}$ for distinct $x,y\in\{a,b,c\}$. A pair of disjoint-in-edges faces must use opposite tips, since two faces of either constituent four-clique intersect in an edge. Their core pairs must differ. Equivalently they omit different core vertices $x,y$, and the only wings left free are $sx,ty$. Conversely those faces work under the stated condition. Three faces cannot fit, since each lies in one of two four-cliques.

Put
$$
L=\sum_U\ell_U,\qquad K=\sum_U k_U,\qquad R=|P|+L.
$$
Choose $P$ to maximize, in lexicographic order,
$$
(R,\ |P|,\ K).
$$
There are finitely many candidates including the empty packing. **Fix this $P$ throughout.** Its triangles are the owners. There is a simultaneous packing of size $R$ in the remaining family. Take $P$ and one realizing packing of faces at every block. The latter avoid the occupied tags and have disjoint supports across blocks. This is the packing used for the final bound.

**Lemma 5.2 (comparison).** Suppose we delete $q$ owners and insert $m$ distinct exterior nonowners, pairwise edge-disjoint and using only contacts of the deleted owners. Denote values at this competing packing by primes. If $m>q$, then
$$
L-L'\ge m-q+1. \tag{5}
$$
If $m=q$ then $L'\le L$, and at equality $K'\le K$.

*Proof.* The exchange gives a packing. For $m>q$, equality $R'=R$ would improve the second coordinate, so $R'\le R-1$. At equal exterior size compare first the ranks and then the occupied tags. $\square$

Thus **one extra exterior triangle costs at least two net ranks**, including any gains at other blocks. We never replace the fixed packing by a competitor after testing it.

### 5.3. Assignments

Call an occupied tag of a rank-zero single *critical* if deleting it leaves a star. Removing its owner restores rank one there. An owner has at most one critical tag. Indeed it has at most one tag of any block. Recovering ranks at two blocks by removing one owner would improve $R$, since deletion alone cannot decrease any rank.

An owner with three tags needs a purchase inside a block. Call such an owner all-tag and let $h$ count them. Assign each to one of its three incident blocks, recording its tag there. At a rank-zero single with $k_U=2$ the occupied edges are opposite and both are critical. Force all incident all-tag owners to be assigned there. At every other block impose capacity $\lceil k_U/3\rceil$.

**Lemma 5.3.** The assignment can be made so that every block incident with a critical tag of an all-tag owner receives some assignment.

*Proof.* The forced choices are consistent by uniqueness of a critical tag. No remaining owner to be assigned touches a forced block. Give each other block as many copies as its capacity. Any $j$ remaining owners have $3j$ distinct occupied tags among the neighboring blocks, which therefore have at least $j$ copies altogether. Hall's marriage theorem gives the assignment.

For completeness, the finite matching assertion follows by induction on the number of owners. If a nonempty proper subset has exactly its size in neighboring copies, match that subset by induction and delete its neighborhood. The condition for the rest follows by adjoining that subset in the original count. Otherwise each nonempty proper subset has a spare neighbor, so assigning one owner arbitrarily and deleting its copy preserves the condition. Zero and one owner are immediate.

Among allowed assignments maximize the number using critical tags. If a block as in the statement received none, it is not forced. Move the owner of such a critical tag there. It has no other critical tag, hence was not forced elsewhere, and the new block has room. This contradicts maximality. $\square$

Write $A_U$ for the set of assigned tags at $U$. We will only need $\sum_U|A_U|\le h$.

### 5.4. Purchases and possible losses

We now specify four pieces of data at each block $U$. The set $F_U$ consists of **permanent purchases**, $D_U$ of unoccupied tags called *risks*, and $B_U$ of *requests*. A request is a **chosen** critical tag whose owner has at least one ordinary side. It asks that the tag be bought unless a replacement is certified. The integer $n_U$ bounds the number of block purchases before any saving from such a replacement.

**Lemma 5.4 (block choices).** We can arrange the following properties simultaneously.

1. In twelfths of an edge the cost satisfies
$$
12n_U+6|D_U|\le24\ell_U+6k_U+6|A_U|+6|B_U|. \tag{6}
$$
2. For any competing exterior packing a block loses at most one rank. If it loses a rank, some **newly occupied** tag in $T'_U\setminus T_U$ belongs to $F_U\cup D_U$, or the block is a single and the newly occupied tags by themselves fail to form a star.
3. Requests occur only at singles of rank zero with two or three occupied tags. At most one request is made at a three-tag single. Suppose $S$ is a set of omissions and $H$ a set of paid edges. Require that each omitted request be at a block with three occupied tags and some edge of that block in $H$. Then there exist block purchases $C_U$ such that
$$
\begin{aligned}
F_U\cup A_U\cup(B_U\setminus S)&\subseteq C_U,\\
|C_U|+|B_U\cap S|&\le n_U,
\end{aligned} \tag{7}
$$
and $C_U\cup H$ covers every face of $U$.

*Proof.* Suppress $U$ in the local data. In a single the opposite $e^*$ of an edge $e$ joins the other two vertices. Every opposite pair covers all faces. In a double, for any core vertex $z$, take $sz,tz$ and the edge of the core opposite $z$. This covers the core and every face on either tip. The rank tests prove the one-unit limit on a loss. Take unspecified sets empty. When we fix a cover permanently, take it for $F$ and $C$ and its size for $n$.

**Singles of rank one.** Here $k\le3$, so there is at most one assignment.

* For $k=0$ take $n=2$ and choose any opposite pair at the end. A drop requires arrivals failing the star test. Both sides of (6) equal 24.
* For $k=1$ without an assignment, write $e$ for the occupied edge. Fix an opposite pair avoiding both $e$ and $e^*$. Put $D=\{e^*\}$. New edges avoiding $F\cup D$ can only be the two edges of the third opposite pair. If they form a star, at most one arrives and it meets $e$. Even retaining $e$ then leaves a star. The cost is $24+6=30$.
* Otherwise choose a center of the occupied star. Fix an opposite pair containing the assignment if present. Take for $D$ all edges missing the center outside that pair. At most two remain, all unoccupied. Arrivals avoiding $F\cup D$ preserve the star. Here $k+|A|\ge2$, funding at most 36 units.

**Singles of rank zero.** No loss is possible and $k\ge2$.

* For $k=2$ request every unassigned occupied edge. They are critical and the forced assignments exclude all-tag owners from the requests. Buy the occupied opposite pair at the end. No request here can be omitted under the condition in part 3. We have $n=2$ and $6(k+|A|+|B|)=24$.
* For $k=3$ without an assignment, two of the three edges meet, since four vertices cannot contain three disjoint edges. Request the third edge $b$. It is critical and Lemma 5.3 excludes an all-tag owner. Take $n=2$, funded by $6(3+1)=24$. Normally buy $b,b^*$. If $b\in S$, take an edge $f$ of this block already in $H$ and buy only $f^*$. This saves one block purchase. **Neither provisional edge belongs to the permanent set.**
* Otherwise fix an opposite pair containing one assignment if present, adding a second assignment if needed. For $k=3$ there is one assignment, and for $4\le k\le6$ at most two. In both ranges
$$
12[2+\max(0,|A|-1)]\le6(k+|A|).
$$

**Doubles.** For rank one we have $2\le k\le6$. Fix the three-edge cover described above, choosing $z$ to include an assignment if present, and add a second assignment if needed. The cost is at most $24+6(k+|A|)$, since a second assignment requires $k\ge4$. Rank cannot fall.

For rank two, choose distinct $x,y$ with $T\subseteq\{sx,ty\}$. There is at most one assignment. Fix the three-edge cover at $z$ containing it if present. With no assignment choose $z$ outside $\{x,y\}$. Put in $D$ all wings outside $\{sx,ty,sz,tz\}$. They are unoccupied. Avoiding $F\cup D$ keeps all occupied wings in the rank-two pattern. For $k=0$ at most two risks remain, so the cost is at most $36+12=48$. For $k>0$ at least three distinct wings were excluded, giving at most $36+18=54$, covered by $48+6k$. This completes all choices. $\square$


## 6. Exterior exchanges and the cost of losses

Let $\mathcal X$ consist of the exterior triangles outside $P$ avoiding $\bigcup_U F_U$. All other exterior nonowners already have permanent coverage. Freeze $\mathcal X$ now. In particular no future choice of an opposite pair, incidental coverage by a payment or later replacement changes it. Use *page* and *binary triangle* only for members of $\mathcal X$ with one and two contacts, respectively. Contacts must be ordinary since a tag is on at most one exterior triangle.

Put $D=\bigcup_U D_U$ and write $\delta(X)=D\cap E(\{X\})$ for the risks on $X$. Risk sets on distinct exterior triangles are disjoint. All risks are at positive-rank blocks by the construction.

### 6.1. Bounding rank changes

For an exchange inserting members of $\mathcal X$, the arrivals at $U$ are the newly occupied tags there. They all lie on inserted triangles. By Lemma 5.4 a loss requires an arriving risk or arrivals failing the star test at a single. Suppose $N_0$ is any set of tags containing at least one tag of each losing block, and $g$ distinct blocks improve. Then
$$
L+g\le L'+|N_0|. \tag{8}
$$
Indeed each block can lose only one rank and distinct blocks cannot charge the same tag. Together with (5), a gain of one triangle outside requires $|N_0|\ge2+g$.

**Lemma 6.1 (attachments).** Call a triangle linked to an owner if it shares an edge with it. If all arrivals at a single come from triangles linked to the same owner, the arrivals form a star. If the owner has a tag there, there are no such arrivals.

*Proof.* Two distinct exterior triangles using tags of the same single cannot share an edge. Each has two vertices inside and one outside the single. Equal tags are excluded by uniqueness. Disjoint tags allow at most one common vertex. For adjacent tags a shared side would require a common outside vertex adjacent to three vertices of the single, contrary to exposure. This proves the second assertion. Otherwise the owner has at most one vertex in the single. A triangle bringing a tag and sharing a side with the owner must include that vertex in its tag. This proves the first assertion, including the case of no arrivals. $\square$

In particular, deleting an owner with a critical tag recovers a rank at its *source*, the single containing that tag, whenever no insertion brings a tag there. This holds if all inserted triangles are linked to that owner, even when other owners are deleted too. Also, one insertion alone can never fail the star test, having at most one tag per block.

### 6.2. Distributing the risks

For $X\in\mathcal X$ with no contacts, insert $X$ alone. We may take $N_0=\delta(X)$ in (8), so $|\delta(X)|\ge2$. Choose a side of each such triangle to buy. Write $z$ for their number and $Z$ for the chosen set of at most $z$ edges.

For **each** $X\in\mathcal X$ with contacts, choose a single owner of one of the contacts and send all risks of $X$ to this owner. This includes triangles with multiple contacts. A page must send to its own owner. Let $e_I$ count the risks sent to $I$ and $E=\sum_{I\in P}e_I$. Disjointness and the single recipient give
$$
2z+E\le |D|. \tag{9}
$$
Unused risks need not be sent. The owners with three tags counted by $h$ are separate from the $z$ nonowners.

At an owner $I$ write $o,t$ for the numbers of ordinary sides and tags, $j$ for the number of **sides** with pages, $r$ for the number of requests on its tags, and $e=e_I$. Thus $o+t=3$, $j\le o$, and $r\le1$ by criticality. A request requires $t\ge1$ and $o\ge1$.

**Lemma 6.2 (pages).** The following tests hold at every owner.

1. If $j\ge2$, then $e\ge2$.
2. If $r=1$, every page has a risk.
3. If a page $W$ has $|\delta(W)|\le r$, the total number of tags on $W$ is at most $t$.

*Proof.* Take two pages on different sides. They are edge-disjoint by Lemma 2.1 and can replace $I$. All arrivals at a single form a star by Lemma 6.1. Thus their risks suffice in (8), so there are at least two, all sent to $I$.

Now replace $I$ by a single page $W$. At most $|\delta(W)|$ ranks can be lost. If requested, removing $I$ gains a rank at its source by Lemma 6.1. Equal exterior size excludes a net rank increase and proves the second claim. When $|\delta(W)|\le r$, the rank sum therefore ties. The third optimization coordinate gives $K'\le K$. We lose the $t$ tags of $I$ and gain all tags of $W$, since no tag occurs on two exterior triangles. This proves the third claim. $\square$

### 6.3. Which bases may be released

We call an owner *live* in either of two situations.

* In the **real** case $j>0$ and $e\le r$. Then $e=r$ and $j=1$ by Lemma 6.2. The unique side with pages is its base. There may still be more than one page on that side.
* In the **auxiliary** case $j=0$, $r=1$ and $e=0$. The requested tag is its base.

At a live owner its ordinary sides other than the base are **spokes**. For a real owner with a spoke, the base and this spoke are ordinary, so $t\le1$. Since all risks of any of its pages come to it, Lemma 6.2 gives at most one tag per page. If a page has a risk, that is its only tag, and $r=1$.

A binary triangle on two live spokes has **no risk**. Its recipient must be one of its two owners. An auxiliary owner receives none. A real owner has $e=r$ and, when $r=1$, already receives a risk from a page. A binary triangle cannot send that same risk. This proves the assertion for either choice of recipient.

## 7. Compatible payments in A

Consider a binary triangle $X$ on spokes of live owners $I,J$. Call each such spoke *participating*. Its owners are distinct and intersect just at the common endpoint $x$ of the spokes. We first find the edge which can pay for releasing both bases.

Two requests on owners meeting at a vertex have distinct sources. In fact, the only single with two requests has two opposite occupied tags. Exterior owners on these tags cannot meet. Their only possible common point would be outside the single and adjacent to all four vertices, making a five-clique, contrary to the block classification.

### 7.1. The three kinds of pairs

**Lemma 7.1.** The two bases both contain $x$. There is a point $d$ outside the owners such that adjoining $d$ to either base gives a triangle on the common free edge $xd$. At a real end this triangle is the unique page of its owner. At an auxiliary end it is internal to the source, which has three occupied tags, and $xd$ is an edge of that block. The tip $d$ at each end is determined by the owner and its base. No conflict of the original binary triangles joins the two bases.

*Proof.* **Two auxiliary ends are impossible.** Delete $I,J$ and insert $X$. The two sources improve by Lemma 6.1. The triangle carries no risk and a single arrival always forms a star. There is no loss. This improves $R$ even after losing one exterior triangle.

**Two real ends.** Choose any pages $W,Z$ of $I,J$ respectively. Each avoids $X$ in edges by Lemma 2.1. If they also avoid one another then $W,Z,X$ can replace $I,J$. A set sufficient for (8) is the set of all tags of $W$ together with $\delta(Z)$. Indeed away from the blocks reached by a tag of $W$, only $Z,X$ can bring tags and both are linked to $J$. The star test holds there and $X$ has no risk.

The set has size at most two by Section 6.3. If $Z$ has no risk this bound falls to one, contradicting (5). Reversing $I,J$ gives the same conclusion for $W$. Thus both pages have risks, using their sole tags on positive-rank blocks. The owner $I$ has a request. Neither page can bring a tag to its rank-zero source, and $X$ is linked to $I$. Thus this source improves and (8) would require at least three tags, again impossible.

Consequently every such pair of pages meets in an edge. Lemma 2.2 gives the bases through $x$, the free leg $xd$ and the exclusion of a triangle on both bases. Fixing a page on either side forces the other page to have the same tip and hence to be unique.

**One auxiliary end.** Say $I$ has requested base $b$ in a single $U$ and $J$ has a real page $W$. Replace the two owners by $X,W$, edge-disjoint by Lemma 2.1. Both are linked to $J$, so all losses need risks. The only possible one comes from $W$. If present, $J$ has a request and recovers a rank at its source, distinct from $U$. It follows from Lemma 5.2 that $U$ cannot improve.

The triangle $X$ brings no tag to $U$ by Lemma 6.1. After deleting $b$ the other occupied tags form a star. For **every** possible center of this star, $W$ must supply an unoccupied tag at $U$ missing that center, or the rank would improve. If $k_U=2$ the remaining tag is opposite $b$. Every unoccupied tag meets it, so one of its endpoints would work as center. This is impossible since $W$ has at most one tag at $U$.

Thus $k_U=3$. The other two edges have a unique common vertex $v$, necessarily outside $b$ since the old rank was zero. Write $d$ for the fourth vertex outside $b\cup\{v\}$. The new tag misses $v$ and differs from $b$, so it joins one endpoint of $b$ to $d$. This endpoint belongs to $I$ and cannot be the page tip of $W$ by Lemma 2.2. Hence it is in $J$ and must equal $x$. The tag $xd$ is unoccupied, so it is a leg of $W$. Its tip is $d$, outside $J$, and $d$ is outside $I$ because $I$ is exterior and contains $b$. The source, $b$ and the other occupied edges determined $d$ before $W$ was chosen. This proves uniqueness of the page.

Adjoining $d$ to $b$ yields an internal triangle, never used in the exchange. The leg $xd$ permits the substitution in Lemma 5.4. No exterior nonowner can use $b$, which already occurs on $I$. Finally $W$ has a tag, so Lemma 6.2 forces $J$ to have one too. Its two ordinary sides are its base and the participating spoke. **A real owner with an auxiliary partner has only one spoke.** $\square$

### 7.2. The four-for-three exchange

**Lemma 7.2.** At most one spoke of any live owner participates.

*Proof.* Suppose both spokes of an owner $xya$ with base $xy$ participate. Its two partners must be real. Indeed two auxiliary ends are impossible, and if the central owner is real the last conclusion of Lemma 7.1 excludes an auxiliary partner. That lemma fixes the same tip $d$ for both pairings. Name the partners $xbz$ and $ycw$, and denote the two binary triangles by $X,Y$ and the partners' pages by $W,Z$. The last row lists candidates for tags, of which at most one per column can occur.
$$
\begin{array}{c|cccc}
 & X & Y & W & Z\\ \hline
\text{triangle} & xab & yac & xzd & ywd\\
\text{contacts} & xa,xb & ya,yc & xz & yw\\
\text{possible tags} & ab & ac & xd,zd & yd,wd
\end{array}
$$
The central triangle $xyd$ exists in both modes. Hence $ad$ is absent by exposure of $xya$. The partners are distinct since a common partner would contain $xy$. By packing neither partner contains $a$ or the other endpoint of $xy$. The tip $d$ is outside all three owners. Edges $bd,cd$ are absent by exposure of the partners with their pages, whereas $zd,wd$ are present. Thus $b\ne w$ and $c\ne z$. Also $b\ne c$, since equality gives a four-clique on $x,y,a,b$, and $z\ne w$, since equality gives one on $x,y,z,d$ containing an exposed page.

These separations ensure that $X,Y$ meet only at $a$, $W,Z$ only at $d$, and the two crossed pairs $X,Z$ and $Y,W$ are disjoint in vertices. The pairs at the same partner avoid each other in edges by Lemma 2.1. All four triangles can therefore replace the three owners. Only those owners supply their contacts.

New tags on $X,Y$ can be only $ab,ac$, both through $a$, since the contacts are ordinary. Tags on $W,Z$ pass through $d$. A single cannot contain both $a$ and $d$ since $ad$ is absent. Thus the star test holds everywhere it is required. The two binary triangles have no risks and the two pages have at most one each.

If either page has no risk, (8) contradicts (5). If both have one, they have used their only tags at positive-rank blocks. The first partner $xbz$ has a critical request, necessarily on $bz$ since $xb,xz$ are ordinary. Neither page can touch its source in an edge, nor can $X$ by Lemma 6.1. The only possible intrusion by $Y$ is $ac$. A single containing $bz,ac$ would force $az$, completing a four-clique on $x,a,b,z$ and contradicting exposure. Thus the source of $bz$ gains a rank. Two possible losses and one gain cannot give the required net loss of two. This contradiction proves the lemma. $\square$

### 7.3. The bound on consecutive spokes

Mark exactly the bases of owners with a participating spoke. Give them that spoke and the common label $xd$ of Lemma 7.1. This is well defined even with several partners on the same spoke, since the base and spoke determine $x$ and the base with its owner determines $d$. Conversely the spoke identifies its owner and base. The seed rule of Section 3.3 now holds.

**Lemma 7.3.** There cannot be four distinct spokes in order along three consecutive binary conflicts.

*Proof.* Consecutive pairings agree on the ordered root and tip at their common spoke. All four spokes therefore use a common $(x,d)$. They belong to four different owners by Lemma 7.2. Adjoining $d$ to their distinct packed bases gives four distinct triangles on $xd$, since none of the bases contains $d$. Each is a triangle of $G$, even at an auxiliary end. This violates the global cap. $\square$

This is where A can control the length of a sequence using a **free** edge. In B the route construction supplied the other alternative in Lemma 3.4.


## 8. Selection, coverage and total cost for A

### 8.1. The remaining choices

Use the live spokes and marked bases of Sections 6 and 7. Choose the other variables as follows.

* At a nonlive owner with pages, keep all sides with pages. Make its other ordinary sides terminals of weight 4.
* At a nonlive owner with no pages and $o\ge2$, take all its ordinary sides as terminals. Give each one slot and use the $o$ slots as a restriction. The weights are 3 for $o=2$ and 4 for $o=3$.
* Keep all ordinary sides outside the variables. In particular this keeps unmarked real bases and any sole ordinary side of a nonlive owner without pages. Unmarked requests remain block purchases.

For each $X\in\mathcal X$ with at least two contacts use the full set of contacts as a clause. Retain even the automatically satisfied clauses with an unselectable entry. No three binary conflicts form a triangle, by Lemma 2.1 applied to their exposed witnesses. These witnesses are distinct since each has just two contacts. Each ordinary variable belongs to at most two clauses since the owner already uses one of its three possible triangles. A marked real base has its page as well, leaving at most one clause. An auxiliary base belongs to none. The slots are disjoint because the owners form a packing. Lemmas 7.1–7.3 supply all the other hypotheses of alternative A of Lemma 3.4.

We therefore have omissions $S$ and payments $H$ satisfying (2), with $s$ spokes, $u$ ordinary terminals and $p$ slots in pairs. A released base has its designated spoke retained and its leg in $H$. For a released request the auxiliary case of Lemma 7.1 verifies the three-tag and payment conditions of Lemma 5.4. Fix the resulting $C_U$ now.

Let $O_0$ be the set of ordinary sides of owners and $B_*=\bigcup_U B_U$. Form the cover
$$
C=(O_0\setminus S)\cup H\cup Z\cup\bigcup_U C_U.
$$
We check all obligations after the replacements.

* An all-tag owner has its assigned purchase. An owner with pages keeps a side with pages or, on releasing its real base, its designated spoke. A live auxiliary owner has its request or the retained spoke. Every other owner with ordinary sides and no pages keeps an ordinary side, by a slot restriction or because its sole ordinary side was kept.
* An exterior nonowner outside $\mathcal X$ has a permanent purchase. In $\mathcal X$ a triangle with no contacts is met by $Z$. A page has its base or the paid leg of the unique page at a released real base. A triangle with at least two contacts has an unselected contact by its clause, and every contact is ordinary.
* All internal faces are met by $C_U\cup H$ for their block. No incidental payment had been used to discard a triangle from $\mathcal X$.

All chosen edges belong to $G$.

### 8.2. Summing the costs

Write $O=|O_0|$, $N=\sum_U n_U$ and $r_*=|B_*|$. Sum (6). Block supports are disjoint, and Lemma 5.3 bounds assignments. We get
$$
12N+6|D|\le24L+6K+6h+6r_*. \tag{10}
$$

For one owner let $a$ count its spokes, $u_I$ its ordinary terminals and $p_I$ its slots in pairs. Put $w=6$ for an all-tag owner and $w=0$ otherwise. We claim
$$
12o+6t+w+6r+p_I\le24+6e+6a+4u_I. \tag{11}
$$

* At a live real owner $j=1$, $e=r$ and $a=o-1$. At a live auxiliary owner $j=0$, $r=1$, $e=0$ and $a=o$. With $o+t=3$ both give equality.
* At a nonlive owner without pages $e\ge r$. For $o=0,1,2,3$ respectively the left side after removing $6r$ is $24,24,32,36$. Indeed $w$ applies only at zero, and $p_I=2$ only at two. The right side after removing $6e$ has the same four values.
* At a nonlive owner with pages $u_I=o-j$ and $e>r$. The right side minus the left is $2t+6(e-r)-4j$. For $j=1$ this is at least two. For $j=2$ we have $e\ge2$ by Lemma 6.2, and if $r=1$ we also have $t\ge1$, giving at least $2+6-8=0$. With $r=0$ the term $6e$ alone suffices. For $j=3$ we have $t=r=0$ and $e\ge2$.

Every occupied tag has a unique owner and block, so $\sum_I t_I=K$ and $\sum_I r_I=r_*$. The variables of distinct owners are disjoint. Summing (11) gives
$$
12O+6K+6h+6r_*+p\le24|P|+6E+6s+4u. \tag{12}
$$
Adding (10) and (12) cancels $6K+6h+6r_*$. The term $6E$ on the right is paid **once** by $6|D|$ on the left. By (9) this leaves at least $12z$. Thus, using (2) in the second line,
$$
\begin{aligned}
12(O+N+z)+p &\le24R+6s+4u,\\
12(O+N+z+|H|)&\le24R+12|S|.
\end{aligned} \tag{13}
$$

Finally $S\subseteq O_0\cup B_*$, and $O_0$ and $B_*$ are disjoint. A selected request saves inside its own block. More explicitly, by (7),
$$
\begin{aligned}
|O_0\setminus S|+|S|&=O+|B_*\cap S|,\\
\sum_U|C_U|+|B_*\cap S|&\le N.
\end{aligned}
$$
Therefore $|C|+|S|\le O+N+z+|H|$. Equation (13) yields $12|C|\le24R$. If there were $f$ five-cliques, restoring their choices from Section 5.1 and using the simultaneous packing of Section 5.2 gives
$$
\tau(G)\le |C|+4f\le2(R+2f)\le2\nu(G).
$$
All constructions allow empty collections of blocks, empty exterior families and empty selections. This proves Theorem A. $\square$

## 9. Deleting heavy edges

Let
$$
D=\{e\in E(G): b_G(e)\ge4\},\qquad H=G-D,\qquad d=\nu(G)-\nu(H).
$$
Here $H$ has the same vertices as $G$. In this section $D,H$ are independent of the notation for risks and payments.

**Corollary 9.1.** For a $K_4$-free graph, $d=0$ or $|D|\le2$ suffices for $\tau(G)\le2\nu(G)$. Any $K_4$-free counterexample would have $d\ge1$ and $|D|\ge2d+1$.

*Proof.* Deleting edges cannot create a packing or a triangle, so $d\ge0$. When $d=0$, any one maximum packing of $H$ is maximum in $G$. It avoids **all** of $D$ simultaneously. Every one of its sides has multiplicity at most three in $G$, which gives B. Conversely a witness to B survives in $H$, forcing $d=0$.

For any $d$, each edge of $H$ has multiplicity at most three in $H$. By A and the fact that adjoining $D$ to a cover of $H$ meets every triangle lost in the deletion,
$$
\tau(G)+2d\le\tau(H)+|D|+2d\le2\nu(G)+|D|.
$$
This estimate even allows four-cliques. For $d>0$ it gives the desired factor when $|D|\le2d$. Integrality gives the necessary conditions stated above. If $D$ is empty then $d=0$, and when there are no triangles the empty packing witnesses the same case. $\square$

### Examples

The quantifier on the packing matters. For $i=1,\ldots,k$, take just the edges of $xyz_i$ and $xz_i a_i$, with all $z_i,a_i$ distinct and outside $\{x,y\}$. These are exactly the triangles and there is no four-clique. The $k$ triangles of the second type are a packing and the $k$ edges $xz_i$ are a cover. Replacing one packed triangle by its mate gives another maximum using $xy$, of multiplicity $k$. For $k\ge4$ only some maxima qualify.

Here are two denser examples. We give the construction to indicate what the hypotheses permit. The supplement supplies explicit witnesses, finite checks and the smaller examples testing two deletion estimates. For indices modulo 17 take three vertex parts $A=\{A_i\}$, $B=\{B_i\}$ and $C=\{C_i\}$. Join two vertices from different parts if their subscript difference is in
$$
Q=\{1,2,4,8,9,13,15,16\}.
$$
Since $Q=-Q=2Q$ modulo 17, the 408 edges partition into the 136 triangles $(A_i,B_{i+q},C_{i+2q})$ for $q\in Q$. Each of the three types of cross-pair determines a unique such triangle.

**An example for A.** Number the vertices $i,17+i,34+i$ in the three parts for $0\le i<17$. Remove the eight pairs
$$
\begin{gathered}
(18,50), (21,36), (0,19), (0,21),\\
(3,35), (0,38), (0,50), (33,49)
\end{gathered}
$$
and their translates by one within parts. Add $(0,3),(1,4)$. Enumeration gives 394 edges and 372 triangles with maximum multiplicity three. There are two four-cliques, on $\{0,3,18,36\}$ and $\{1,4,19,37\}$. Edges of multiplicity at least three have minimum degree five on the 51 vertices. The 4-core thus retains all vertices, and the induced average degree $788/51$ exceeds the thresholds in [K] and [T].

**An example for B.** Start again with the unmodified partition. For $i=0,1,2$ delete $A_i B_{i+q}$ for $q=1,2,4,8$. Keep the 124 unaffected partition triangles. For each such $i$ and $q=1,2,8$ use a distinct new vertex $p$ and add the triangles
$$
(A_i,p,C_{i+8}),\qquad (A_i,p,C_{i+2q}).
$$
Pack the second of each pair. Add a wheel on the cyclic rim $18,36,60,61,62$ with hub 63, using $51$ through $59$ for the nine vertices $p$. Pack $(36,60,63),(61,62,63)$.

The graph has 64 vertices, 432 edges, 395 triangles and no four-cliques. The only heavy edges are $(0,42),(1,43),(2,44)$, each of multiplicity five. The packing just given avoids all three. Every triangle off the wheel uses one of the 124 remaining $AB$ edges or one of the nine new edges $A_i p$. At most two wheel triangles fit since each uses two of the five spokes. Thus $\nu=124+9+2=135$. Deleting the heavy edges preserves this packing and leaves 380 triangles connected by shared edges. Even taking [Z] as given, its direct estimate on that residual followed by buying the three edges costs $3+\lfloor353\cdot135/177\rfloor=272$, above $270$. This calculation tests only that estimate. It says nothing about possible indirect proofs.


## 10. Methods and scope of verification

An earlier exposition used a different order of optimization in A. This paper follows the combined optimum of the formal proof in Section 5. The proof of B uses the separate marking and selection argument of Sections 3 and 4. AI systems reviewed an earlier exposition and the present arguments separately. The AI mathematical referee for this paper read the manuscript and the frozen statements in a fresh context without earlier verdicts.

Lean checks the declarations `Tuza.Overlap.theoremA` and `Tuza.Overlap.theoremB`, their expanded forms and versions with actual graph edges as cover witnesses. The deletion corollary is in a separate module importing the two roots. A proof map locates the constructions and the verification guide explains the audit of dependencies, axioms and fresh replay. Replay uses the Lean kernel of the pinned toolchain. It provides no independent kernel implementation. Mathematical exposition, attributions and finite example computations require their own checks. The formal proofs do not certify the prose.

## References

[Tuza] Zs. Tuza. [A conjecture on triangles of graphs](https://doi.org/10.1007/BF01787705). *Graphs and Combinatorics* **6** (1990), 373–380.

[HKT] P. Haxell, A. Kostochka and S. Thomassé. [Packing and covering triangles in $K_4$-free planar graphs](https://doi.org/10.1007/s00373-011-1071-9). *Graphs and Combinatorics* **28** (2012), 653–662.

[M] A. Munaro. [Triangle packings and transversals of some $K_4$-free graphs](https://doi.org/10.1007/s00373-018-1903-y). *Graphs and Combinatorics* **34** (2018), 647–668.

[K] A. Kandasamy. [Tuza's conjecture for graphs of maximum degree at most 10](https://arxiv.org/abs/2610.15269v1). Preprint, 2026. See also the [separate verification supplement](https://github.com/Amkan2026/tuza-degree-ten/blob/01fbd3dac21424435d132a737767ddbe94157d19/archive/verification.zip), file `outputs/tuza_mad45_4_book3_proof.txt`.

[T] Y. Tsujimura. [Triangle-overlap cores and density bounds for Tuza's conjecture](https://arxiv.org/abs/2611.11128v2). Preprint, 2026.

[Z] H. Zhou. [A uniform gap below two for triangle packings and edge transversals in $K_4$-free graphs of book size at most three](https://github.com/denudatamour/tuza-book-three/blob/628ca7ac6e784e7208df7ef4f79888443fe62f18/paper/main.tex#L42-L49). Manuscript, version 1.0.1, 2026.

[V] N. M. Vuong. [A third of the way from 3 to 2: An improved upper bound for Tuza's conjecture](https://arxiv.org/abs/2612.12882v1). Preprint, 2026.

[PW] Q. Peng and P. Wu. [Triangle covers below eight thirds and covers supported on two-center packings](https://github.com/zxcipo753/tuza-conjecture-improved-general-and-k4-free-bounds/blob/368f3f0e1cbffacecbdfbd7b4e011f8810858d07/tuza_conjecture_improved_general_and_k4_free_bounds.tex). Manuscript, version 1.0.0, 2026.

[S] R. Shi. [Triangle packing and covering: Simultaneous choices in the book-exchange argument](https://github.com/shiruilin2026/tuza-conjecture/blob/1a37944d654785dbfb68e5c51976d264e706f6dd/Tuza_Exchanges.tex). Working manuscript, 2026.
