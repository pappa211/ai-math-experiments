# Independent review of the packing-edge version

14 December 2026. I recorded the statement-first attempt in `fresh.md` before opening the proposed proof. This review concerns `review/Overlap3/packed-only.md` and uses Lemmas 1 and 2 of `proof/RainbowMax/overlap3.md`. I used no bound on free edges.

## Verdict

**Pass.** For a finite simple $K_4$-free graph, the existence of one maximum packing $P$ with at most three triangles of $G$ on each packed edge suffices for $\tau(G)\le 2|P|$. I find no gap in the exchange, reduction or reconstruction arguments. The unmarked-base exception in the manuscript is valid. The same reasoning gives the residual-incidence version and the optional initial purchases below. These are separate deductions from the proof.

The case $P=\varnothing$ has no triangles. Otherwise cardinality maximality means maximum size throughout. Inclusion-maximality alone would not justify the exchanges. The marking rule involves triangles with exactly two packed edges. In particular property 3 forbids a triangle with exactly two packed edges both of which are marked bases. It need not rule out two marked bases in a triangle with three packed edges.

## Exchange checks

Every exterior triangle uses a packed edge and cannot use two edges of one owner. Three triangles intersecting in three different pairwise edges force a four-clique. Consequently two private alternatives on different sides of one owner would be disjoint and would increase the packing. If a private page has tip $d$, then the edges from $d$ to the base endpoints are free and the edge to the opposite vertex is absent.

For two active spokes in a free pair, each private tip is outside the other owner. The edge to its shared owner point would otherwise be packed, whereas it is free or absent. The free closing edge of the pair cannot be in a private page, since its two endpoints are exclusive to the respective owners and the tip cannot supply the missing endpoint. Thus any two chosen pages must meet, or they and the free pair improve the packing. The shared edge forces the common point $x$ on both bases and a common tip $d$. Holding one page fixed proves uniqueness on the other side. This is the only seed needed for the marking process.

**Route extension.** On a route all $2(t+1)$ neighbors $y_i,a_i$ of $x$ are distinct by packing. Their edges to $x$ are packed in route owners. All free closing edges avoid $x,d,y_t$. The base $xy_t$ is unused by the route triangles, as is the initial base $xy_0$. Each route triangle has a different pair of packed edges and a different free edge. The initial page $W_0$ is disjoint from them.

For the next triangle $E=xy_tc$ using the spoke $uc$ of $J$, an owner already on the route can meet the terminal owner only at $x$. Its spoke there already has a certificate, including index zero by reversing the first pair. For an outside owner, $xc$ is free or packed by $J$, so $c$ is none of the listed neighbors. Also $c\ne d$ by freeness of $ud$. This checks disjointness of $E$ from the route and $W_0$. A private page $W$ of $J$ cannot meet $E$ by the three-intersections observation. If $u=x$, the tip of $W$ cannot be a route neighbor since the edge from $x$ to that tip is free or absent. If $u=y_t$, no vertex of $J$ is an endpoint of a route free edge. This follows for $y_t,c$ directly, and the third vertex cannot be adjacent to $x$ by $K_4$-freeness. Hence $W$ and the route are disjoint.

The only possible remaining collision is $W$ with $W_0$, necessary to prevent $t+3$ triangles on $t+2$ owners. A collision is on a free edge containing $d$, and $d\notin J$ because $ud$ is free. So the new tip is $d$ and the bases meet. If $u=y_t$, the new owner cannot contain $x$ by packing or $y_0$ by the clique on $x,d,y_t,y_0$ that would result. Thus $u=x$ and the meeting point is $x$. This works for every private page of $J$ and proves uniqueness. In particular a new route reaching an already marked vertex cannot change its group.

**Two marked spokes at one owner.** Different terminal spokes imply opposite roots $x,x'$ and the same unique tip $d$. Every route owner contains its own root. A second common owner would use the packed edge $xx'$ again. At the one common owner only the two distinct terminal spokes are used. A shared route free edge would have adjacent endpoints each joined to both adjacent roots, a four-clique. Those edges avoid $d$. The two initial bases cannot intersect at a root because $xx'$ is already packed, or at a third vertex because it would be adjacent to $x,x',d$. Hence adding the two initial pages gives $t+t'+2$ triangles on $t+t'+1$ owners.

