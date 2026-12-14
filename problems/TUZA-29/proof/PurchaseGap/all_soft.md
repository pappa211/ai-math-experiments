# Prescribing all private bases when every owner has a nonadjacent tip

## Result and dependencies

Let G be a finite simple graph and P a maximum packing of k edge-disjoint triangles. For every packed triangle choose an external triangle sharing just one packed edge with the entire packing, this edge being a side of that packed triangle. Require that the two vertices opposite their shared edge are nonadjacent.

Then there is a triangle edge cover of size at most **2k** containing every shared edge. There are no conditions on four-cliques elsewhere in G or on the triangles among bases sharing a tip. In particular this proves the one-maximum prescription under the stated nonadjacency and existence conditions. It leaves open owners without a private page and owners whose private pages all have their tips adjacent to the opposite vertex.

Use the notation and the sections on contacts and opposite spokes of [soft.md](soft.md), **without** either condition on base triangles used later there. In particular each owner I=xya with page xyd has base xy, center a and tip d. Its spokes xa,ya can be regarded as pointing from the center to the base endpoints. Every private page of I uses its base by nonadjacency and maximum packing size.

Buy all bases. In the original residual system of unpaid triangles, each triangle has a designated pair of spokes with the same base endpoint and the same tip. Its closing side is either free, in which case both of the pair are marked, or a spoke, in which case only the member at the center of that closing spoke is marked. A paid contact below means the latter type, with a packed closing side, even when its triangle has not been bought. Its arrow goes from the marked to the unmarked end of the designated pair. A free contact gives an arrow each way. These arrows on spokes should be distinguished from orientations of individual spokes from centers to base endpoints in G.

Use the following consequences of the earlier proofs.

* A spoke with two or more marks is called heavy. Its mate, the other spoke of its owner, has no marks. A spoke with an outgoing paid contact has a mate occurring in at most one designated pair, by the sharpening in [cycle.md](cycle.md).
* No three spokes form a directed triangle in G with the orientations from centers to base endpoints. Their three owners would be distinct and the chosen pages would be disjoint since each intersection occurs at a center of one of the owners. Switching them to these pages frees the triangle and enlarges the packing.
* Call a directed cycle of length at least five good if every owner on it was marked on both spokes in the original residual system. A helper is the closing spoke on one of its contacts. By [the cycle lemma](cycle.md), the mate of a helper has at most one mark. More precisely, if the helper has center c and base endpoint w, and the mark on its mate has opposing center a, the good cycle has common base endpoint a and consecutive centers c,w. In particular the side aw is packed with center w.

We will also use the odd-cycle procedure of [prune.md](prune.md) and the distribution argument of [parity.md](parity.md), checking below why they still apply after the new purchases.

## 1. Heavy spokes with an incoming contact on their mate

Let I=xya have heavy spoke xa. If the mate ya occurs in a designated pair, its contact Y=yac must be paid, with closing side ac centered at c. Write the other owner as K=ywc with center c. All owners supplying designated pairs at I have the same tip d.

For any contact marking xa, its opposing center cannot be c, since ac has the wrong orientation. The opposite-contact argument of soft.md thus gives exactly two possible forms.

* Its designated neighbor is the owner J=xwb with other base endpoint w.
* Its closing side is free and occurs on the chosen page of the owner of ac.

Each form permits at most one marking triangle. In the second case that page has just one free leg through a. Since xa is heavy, there are exactly two distinct marks, one of each form. Write them as X=xab and X′=xae, with X′ free. In particular b≠c.

At K, the spoke yc has outgoing paid contact Y, so its mate wc occurs in at most one designated pair. If there is one, the opposite-contact argument forces the opposing center to be a or the other base endpoint to be x. In the latter case the neighbor is J=xwb. Thus there are three cases.

### No contact on wc

We may buy yc and omit wc. The omitted spoke cannot be a helper of any good cycle. Otherwise the mark Y on yc would imply that aw is packed with center w. But wb has center b. If ab is free, the triangle awb would have its only two packed sides without a common head, contrary to the designated-pair rule. If ab is packed it has center a because X marks xa, so w→a→b→w is a forbidden directed triangle.

### Repeated closing side

