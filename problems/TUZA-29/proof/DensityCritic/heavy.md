# Unbounded multiplicity on packed triples

Ordinary argument for TUZA-29, awaiting independent review. This extends the argument in [packed-only.md](../../review/Overlap3/packed-only.md). It uses the exchange properties in Section 1 of that file, the definitions of active, bare, private, base and spokes there, and the two rounding lemmas in [overlap3.md](../RainbowMax/overlap3.md).

**Claim.** Let G be a finite simple graph without four-cliques, P a maximum packing of triangles. Mark spokes by the free-pair and directed closure procedure in Section 1 of packed-only.md, and call a base marked when its owner has a marked spoke. Suppose the following conditions hold.

* Every marked base occurs in at most three triangles.
* Designate a set H of bare sides and active spokes. Outside H, every bare side and every active spoke occurs in at most three triangles.
* Each nonowner triangle meeting H has three packed sides and meets H in just one side.

Then the minimum triangle cover has size at most twice the maximum triangle packing size. No degree restriction applies to free sides, unmarked bases, or members of H. Multiple members of H in one owner are allowed. In fact the last condition is needed only for nonowner triangles avoiding unmarked bases.

The marking properties apply to the actual maximum before projecting any triangles. In particular each marked spoke belongs to a group (x,d), has the form xa on an owner xya with base xy, and the only private triangle of this owner is xyd. Distinct marked spokes have distinct owners. Release of the base xy means omitting it, buying xa and buying the free leg xd. Marked bases from one group have no triangle containing any two of them, since xy,xz in such a triangle would give a four-clique on x,y,z,d. A spoke of H cannot be marked because both the initial and the inductive marking use an exterior triangle with just two packed sides, avoiding unmarked bases at the moment of marking.

## 1. Clauses and weights

Start with all packed sides and seek a net saving of |P|. A bare side has target saving 1/3, an active spoke 1/2. The sum of these targets is |P|. All unmarked bases stay bought. Reserve marked bases for possible release, defaulting to bought, and write R for the reserved bases. Write A for light spokes and S for light bare sides, where light means outside H. A selection omits the side. Bare owners forbid omitting all three of their slots. Buying a free leg subtracts one from saving, and a duplicate purchase can always be charged again for a lower bound.

Use all nonowner triangles avoiding unmarked bases except private triangles. A clause demands at least one of its packed sides bought. Move any side in H to a label set of the clause, leaving two or three light entries, which may include reserved bases. Thus a clause is satisfied if a light entry is bought or any label in its label set is bought. Work as if all H were omitted unless explicitly buying one label to break a cycle. We may always ignore the benefit of that purchase on any other clauses. Call a clause genuine when its label set is empty. The length counts light entries only.

Each A or S has at most two occurrences. Each reserve has at most one, since its owner and private page have already used two of the three available triangles. A clause containing a reserve is dormant. Other clauses are awake. Use the graph of awake binary clauses with parallel edges allowed. Membership on a cycle saturates all occurrences of a vertex and rules out any other clause, even dormant. Initially the graph is simple and triangle-free, since a pair of packed edges determines a unique triangle and three triangles sharing in pairs three distinct edges force a four-clique.

The following rules are needed on genuine binary clauses.

* An A–A clause joins two marked spokes in one group.
* An R–A clause joins a reserve to a marked spoke of its group.
* There is no R–R clause of this genuine binary kind.

These are exactly the marking properties in packed-only.md. Binary clauses obtained by removing a label are subject to none of these three rules. We maintain them on genuine clauses as we make the changes below.

## 2. Removing cycles of A alone

An even binary cycle entirely in A can be alternated at exact target. If an odd one has a labelled edge, buy a label to break it and omit alternate vertices of the resulting odd path, gaining 1/2 beyond target. This pays the label's full target, at most 1/2. In both cases fix bought all reserves belonging to the marked spokes of the removed cycle. A removed unmarked spoke never controls its owner's base.

