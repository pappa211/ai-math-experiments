# Candidate strengthening using only the packing edges

Private companion to the reviewed overlap3.md. This is a separate argument. It uses its Lemmas 1 and 2, the initial owner terminology and the elementary free-pair exchange in Section 3. There is no use of the estimate on the number of private pages through a free leg.

**Claim.** Let G be a finite simple K4-free graph with a maximum triangle packing P such that every edge of P is in at most three triangles of G. Then tau(G) <= 2 nu(G).

In fact the bound is only needed on bare sides, active spokes and the marked bases defined below. Private pages of unmarked owners may be arbitrarily numerous. All degree conditions below refer to G before any purchases.

## 1. Reachability by exchanges

As in the original proof, active owners have private triangles on only one side, their base. Call the two remaining sides spokes. A free pair is an exterior triangle with exactly two packed edges, both active spokes. Mark every spoke in a free pair. If a spoke of I is marked and some exterior triangle has exactly the base of I and an active spoke of J as its packed edges, mark that spoke of J too. Repeat to closure. Call a base marked if its owner has a marked spoke.

We prove three properties.

1. Every marked spoke has the form x a of an owner x y a with base x y and unique private page x y d. Call (x,d) its group. Both ends of each free pair and both the source and the target of every marking step have the same group.
2. No owner has two marked spokes.
3. No exterior triangle has exactly two marked bases as its packed edges.

For the first property, start with the elementary exchange on a free pair. This gives two spokes with common group (x,d) and unique pages. The induction certificate for any marked spoke is a route on distinct owners
\[
 I_i=x y_i a_i,\qquad 0\le i\le t,\quad t\ge1,
\]
all with bases x y_i, common group (x,d), unique private pages x y_i d, and exterior triangles
\[
 F=x a_0 a_1,\qquad E_i=x y_i a_{i+1}\quad (1\le i<t).
\]
Their free edges are a_0 a_1 and y_i a_{i+1} respectively. The certified spoke is x a_t. A free pair gives a route for either endpoint by reversing the initial order as needed. The y_i are distinct neighbors of d and the a_i distinct nonneighbors of d. Distinctness within each list follows by edge-disjointness at x, and nonadjacency to d follows by the K4 exclusion. The t route triangles are edge-disjoint. Each of their free edges has both endpoints joined to x by packed edges of the route, and none of these free edges meets x, y_t or d.

Suppose the next triangle E uses x y_t and a spoke u c of J with u in {x,y_t}. If J is on the route, the only possible shared point is x, so the spoke is the already certified x a_j. Otherwise c is joined to x either by a free edge or by an edge packed by J. Thus c is none of the endpoints of a free edge of the route. Also c differs from d since both x d and y_t d are free. E is disjoint from the route triangles and from the initial private page W_0=x y_0 d.

Take any private page W of J. It is edge-disjoint from E since otherwise E,J,W share three distinct edges in pairs, forcing a K4. Nor can W use a free edge of the route. If u=x, the tip of W cannot be any endpoint of such an edge, since that tip is joined to x by a free edge or is nonadjacent to x. If u=y_t, the third point of J outside u,c is nonadjacent to x by the K4 exclusion on x,u,c and that point. None of the vertices of J can then be an endpoint of a route free edge. Neither can W conflict with a packed edge of the route.

Hence W and W_0 must share an edge. Otherwise the t route triangles, E, W, W_0 replace the t+2 owners by t+3 triangles. Since u d is free, d is outside J, so d must be the tip of W. Their bases must have a common endpoint. If u=y_t, J cannot contain x because x y_t is already packed, and cannot contain y_0 because y_t y_0 would create a K4 with x,d. Thus u=x. The bases meet at x as the only possible shared owner point. This holds for every W, proving uniqueness and extending the route with J.