If the other contact is wca, both contacts at K are paid and marked at K with the same closing side ac. By the sharpening neither spoke has any other designated contact. Spend K's one unit buying ac, omitting both spokes of K. The argument just given excludes wc as a helper. If yc were a helper, the mark on wc would imply that ay is packed with center y, whereas ay belongs to I with center a. Thus neither omitted spoke is a good-cycle helper.

### The three contacts xab, yac, wbc

In the final case Z=wbc is unpaid. Then abc is also unpaid, since all three sides occur as closing sides of these unpaid contacts. The side ac is a spoke centered at c. The side ab is free or a spoke centered at a. Two packed sides alone could not have a common head in abc, and one packed side alone is impossible after the bases are bought. Thus all three are packed, and avoiding a directed triangle requires the orientations

    c → a,    a → b,    c → b.

In this case K has two paid outgoing marks and each of its spokes occurs in just one designated pair. The mate ya of the heavy spoke xa occurs only in Y, since X is a paid outgoing mark at I.

Again wc cannot be a good-cycle helper. If yc were such a helper, the mark Z on wc would give a good cycle with common base endpoint b and consecutive centers c,y. The vertex bc of that cycle would be marked by bcy. It is already marked by abc, whose designated pair consists of bc,ba with paid closing side ca centered at c. The two marks contradict the one-mark rule on a both-marked owner. Thus neither spoke of K is a good-cycle helper.

The owner J has **no paid outgoing contact and at most one free contact per spoke**. To see this at xb, compare any mark there with Z at wb. Its opposing center cannot be c since bc has center c, and its other base endpoint cannot be y since the corresponding owner would be I and X does not mark xb. Thus only a free closing side on the page of the owner of bc is possible. There is only one such free leg through b. The same argument at wb uses X at xb and excludes the owner K and the center a.

Call this last case a triple (I,K,J), with I the heavy owner and J its target. Its paid contact X goes from the heavy spoke xa to the target spoke xb. Each heavy owner in a triple is in just one triple as heavy owner, since its mate has only one contact. The owner K occurs as the middle member in just one triple, since its two sole contacts have different recipients I and J and only I is heavy. These roles are disjoint. Target owners can repeat, but cannot be heavy owners or middle members since their marks, if any, are free.

## 2. Spending the first units

An available spoke carries one half unit of potential cost. We start with 2k available spokes and k units after the bases are bought. Remove spokes as follows, using at most half the number removed in additional purchases.

For each heavy owner not in a triple, buy its heavy spoke and omit its mate. Any contact on the mate is treated by buying yc or ac at its source K in one of the first two cases above. In the first case remove both spokes of K and buy yc. In the repeated-closing case remove both spokes of K and buy ac. Count each source K just once. A source in the first case may itself be heavy with an isolated mate, but then the very same purchase was already specified. A source in the repeated-closing case cannot be heavy. If it serves two such incoming contacts, the common closing side pays both. None of these sources is in a triple. Indeed the first type has an isolated spoke, the second has two paid outgoing contacts with identical closing side, and the triple roles have the distinct properties proved above.

Every omitted mate of a heavy spoke is excluded as a good-cycle helper by the cycle lemma. All other unbought omissions so far were also proved safe in Section 1. A purchase of a closing side ac using K's unit need not remove the spoke ac from its own owner's quota. If that spoke stays available, regard it as an isolated, already paid label. An extra selection of it in later accounting only overestimates the cost.

For every triple (I,K,J) buy the mate ya of the heavy spoke xa. Remove that mate, and remove both spokes yc,wc of K. For each target J, if just one triple has that target, buy and remove the mate wb of the target spoke xb. If there are two or more triples with target J, buy and remove both spokes of J.

If there are m triples and these target purchases number r, then r≤m. The triple procedure removes 3m+r spokes and spends m+r units, at most half the number removed. Its only unbought omissions are the spokes of middle members K, proved safe in Section 1. Their two contacts Y and Z are covered by ya and wb respectively.

At this stage every designated pair of a still-unpaid triangle consists of available spokes, and so does every helper of a surviving good cycle. The only owners with a single available spoke are heavy members of triples and targets occurring just once. A prepayment on an available label does not affect this count.

## 3. Components with free contacts

On the available spokes draw the arrows of all remaining unpaid contacts. The free contacts form a matching in the undirected sense. This holds because a retained heavy spoke has exactly one original free mark, and every other available spoke has at most one mark altogether.