Consider an odd all-A cycle of genuine edges. Its n spokes share one group. Use the pair eliminations of Section 3 of packed-only.md, subject to the choice of pairs specified below. If n≥5 choose two disjoint pairs of these spokes' bases. From each pair b,c release exactly one base, with the decision deferred. For n=3 use one pair. The precise rule is as follows.

* If either base has no clause, release that base and buy the other, deleting its clause. If both occur in one common clause, release either and buy the other, deleting it.
* Otherwise concatenate their two clauses after removing b,c, taking the union of the two label sets. A bought entry or label in the new clause permits releasing the base of that parent and buying the other. Recover decisions in reverse elimination order.

No remaining occurrence count increases. A new clause is binary only for two binary parents. It is then called an artificial binary edge. It is genuine only if both parents were genuine. Such an edge cannot touch a reserve by the R–R rule for genuine parents, and if it is A–A then both ends are marked in the eliminated group by the R–A rule. Hence all three rules are preserved. Avoid a loop by never pairing two bases whose distinct binary clauses have the same other entry. Such forbidden pairs form a matching because every entry has at most two occurrences.

Fix the other cycle bases bought. For the chosen releases, buy the common free leg of the group. On an odd cycle one may keep any one or two specified vertices bought while omitting (n−1)/2 independent vertices. For two specified vertices alternate along the even arc between them and use one adjacent pair of bought vertices on the odd arc. Thus the spokes of the released bases can be kept bought. For n=3 some genuine artificial edge on the cycle certifies that the group's common leg was already bought in a previous elimination, tracing this back to n≥5. Indeed three original vertices cannot have an original triangle of clauses. The saving in either case is at least

    (n−1)/2 + 1 = n/2 + 1/2.

Keep the extra 1/2 as credit for Section 4. Continue until no all-A cycle remains.

## 3. Choosing the pairs and assigning credit

A potential obstruction is a genuine binary A–A edge for which the two corresponding reserves also have a binary clause together. Call this a conflict. It does not occur initially, since the two reserves are in one group and have no common graph triangle. The R–R clause in a conflict is necessarily artificial and labelled. A later artificial genuine A–A edge could also complete a conflict. We choose the pairs above so that in each odd reduction at most one output binary edge can complete any conflict with a previously present edge. This counts the first output as already present when handling the second.

For n=3 a single pair avoiding a loop exists by the matching bound. For n≥5 inspect the n cycle bases. Direct pairs, meaning two of these bases together in a binary clause, form a matching. If two such pairs exist choose them. If exactly one exists, take it and any loop-free pair among at least three others. The direct pair produces no output.

Suppose there is no direct pair. Choose the first pair to avoid loops and avoid completing any conflict. For each fixed first base, at most three partners are forbidden.

* A base without a binary clause presents no problem. Otherwise call its other entry the target. Equal targets forbid at most one partner.
* If the target is a reserve, it has no duplicate. A conflict would need a second reserve target whose marked spoke already has a genuine A–A edge to the first one's marked spoke. There are at most two such spokes by occurrence bounds, and each reserve is targeted at most once.
* If the target is an A vertex, a conflict could be created only by another A target. The fixed A would have to be marked, and its base would already have to be joined by a binary clause to the base of the second A. There is at most one such other base, and its marked spoke is targeted at most twice. This gives at most two further forbidden partners.
* An S target cannot produce a conflict.

Take such a first pair, then any loop-free pair among at least three remaining bases. The occurrence bound still ensures a loop-free pair. No operation involving a clause of length at least three can produce a new binary edge. This proves the stated choice rule.

A conflict will be charged only when its A–A edge is designated in Section 4. Charge the later creation among its two edges. Each such output can be charged at most once, since the designated spokes are removed. Even if a new R–R edge conflicts with parallel genuine A–A edges on the same pair, the spokes can be removed only once. A second possible expense will be charged to artificial edges involving an S vertex. Those edges cannot pay for conflicts. Each reduction creates at most two artificial binary edges, with at most one allowed to be charged for a conflict. Thus the 1/2 credit per reduction suffices for a cost of 1/3 per conflict charge and 1/6 per charged S edge.