**Two marked bases with a free closing edge.** Write $T$ for the proposed triangle. Both tips lie outside $T$, since the edge from the bases' intersection to either tip is free while both edges there in $T$ are packed. Equal tips give a four-clique. Uniqueness of tips now separates the owner sets. The packed edges are distinct since neither route uses its terminal base. The four free-edge checks in the manuscript are exhaustive.

* The closing edge of $T$ meets both terminal bases and avoids both tips.
* Equal route free edges require either two coincident packed root edges when $x=x'$ or a clique with the adjacent distinct roots.
* An initial free edge $y_0d$ equal to a second-route free edge requires a clique with distinct roots, or $xd$ both packed and free for coincident roots. For $xd$ itself, equality is impossible for coincident roots. With distinct roots it requires $xx'$ packed by the second route. Since $xx'$ lies in $T$, it would be the second terminal base, which that route's free edges avoid.
* A shared free edge of the initial pages requires exchanged tips $d=y'_0,\ d'=y_0$. The edge $xd$ would be both free and packed if the roots coincide. Otherwise $x,x',d,d'$ form a clique.

Thus $t+t'+3$ triangles replace $t+t'+2$ owners. No step above uses any incidence bound.

## Clause reductions

Each clause means that at least one listed side must be bought. Buying a side deletes every clause it satisfies. Deletion never shortens a clause into a new constraint. The bare-owner triples are separate slot rules. Even dormant clauses and repeated entries count toward incidence bounds, so a vertex on a binary cycle has no external clause left. Parallel edges saturate both endpoints in the same way. Initially binary clauses are simple since two adjacent packed edges determine a unique triangle. A triangle of these clauses would give three distinct pairwise intersections, forbidden by $K_4$-freeness.

**All-spoke cycles.** Every binary spoke pair is marked in a common group. This remains true for artificial pairs, since each binary parent containing a reserved base and a spoke is an original marking step. No binary clause on two reserved bases exists initially. A concatenation can be binary only when both parents are binary and hence neither remaining entry is a reserved base. In particular no new binary clause containing a reserved base is made.

On an odd cycle of length $n$ the two prescribed bought vertices split the cycle into arcs of even and odd edge lengths. Alternation on the even arc and one adjacent bought pair on the odd arc give $(n-1)/2$ selections. This includes consecutive prescribed vertices. There is no requirement on their positions at the time of elimination.

For two bases with one clause each and distinct parent clauses $(b,L)$ and $(c,M)$, the concatenated list $(L,M)$ is satisfied precisely when one can release one of the two bases and buy the other. If the bases occur together, buying either suffices. An unconstrained base can always be released. Reconstruction in reverse order is important when a later pair acts on the result of an earlier concatenation. In all cases remaining multiplicities do not increase. The only possible loop comes from coincident singleton lists. Such forbidden pairs form a matching since each base occurs at most once and each common neighbor at most twice. Hence four bases admit a good pairing, or three admit one good pair. The first operation cannot create another binary restriction on a remaining base. Longer lists may repeat entries but cannot be constant.

On an odd cycle of length at least five, releasing two bases costs one free edge and gives $(n-1)/2+2-1=n/2+1/2$. A length-three cycle must have an artificial edge in the same group. Following its creation backward strictly decreases the step index until reaching a length at least five. That group's leg is therefore unconditionally paid for. With one release the same gain holds. Even cycles are handled by alternation and buying their bases. Each reserved base is dealt with only at the removal of its unique marked spoke, even if the opposite spoke disappeared earlier. Odd-cycle replacements introduce at most two binary edges each.

**Terminal cycles.** A fresh choice replaces at most two distinct reserved bases, each of occurrence at most one. No binary clause between those bases, or between a reserved base and a previously substituted choice, is possible. Therefore no binary loop is introduced, and a binary edge from a choice to a spoke is a genuine marking step involving a currently controlled base. All old terminals being absorbed are saturated. Their old clauses are fully handled on the cycle and the only other data to carry are the slots and the two-state instructions. In every absent state the old terminals are absent. A carried slot is consequently selected exactly with the new choice. A slot selected in neither state is bought permanently, killing any triple containing it. Retaining a slot with no live triple is harmless.

The following savings are in addition to the already counted baselines of any older choices. A selected terminal contributes one unit, inclusive of all its earlier conditional purchases.

| Cycle | Absent saving | Selected saving | Residual target |
| --- | ---: | ---: | ---: |
| One $T$ and $2r$ spokes | $r$ | $r+1$ | weight of $T$ |
| Two $S$ and odd $n\ge3$ spokes | $(n+1)/2$ | $(n+1)/2+1$ | $1/6$ |
| Two $S$, one special, and one spoke | $1$ | $2$ | $1/6$ |
| Two original bare sides and one spoke | $1$ | no choice | deficit $1/6$ |