The paid contacts going out of retained heavy spokes likewise form a matching. They can only be the X contacts of triples, and only a target occurring once can still have its target spoke available. Target owners and heavy owners are disjoint.

Call the union of these two matchings D₀. Every component of D₀ containing an edge is bipartite, since cycles alternate the two matchings. No vertex incident to an edge of D₀ has an outgoing arrow outside D₀. This follows for heavy spokes and targets from their mark descriptions, and at any other vertex a free contact exhausts its sole possible outgoing mark.

All remaining edges are singly directed, with outdegree at most one at each remaining vertex. Any full component meeting an edge of D₀ therefore consists of a single nontrivial component of D₀ with trees attached. For example, contracting each nontrivial component of D₀ gives sinks with no outgoing arrows, and an undirected connected component can contain at most one such sink and then has no cycles. Hence every component meeting an edge of D₀ is bipartite. Every other component is a tree or has a single directed cycle of paid contacts.

The same description persists after further deletions and purchases, with D₀ restricted to its surviving edges.

## 4. Treating the other odd components

We may now apply the procedure of [prune.md](prune.md), starting after the purchases above instead of the initial heavy-spoke deletions there. Here are the checks on that use.

* All odd cycles are directed cycles of paid contacts and have length at least five. A triangle of these contacts would contradict the forbidden directed triangle of centers. Every vertex on an odd cycle still has its mate available. A single available spoke of a heavy owner has all its outgoing arrows in D₀, and a single available spoke of a target has no paid outgoing arrow. Neither can be on such a cycle.
* For a bad cycle, the proof in prune.md may delete an owner K_j sending a paid contact to the opposite spoke of a cycle owner. This K_j also has both spokes available. A single target spoke has no outgoing paid contact. A single heavy spoke could send a paid contact only to a target owner, whereas a cycle owner has a paid outgoing contact and a target has none. These checks also apply to the next K_(j+1) in the repeated-closing case there.
* All deletions in that procedure therefore still remove two available spokes, spend at most one unit and omit no helper needed by a surviving good cycle. A prepayment on an isolated available label causes no difficulty. The proof exposing an originally unmarked mate uses only designated pairs, the opposite-contact argument and the cycle lemma, so is unchanged. No new cycle can appear by deleting contacts.
* At termination the bipartite components, including those meeting D₀, receive a random uniform bipartition class. The propagation through components with a helper already treated in prune.md uses only marginal probabilities, and covers every remaining bad cycle by the witness proved there. On the still untreated union there are only components with directed good cycles, no edge of D₀, and all necessary helpers retained. The geometric verification and balanced distribution in parity.md apply to that union exactly as stated. In particular between two centers two steps apart on a surviving cycle, any unbought spoke would still give an unpaid chord, which is impossible there.

Thus the remaining requirements admit a distribution buying each available spoke with probability one half. Some realization costs at most half the number available. All expenditures above fit the original k units in addition to the k bases, proving the result.

## Clarification to Section 4 on already paid labels

In applying the second possibility of prune.md under “Opposite slots on a bad cycle”, the newly forced triangle U_(i+1) need only be a contact in the **original** system immediately after buying the bases. The side y_(i+1) a_(i+1) may have been prepaid with another owner's unit. The other two sides are still unbought, since y_(i+1) a_i is in the surviving repeated contact at K_i and a_i a_(i+1) is in T_i. All three are packed spokes. Thus the original contact exists, with its indicated designated pair and orientation, irrespective of that prepayment.

Use the comparison with T_(i+1), the two possibilities for a mate contact, and the sharpening in the original system. They force the same K_(i+1) and show that its mate s_(i+1) has no designated contact even originally. Both spokes of K_(i+1) are still available. Indeed y_(i+1) a_i is available by the surviving repeated contact, and its **original** outgoing paid contact U_(i+1) goes to a cycle owner with a paid outgoing mark. This excludes both kinds of single available spoke described in Section 4, since even originally the target owners had no paid outgoing marks and the only paid mark of a retained heavy spoke went to a target owner. The exclusion of s_(i+1) as a good-cycle helper uses only that original mark U_(i+1). Buying y_(i+1) a_i therefore remains legal and pays the surviving repeated contact as required.