## 4. Terminal cycles

Terminals have class S or Z. An original S represents one bare slot. A special S also represents one bare slot, and a Z carries up to two. The target of a terminal is 1/3 for S and 1/6 for Z before the bookkeeping adjustments in Section 5. A choice gives one unit above its stated baseline when selected. A carried slot is omitted exactly when selected. For a decision that leaves a slot omitted in neither state, that slot is permanently bought. A special S always controls two bases in one group and buys the group's common leg when selected.

Work still with the awake binary graph. A choice taking control of one or two reserves substitutes itself for them in all clauses. This means these bases are released exactly when the choice is selected. No binary loop is allowed, as addressed below. No occurrence bound increases beyond two at the new choice because each reserve occurred at most once. Newly awake genuine binary edges from a choice to A arise only from the R–A rule on the actual controlled bases. Other new binary edges, for example from an R–R clause, may be labelled. A removed cycle vertex is saturated, so no clause on it other than the cycle edges can survive. At every removal fix all reserves of removed marked spokes bought except the ones explicitly controlled. Deleting a clause on a permanently bought reserve is harmless.

Whenever an adjacent genuine pair of A vertices is designated below, the two are marked and have one group. If there is a conflict in the sense of Section 3, use only the absent state of that reduction, keep their bases bought and charge the loss, at most 1/3, to that conflict. Otherwise the two reserves can be controlled by one choice with no binary loop. For a longer clause with both reserves, repeated occurrences after substitution are retained. In the selected state buy the designated spokes and release their bases for the common leg, gaining one net extra unit.

A break at a labelled edge always means buying one label of that edge, at charge at most 1/2. A terminal made isolated by a break is a free decision of its former two states, with unit gain upon selection. We isolate only terminals of class S. Their gains are accounted for in Section 5.

### One terminal and an even run

Write the order as T,a₁,…,a₂ᵣ with r≥1, where T is either class. Designate a₁,a₂.

* For a labelled edge, break there. Buy T, meaning take its absent state, and choose maximum independent sets on the two odd paths of A remaining after T is removed. This omits r+1 spokes. Compared to r plus at most 1/3, this leaves at least 2/3 to pay the label.
* For a genuine edge, take absent state a₁,a₃,…,a₂ᵣ₋₁ and selected state T,a₃,…,a₂ᵣ₋₁. Both give baseline r. With the release just described the new choice gains one when selected. It retains the class and slots of T.

### Two S terminals and opposite-parity runs

Let n be the odd number of A vertices. The absent state buys both terminals and takes maximum independent sets on the two runs, totalling (n+1)/2.

For n≥3, designate the first two A on the even run if nonempty, otherwise the first two on the odd run. For a genuine edge, the selected state buys the designated pair and alternates around the remaining odd path, selecting (n+1)/2 vertices. The released pair gives one more saving. The new choice is Z, carrying the slots of the selected terminals. Its required weight is at most

    n/2 + 2/3 − (n+1)/2 = 1/6.

When the designated edge is labelled on the even run, break there and buy both terminals. There are now three odd paths of A. Their independent sets give (n+3)/2, an excess at least 5/6 over target.

When the designated edge is labelled on the odd run, the even run was empty. Write T,a₁,…,aₙ,U in cyclic order. Break at a₁,a₂, buy T and select a₁. The remaining n−1 spokes form an even path permitting half of them selected with aₙ bought. Thus U is isolated. Apart from U, the excess is at least 1/2−1/3=1/6. The isolated slot supplies at least another 1/3 by Section 5.