In the first row the selected independent set consists of $T$ and $r-1$ odd-indexed spokes starting at index three. The first two spokes are bought, including when $r=1$. Their bases are released for one common leg. In the second row removing an adjacent spoke pair leaves an odd path of $n$ vertices. Alternation gives $(n+1)/2$ selections and the bought pair permits the same exchange. In the absent state the two path maxima give this many selections without releasing bases. The selected terminals carry at most two slots in total.

In the third row the special terminal's selected state pays for its controlling leg. Its adjacency to the spoke certifies the same group, so releasing that spoke's base gives an extra unit without an extra purchase. In the last row each loss uses a distinct artificial binary edge, since the original graph was triangle-free and the terminal phase adds edges only at choices. With $q$ earlier odd all-spoke reductions there are at most $2q$ such losses, giving $q/2-2q/6=q/6$ or more left over. This accounting is compatible with the earlier length-three case because the leg used there was already paid unconditionally. Repeated purchases can only lower the true cost.

Every terminal reduction removes a spoke and adds no binary edge between surviving spokes. The all-spoke phase therefore stays finished. After exhausting the two types of terminal reductions, all exclusions required by Lemma 2 hold for the binary graph.

**Projection and reconstruction.** After remaining bases are bought, every longer clause has two different entries available for projection. If a projected edge is on a cycle, each endpoint already uses its two allowed incidences in two distinct clauses. It cannot repeat in the long clause. An unused third entry is thus distinct and has projected degree at most one. It belongs to another component, a path or an isolated vertex. Rerouting breaks that cycle and joins two acyclic components, creating no cycle. This also handles parallel pairs. Projection ends with only the previously checked binary cycles.

The remaining slots satisfy Lemma 2, including cases where two slots of one triple are carried together. Lemma 2 pays the remaining weight. Reverse substitution and the paired-base reconstruction then satisfy all exterior obligations. An omitted base has its marked spoke bought and its page hit by the shared free leg. Every bare owner's triple survives or already has a bought member. This proves a saving of at least $|A|/2+|S|/3=|P|$ from $3|P|$.

## How far the hypotheses can be relaxed

**Residual incidences.** Mark on the original graph. Buy every unmarked base. For each remaining side $e$, let $c(e)$ count only exterior nonprivate triangles containing $e$ and avoiding these bought bases. The proof needs just
\[
c(e)\le 2\quad(e\in A\cup S),\qquad c(b)\le 1\quad(b\text{ a marked base}).
\]
Indeed the exchange proof has no degree assumption, and from the first clause onward these are exactly the multiplicity budgets. All later operations preserve them. Counting only awake clauses would be insufficient since dormant ones can later become active.

**Optional initial purchases.** There is a further sufficient condition. Fix disjoint sets $B_A\subseteq A$, $B_S\subseteq S$ to buy. Ignore exterior nonprivate triangles meeting them. Run marking just on surviving binary triangles, then buy all bases unmarked in this restricted process. Every route uses genuine original triangles and owners. The same exchanges prove the three properties for this subset of marks. No private page is redefined by deleting edges of $G$.

Use the residual budgets above for the remaining sides and restricted marked bases. Let $J$ consist of the remaining spokes having zero residual occurrences. Suppose
\[
            |J|\ \ge\ |B_A|+\tfrac23|B_S|.
\]
Omit $J$. None can be marked in the restricted process, since marking a spoke requires a surviving free pair or a clause with a marked source base. If the opposite spoke is marked and its base later released, that opposite spoke must be bought. Thus no owner or page is endangered. Drop the slot triple for each bare owner hit by $B_S$. The remaining slots may stay even when unrestricted. All binary marking properties, disjointness of reserved bases and cycle arguments still hold for this reduced system. The earlier proof now guarantees at least
\[
 |J|+\frac{|A|-|B_A|-|J|}{2}
       +\frac{|S|-|B_S|}{3}\ \ge\ |P|
\]
in savings. This is a sufficient condition, with no assertion that useful initial purchases always exist.

### Examples separating the conditions

All vertices with different labels below are distinct. A cone over a triangle-free graph $H$ adds a universal vertex $x$. It is $K_4$-free and its triangle packings correspond exactly to matchings of $H$.

