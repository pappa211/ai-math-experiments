# Strict saving with all heavy mates outside the designated pairs

Assume the nonempty all-soft setting of [all_soft.md](all_soft.md), and assume every heavy mate occurs in no original designated pair. Then there is a cover with all prescribed bases and at most 2k−1 edges.

This separate argument removes the additional odd-cycle assumption of [chain.md](chain.md). It does **not** remove the assumption on heavy mates. Use T,Z,V,D as there. Specifically, buy the heavy spokes T and omit their mates Z. On V keep every original contact whose designated pair is in V, even when its closing lies in T. For auxiliary purposes one can use an independent fair coin for each member of T as though an isolated label. Counting the full cost of T separately already pays for each such use. We seek a saving below |V|/2 in expected remaining purchases.

If every odd cycle is good, [chain.md](chain.md) applies by the cycle lemma. Assume some odd cycle is bad, meaning that some owner there did not originally have both spokes marked. Every odd cycle here has length at least five.

## Isolated labels associated to bad cycles

For a bad cycle B use the notation x a_i, I_i, T_i of [prune.md](prune.md). Each index i with y_i a_i originally unmarked gives an isolated label by the opposite-slot argument there, without making any of its subsequent purchases.

* If y_i a_i has no surviving designated contact, take that label.
* Otherwise the contact U_i is paid incoming from K_i. If the opposite slot s_i of K_i has no surviving designated contact, take s_i.
* In the remaining case K_i has the repeated contact and K_(i+1) has isolated opposite slot s_(i+1). Take s_(i+1).

Indeed the forced triangle in the repeated case has all three sides packed spokes and its designated pair lies in V. Its sender has a surviving repeated contact and its receiver belongs to a cycle owner. This is exactly the comparison of prune.md. Only pairs at heavy owners could have disappeared. Call the distinct isolated labels so obtained reserves of B.

Reserves are disjoint for different bad cycles. For the first kind the mate is a cycle vertex, so identifies B. In the other kinds the mate has a paid outgoing mark to an originally or currently unmarked opposite slot of a cycle vertex. The mate is not itself on a cycle since it leads to a sink. The outgoing mark identifies the receiving slot and hence the cycle. Here the forced receiving slot in the repeated case is also a sink by the sharpening, since it already receives a contact and the cycle vertex has an outgoing paid mark. Thus within a cycle the only repetition possible is the terminal s_(i+1) shared by the index i using the repeated contact and by i+1.

Call a reserve protected if it is a helper of a good cycle. Neither of the terminal kinds is protected by the forbidden directed triangle in prune.md. If y_i a_i is protected, its mate's mark T_i forces a helper of B to be a **vertex** of the protecting good cycle G, namely a_i a_(i+1), by cycle.md.

## Accounting for all but one cycle

In the constructions below we will treat one distinguished bad cycle B separately. The other bad cycles can first be balanced as follows.

If one has a protected reserve, select one such reserve and a protecting good cycle. Give the reserve an independent fair choice. If that good component has not already been assigned, use the one-edge rule of prune.md to balance it using this reserve. The bad component can now use the helper on that good cycle in the same rule. The rule only needs that the helper be bought with probability one half.

For an undistinguished bad cycle with only unprotected reserves, omit its reserves as actual purchases. Use one fresh fair coin to assign the component by the one-edge rule on an arbitrary cycle edge. When its two ends are unselected, buy an endpoint additionally, at expected cost one half charged to one omitted reserve. Throughout the construction use the original fair choices as signals to other components, since an additional purchase cannot invalidate a cover. The omitted reserves of such a cycle are never needed by a good component. Other bad cycles use only the prescriptions just specified.

These assignments do not require the distinguished cycle or its reserves. Other bipartite components can be assigned independently by random color classes. One can continue assigning ordinary good components by a helper in an already treated component, and then use parity.md on any remaining collection closed under its helper arrows. Within such a remaining collection all geometric conditions are inherited. A potential chord still gives a designated pair since D kept all contacts with both endpoints in V.