For n=1 the cycle is T,U,a. If both terminals are original S, take the absent state. The loss is at most 1/6. The triangle must include an artificial binary edge involving S from Section 2, since the original graph was triangle-free and Section 4 introduces edges only at choices. Distinct such charges use distinct edges, so Section 3 pays this loss.

Otherwise let T be a special S. If T–a is labelled, break there, buy U, select a, and isolate T, giving the same 1/6 plus 1/3 as above. For a genuine T–a edge, a is marked in the group of the two bases controlled by T. Use absent state {a} and selected state {T}. The selected state already buys that group's common leg. Release the single base of a when selected for one extra unit, controlling just that base by the new choice of class Z. Its target and slot rule are as for n≥3.

Every removal deletes at least one A vertex and adds no new edge among surviving A vertices. The process ends with all the cycle obstructions in Lemma 2 of overlap3.md excluded in the awake binary graph.

## 5. Owner accounting and conclusion

The choices of reductions above use no slot weights or slot decisions. Decide those now. Count a heavy label bought at a break at most once, using any one of the breaks that called for it. All other labels in H will be free to omit, since all reductions and remaining clauses can be satisfied without using them. A heavy spoke not bought at a break can simply be omitted, saving one against its target 1/2.

At a bare owner mark as available each slot in H not bought by a break, and each isolated S slot from Section 4. These are distinct original slots. Each available slot can be omitted or bought, giving one or zero above its baseline independently of the remaining clauses. We need an extra 1/3 above its ordinary 1/3 target for each isolated slot. The following rule obtains at least this much on average for all available slots of an owner.

* With one or two available slots omit them and buy one companion slot. Each omission gains 2/3 above target. Reserving 1/3 for the bought companion leaves at least 1/3 per available slot.
* With all three available, omit two and buy one. The total gain above the owner's target is one.
* With none available, retain the ordinary slot restriction unless the owner is already paid.

A companion slot whose purchase has already been accounted for needs no further expense. If a companion is an original light slot, require it bought throughout reconstruction and change its initial target to zero. This costs just its reserved 1/3. Here are details ensuring compatibility with the prior reductions. Initially impose a zero target and forbidden selection on each such original light S. In a one-terminal transfer propagate this prohibition and zero target unchanged. In a two-S transfer if either parent has this prohibition, impose it also on the new Z and use zero target. The absent state suffices since the sum of the parents' weights is then at most 1/3, below the 1/2 built into the baseline. Other transfers keep the original upper bounds on targets. A compulsory absent state or a charged conflict never forces a prohibited selection. The only terminals that become isolated are class S, whose unique original slot is itself available and is therefore decided by the owner rule. Thus restrictions and credits are consistent even when classes were computed before purchases. Any terminal left with a prohibition at the end can be fixed absent and its incident clauses dropped.

Buy the remaining reserves, deleting their clauses. Project clauses of length at least three onto two distinct entries, keeping binary edges. At least two distinct entries exist because the occurrence bound is two. As in Section 5 of packed-only.md, if a projected longer clause lies on a cycle, both its chosen entries are saturated and cannot occur in it again. A third entry has projected degree at most one. Reroute one endpoint to that entry, destroying the cycle and creating none. Thus all final cycles use binary clauses only and have the required exclusions.

Apply Lemma 2 of overlap3.md with A, S, Z and the remaining disjoint forbidden triples of slots, discarding restrictions rendered impossible by a bought slot. This meets all remaining targets. Undo the reductions in reverse order. Every satisfied concatenation gives a valid release decision on its parents, including when the satisfaction comes from a purchased label. Every released base has its marked spoke bought and its unique private page hit by a purchased leg. All bare owners are covered by the slot rules. The savings including the local credits therefore reach |P|, proving the claim.

## Limitation

A packed side occurring frequently in triangles with just two packed sides cannot in general be set aside as a label. Such a projection would leave unary clauses and invalidate the pairing and cycle analysis. A marked base with several exterior obligations after its private page likewise has no provision here. These restrictions are substantial.