1. **One qualifying maximum suffices.** Take edges $xy,xz_i,yz_i,xa_i,z_i a_i$ for $1\le i\le n$, $n\ge4$. All triangles use one of the $n$ edges $xz_i$. The $n$ owners $xz_i a_i$ are maximum and every packed edge occurs at most twice. Replacing one by $xyz_i$ gives a maximum using $xy$ of degree $n$. This separates both the global bound and a bound on every maximum packing from the stated condition.
2. **Unmarked spines.** A book of $n\ge4$ triangles on a common spine has one owner in any maximum. The spine is compulsory and unmarked. All its pages are harmless once the spine is bought.
3. **Residual counts can suffice when bare sides are unbounded.** Take a cone over the bipartite graph with edges $zq, zy_i, dy_i, y_i a_i$ for $1\le i\le n$, $n\ge3$. The matching $zq,y_i a_i$ leaves just $d$ unmatched and is maximum. In every maximum $zq$ is compulsory. Leaving $z$ unmatched also misses $q$, and matching $z$ to $y_i$ misses both $q,a_i$. Every $y_i$ is matched or its leaf $a_i$ would also be unmatched. Consequently $xzq$ is bare in every maximum and $xz$ has degree $n+1$. For the displayed packing the $xy_i$ are unmarked bases, the $xy_i d$ are private, and the $xzy_i$ are all hit by those bases. Residual counts vanish.
4. **Initial purchases can reach beyond every unmodified residual test.** Let $n=2r$, $r\ge4$. Use a cone over $H$ with edges $dy_i,y_i a_i$ for $1\le i\le n$ and the edges of $K_{r,r}$ on the $a_i$. This $H$ is triangle-free. The packing $xy_i a_i$ leaves only $d$ unmatched in $H$. Buy every $xa_i$ and omit every $y_i a_i$, which then has zero residual occurrences. All $xy_i$ are bought as unmarked bases in the restricted process. The optional count holds with equality.

   To see that the unmodified residual test fails for every maximum, consider the unique unmatched vertex in $H$.
   * If it is $d$, the displayed packing is forced. Every base is marked by the free pairs on $K_{r,r}$ and each $xa_i$ has $r$ residual occurrences.
   * If it is $a_i$, then $dy_i$ and every $y_j a_j$ for $j\ne i$ are forced. In $xdy_i$ the base is $xy_i$. The spoke $xd$ has $n-1$ residual occurrences $xdy_j$, since $xy_j$ is bare or a spoke.
   * If it is $y_i$, the matching uses $dy_j,a_i a_j$ for some $j$, and all other $y_k a_k$. The only possible bases are $xd$ and $xa_i$, from the two neighbors of $y_i$ in $H$. The spoke $xa_j$ has $r-1$ residual occurrences from the other biclique neighbors and another from $xy_j a_j$. None meets a base.

## Remaining obstacles

The entire route argument extends to arbitrary overlap within $K_4$-free graphs. The clause arithmetic is where incidence control enters. In example 4 with $d$ unmatched, replacing $K_{r,r}$ by any triangle-free graph on the $a_i$ realizes that graph on the spokes $xa_i$ through free pairs. Thus without the bounds even marked binary graphs can have arbitrary triangle-free structure. A cycle vertex may have another outstanding clause, so deleting a cycle need not preserve all constraints. Similarly a marked base with two further obligations can invalidate pair elimination and the degree-two bound for a choice. This phenomenon is real in a cone over the graph with edges $dy_i,y_i a_i$ for $1\le i\le4$ together with $a_1a_2,y_1a_3,y_1a_4,y_2a_4$. The packing $xy_i a_i$ is maximum, $xy_1$ is marked and has two further clauses, and $xy_2$ has one. A choice controlling both would have three occurrences. This illustrates the obstruction to a generic substitution, without claiming that this graph requires such a choice.

The optional condition does not cover all $K_4$-free graphs. For example in $K_{4,4,4}$ a triangle decomposition is given by triples $(i,j,i+j\bmod 4)$ across the three parts. Every maximum uses every edge and has no active owners. Every side has three exterior occurrences, and $J=\varnothing$ prevents any initial purchases under the sufficient inequality. This is a limitation of the criterion, not a counterexample to the conclusion. Finally, in a four-clique the sole owner of any maximum has private pages on all three sides. Even the starting unique-base property fails without the clique exclusion. The argument therefore leaves unrestricted Tuza open.