## When a distinguished reserve is protected

Suppose at least one bad cycle B has a protected reserve R. Keep R as an ordinary fair isolated label. Its cycle B has a helper h on a protecting good cycle G. Treat all other bad cycles as above. In assigning any other good components by propagation, do **not** use R as the signal. Propagate good components through any available already treated helpers other than R. When G is treated, assign B by h as well.

If the process stalls with B untreated, G is still in the untreated collection. Apply [special.md](special.md) to the remaining odd components together with the isolated label R, using h as the designated support for B. All other remaining components have every helper in this collection. If B was treated earlier, apply ordinary parity.md to the untreated collection together with R instead. If no component remains, simply toss the coin for R.

These choices spend in expectation at most half the labels. They permit a strict saving. With positive probability R is selected and no thinned flip is made in the final distribution. In this event the ordinary good components in the final distribution have all requirements paid at the designated pairs, and B uses h, not R. Earlier assignments never required R. Thus R, being isolated, can be discarded in this event.

## When all reserves are unprotected

Now no reserve is needed by a good cycle. If a bad cycle has two distinct reserves, handle every bad cycle by its own dummy coin and omit all reserves. At least one extra half unit is saved.

If one reserve serves two indices via a repeated contact, the two spokes of K_i are paid leaves closed by the same side a_i c_i. Their components are different trees. The first leads to the sink y_i a_i and the second to the sender of U_(i+1), which leads to the sink y_(i+1) a_(i+1). Neither leaf helps a good cycle. For the second this is the terminal-slot directed-triangle exclusion in prune.md, which only uses the mark on its mate, not isolation. For the first the opposite repeated mark would force a good cycle with base endpoint a_i and a spoke y_i a_i centered at y_i, contrary to I_i. Use dummy coins for all bad cycles. Independently with positive probability both leaves are selected in their tree colorings. Discard them then and buy the one common closing side instead. Good cycles need neither leaf, and other edges in the trees are already covered by their designated pairs. This gives a strict saving.

It remains that each bad cycle has exactly one originally unmarked opposite slot. Take any such B. Four consecutive indices −1,0,1,2 have marks on both spokes of their owners. Then T_0 has a helper h in V or T. To check this localization of cycle.md, the opposite free contacts U_j and their neighbors K_j are forced at these four indices by exactly the first part of that argument, since both adjacent directed cycle contacts exist at each. No such c_j is a cycle center, since the resulting extra free mark at x a_j would contradict the two-mark bound. The five-to-six exchange and exclusion of q=y₁ apply at index 0. For q=y₂ use the same nine-to-ten exchange with the actual page of H₂, writing its tip as f in place of c₃. This f cannot be any cycle center. Otherwise the free edge a₃ f gives a free contact at x, producing an extra mark at the spoke of that center, which already has a paid outgoing mark in D and is not heavy. Also f≠d since a₃ is nonadjacent to d. The same disjointness checks now apply. This proves that h cannot be in Z and that any mark on its mate has opposing center x, as in cycle.md.

If h is a reserve, it cannot be terminal by the same directed triangle exclusion, which uses only this local conclusion on the mate's mark. Nor can h be B's own isolated opposite slot, since h has center a₀ and the one unmarked opposite slot has another center. Therefore h is an isolated opposite slot for another bad cycle B′. Its mate's mark forces a helper of B′ to be a vertex of B, just as for a protected reserve. Use h as a real fair isolated label, assign B by h and B′ by the resulting helper on B. Neither needs a dummy coin. Omitting B's own reserve now saves half a unit.

Finally, if h is not a reserve, omit B's reserve and assign every other bad cycle by its dummy. If h is already assigned, use it to balance B. Otherwise propagate good cycles as far as possible, assigning B as soon as h is assigned. If B remains untreated, h lies in an untreated ordinary good component and special.md applies. In all cases B uses no dummy payment, so at least half a unit is saved.

The expected cost is strictly below 2k including bases and fixed heavy purchases, proving the integral bound.