For property 2, two routes ending at opposite spokes of the same owner have groups (x,d) and (x',d) with x distinct from x' and the terminal base x x'. They have no other common owner since any such owner would contain x x'. Use the route triangles of both and their two initial private pages. The terminal spokes are different. No pair of route free edges can coincide, since their endpoints would be common neighbors of the adjacent x,x' and adjacent to one another, a K4. The route free edges avoid d. The initial pages use disjoint bases even as vertex sets, since an initial base cannot be x x' and a common third endpoint would make a K4 together with x,x',d. This gives t+t'+2 triangles on t+t'+1 owners, impossible.

For property 3, let a purported triangle T use the terminal bases of two routes, of groups (x,d) and (x',d'). The tips must differ since all three vertices of T would otherwise be neighbors of their common tip. The routes are owner-disjoint by uniqueness of tips. Take T, both sets of route triangles and both initial private pages. The used packed edges are distinct by construction. Here are all potential conflicts on free edges.

* The free edge of T meets each terminal base and thus differs from every route free edge. It avoids d and d' since its endpoints are joined by packed edges to the common point of the two bases, whereas that point is joined to both tips by free edges.
* A free edge common to both routes would give a K4 with x,x' if these are different, since x,x' belong to T. If x=x' it would require packed edges incident to x shared by the disjoint routes.
* No free edge of the first initial page can be a route free edge of the second route. If x=x', this follows since x d is free. If x differs from x', equality with y_0 d gives a K4 on x,x',y_0,d. Equality with x d would require x x' packed by the second route. Since x x' is in T, it would have to be its second terminal base, yet no free edge of that route meets the terminal base. The argument with the routes interchanged is identical.
* If the initial pages have a common free edge, their distinct tips must occur in one another's bases. The tips are outside T as noted above, so d=y'_0 and d'=y_0. If x=x' then x d is both free and packed. Otherwise x,x',d,d' form a K4.

The resulting t+t'+3 edge-disjoint triangles replace t+t'+2 owners. This proves property 3.

## 2. Constraints and bookkeeping

Write A for active spokes and S for bare sides. Relative to buying all packed edges the saving required is
\[
 |A|/2+|S|/3=|P|.
\]
Buying a free leg subtracts one from saving. Duplicate purchases of the same free edge have cost at most one in total. Each bare owner's three slots forbid omitting the entire triple. A selection of an A or S vertex means omission of that edge.

Buy all unmarked bases. Reserve each marked base for a later decision, defaulting to bought. An omitted marked base will always have its marked spoke bought and its unique private page hit by the common free leg x d of its group. This covers every active owner and private page. A bare owner is covered by the slot rule.

Every exterior nonprivate triangle without a bought base supplies a clause on its packed sides, including reserved bases. A clause forbids simultaneous omission of all its entries. For now a clause with a reserved base is dormant. Each A or S vertex occurs at most twice. Each reserved base occurs at most once since its owner and private page have used two incidences. We keep occurrence counts even in later clauses with repeated entries.

For cycle reductions use only the graph of awake clauses of length two, keeping parallel edges. Each of its cycle vertices has used both possible incidences, so it occurs in no other clause, awake or dormant. Clauses of length at least three need no projection until the very end. Initially this binary graph is simple and triangle-free by the same K4 argument as in overlap3.md. A binary clause involving two A vertices joins marked spokes of one group, and a binary clause on a reserved base and A joins that base to a marked spoke of its group. No binary clause joins two reserved bases by property 3.

## 3. Removing odd cycles entirely in A

An even cycle in A may simply be removed, omitting alternate spokes and fixing their bases bought if still reserved. In this and subsequent reductions each marked base is controlled only when removing its marked spoke, never when removing the opposite unmarked spoke. In particular those bases used in distinct reductions are disjoint by property 2.

Consider an odd binary cycle of n A vertices. Its spokes are marked and all have the same group. On a cycle of odd length n, any two designated vertices can be bought while omitting (n-1)/2 independent vertices. Indeed the even arc between the two can be alternated with both ends bought. On the odd arc use one adjacent pair of bought vertices and alternate elsewhere. One designated vertex poses no difficulty either.

When n>=5 reserve four distinct cycle bases and partition them into two pairs. Release exactly one base per pair, leaving the others bought. The decisions can be delayed until the rest of the instance is solved. This is how to eliminate a pair of base variables b,c.

* If either has no clause, release it and buy the other, deleting any incident clause.
* If they occur in one common clause, release either and buy the other, deleting that clause.
* If their clauses are distinct, replace them by the concatenation of the remaining entries of the two clauses after removing b and c. Satisfaction of this new clause guarantees that one of the two originals has another bought entry. Release that one's base and buy the other. Apply these reconstruction steps in reverse elimination order.

Fix all unused bases of this cycle bought, deleting incident clauses. The operation never increases the occurrence count of any remaining variable. A new clause has length at least two, and it has length two only if both parent clauses were binary. Thus no new binary clause on a reserved base is created. Each new binary A-A edge joins marked spokes of the same group as the eliminated cycle by property 1.

Avoid creating loops. A pair is forbidden if its two distinct binary clauses have the very same other entry. These forbidden pairs form a matching by the occurrence bound. Four bases therefore admit a partition into two allowed pairs. Eliminating the first pair cannot create a new forbidden pair among the remaining bases, since it produces no new binary clause involving a reserved base. Any longer clause still has at least two distinct entries because no variable occurs more than twice.

After reconstruction buy the common free leg x d of the group. The two released bases can be chosen simultaneously with their spokes bought by the odd-cycle observation. The saving is at least
\[
 (n-1)/2+2-1=n/2+1/2.
\]
The extra half will be available as credit below. At most two new binary edges were created.

If n=3 the cycle must contain an artificial binary A-A edge created by an earlier such reduction, since the original binary graph had no triangle. Its group's free leg is therefore already guaranteed to be bought. It suffices to release one base by eliminating one allowed pair among the three and buying the remaining base. This is possible since forbidden pairs form a matching. Again the saving is n/2+1/2 and at most two new binary edges are created. The assertion that its leg is already available follows inductively back to a reduction with n>=5. Odd-cycle removals continue until there is no cycle entirely in A, removing even cycles too. In this phase only cycle vertices disappear and no slot rules change.

## 4. Terminal cycles

Initially the terminals are the S vertices, of target weight 1/3 with one slot. We will replace cycles by choices of class S, retaining one slot and weight 1/3, or class Z with at most two slots and weight 1/6. Calling a choice selected will give one unit of saving over its baseline, subject to its constraints. Call a class S choice special to distinguish it from an original bare side.

A new choice takes control of one or two still-reserved bases. Replace each occurrence of these bases by that choice. They are omitted exactly when the choice is selected. Thus it has at most two incidences. No binary loop can arise because there are no binary clauses between reserved bases. No binary clause between a reserved base and a choice can ever arise either. In particular any binary edge from a choice to A comes from a genuine marking step, so the A vertex belongs to the controlling group. Every special S choice controls two bases of one group and buys the group's common free leg when selected.

When removing a cycle its binary edges are satisfied in either state and erased. A terminal on the cycle has no outside incidence because it is saturated. Its prior decisions can be executed in either state according to whether the terminal is selected in that state. Thus a single new choice can replace the old ones without inheriting any of their incidences. An old slot selected in neither state is permanently bought. All other carried slots are omitted exactly in the selected state of the new choice. Discard any forbidden triple containing a permanently bought slot. All reserved bases of newly removed marked spokes other than the ones explicitly controlled become permanently bought.

The procedures are as follows.

**One terminal T with an even A run.** The order is T,a_1,...,a_{2r} with r>=1. Replace the cycle by a choice of the same class and slots as T. In its absent state select a_1,a_3,...,a_{2r-1}. In its selected state select T and a_3,a_5,...,a_{2r-1}. These are independent sets of size r. In the latter state the adjacent a_1,a_2 are both bought. Control their bases and release both for their common free leg when selected. This gives an extra unit in the selected state. The baseline r accounts exactly for the removed A weight. The argument works also when T was itself a choice.

**Two S terminals with opposite-parity A runs.** Write n for the odd total number of A vertices. In the absent state select maximum independent sets of the two runs with no terminal selected. Their total is (n+1)/2. If n>=3 there are adjacent A vertices on one run. In the selected state buy such a pair, then alternate around the rest of the odd cycle to select (n+1)/2 vertices. Control the pair's bases and release them in this state for their common free leg, gaining one. The resulting choice is Z and carries the slots of precisely the selected terminals. The required weight beyond the baseline is
\[
 n/2+2/3-(n+1)/2=1/6.
\]

If n=1, the cycle is T,U,a. If T is a special S choice, use absent state {a} and selected state {T}, renaming the terminals if necessary. The binary T-a edge certifies that a is marked in the same group as T. The selected state has already bought that group's free leg through T. Release the base of a in this state for an additional unit, using a single controlled base for the new Z. The baseline and required weight are as before.

If n=1 and both terminals are original bare sides, fix {a} and buy both terminals, producing no new choice. This loses 1/6. Every such cycle contains an artificial binary edge from Section 3 since cycles on three original vertices were initially impossible, and Section 4 adds edges only at choices. Distinct losses consume different artificial edges, as the cycles are removed. Section 3 credited 1/2 per odd cycle while creating at most two binary edges per odd cycle. Thus all losses together are covered by this credit.

All these procedures delete at least one original A vertex, and none creates a new binary edge between surviving A vertices. Every decision in an earlier removed cycle is recovered by substitution, with extra purchased legs counted only once when a step explicitly relies on an already guaranteed purchase. In particular a terminal's unit gain includes all the purchases for which that terminal was previously responsible. No constraint involving a removed terminal is silently dropped, since binary cycle membership saturates its occurrence count.

## 5. Conclusion

Buy the remaining reserved bases, dropping their clauses. For every remaining clause of length at least three project to two distinct entries, and keep the length-two edges. This gives a loopless multigraph of maximum degree two. If a projected long clause lies on a cycle, each of its chosen endpoints already has two projected incidences. Hence neither can occur again in that clause. A third entry exists, is different, and has projected degree at most one. Reroute as in overlap3.md to destroy that cycle and create none. The final cycles thus use only the binary clauses. They satisfy all exclusions of Lemma 2 by the reductions above.

Apply Lemma 2 to the remaining A,S,Z vertices and their disjoint slot triples. This pays all remaining target weights. Undo the reductions in reverse order. Choices meet all the boundary constraints by construction, the odd all-A pair eliminations reconstruct satisfying assignments of their parent clauses, and a marked base is released only with its marked spoke bought and its unique private page covered. Every omission of an original bare side was represented by a surviving slot or permanently ruled out, so each bare owner is covered as well. The total saving including the credit calculation is at least |P|. This proves the claim subject to review of the new argument.

The strengthening still requires a maximum packing with the displayed degree control and K4 exclusion. In particular it does not establish the unrestricted conjecture.
