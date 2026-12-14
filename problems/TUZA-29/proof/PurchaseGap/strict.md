# Strict saving when no spoke is heavy

This is a separate strengthening under an extra hypothesis. Work in the setting of [all_soft.md](all_soft.md) and suppose P is nonempty. In the original residual graph of designated contacts, assume **each spoke is marked at most once**. Then a cover containing the bases has size at most 2|P|−1.

Use all spokes as available labels and do not prepay any of them. The geometric verification in [parity.md](parity.md) applies immediately, since every closing spoke of a paid contact is available. Let k=|P|. Suppose that every cover containing all the bases needs at least k further edges.

The balanced distribution of parity.md supplies a random cover of the residual requirements with expected size k. Consequently every outcome of positive probability has size k. In that construction thin successful proposals by independent coins. At each cycle vertex the thinning probability is strictly between zero and one, because the unthinned proposal success probability is strictly larger than the desired final value. Thus every combination of initial breaks on odd components and bipartition classes on other components occurs with positive probability and with no flips performed. Each such initial cover has size k. Also any specified root flip occurs with positive probability as the only flip. The corresponding initial choice with no flips has the same size. Therefore at every root of an odd cycle the attached tree has equally many vertices at odd and even distances from the root. In particular it contains more than its root. The two color classes in each bipartite component have equal size as well.

There cannot be a leaf whose sole incident edge is a paid contact. Indeed its third spoke belongs to a different component by the base endpoint rule. Choose initial covers selecting the leaf and that third spoke simultaneously. This is possible by independence and the positive initial purchase probabilities. Now discard the leaf. Its only designated contact is covered by the third spoke. Any other triangle using the leaf only as a closing spoke is covered by its designated pair in the initial choices. We have saved one edge, a contradiction.

This excludes every odd component, since a nontrivial tree attached to a directed cycle has a leaf outside the cycle, and its sole edge must be paid. The same reasoning excludes any trees attached to an even cycle. A tree component cannot be an isolated vertex by equality of class sizes. A tree with at least three vertices would have at least two leaves and could contain at most one free edge, since that edge uses both endpoint marks. Those leaves cannot both have the sole free edge as their incident edge unless the component consists of that edge alone. Hence our only possible components are isolated free edges and even directed cycles of paid contacts.

In these components every spoke is marked. If both spokes of one owner are marked using a common free closing edge, their two designated pairs are isolated free edges. Buy the common free edge once in place of the two initial choices for these pairs. This saves one unit, since all other requirements are already paid at their designated pairs. Thus such repeated free closings cannot occur.

Now let an isolated free edge correspond to xab with owners I=xya and J=xzb of common tip d. The mates of xa,xb are marked and cannot use the same opposing centers b,a just seen. By the opposite-contact argument of [soft.md](soft.md), their neighboring owners both have base yz. Thus both neighbors are the same owner K=yzc with center c. Both contacts yac,zbc are unpaid. In the unpaid triangle abc the side ab is free, so ac,bc must be packed spokes with common head c. Therefore K has incoming paid contacts on both of its spokes. In the component description above both must lie on directed paid cycles. Each then also sends a paid mark, although its mate has two designated contacts. This contradicts the sharpening in [cycle.md](cycle.md).

All components would now have to be directed paid cycles. This gives the same contradiction at any owner because each of its two spokes would occur in two contacts and have a paid outgoing mark. The assumption of equality was false, proving the strict saving.

## Application after deleting inactive owners

Use b and r as in [extensions.md](extensions.md). In the active residual problem form a graph on owners, joining any two whose spokes lie in a common unpaid triangle, including the owner of a packed closing side when present. The components can be handled independently. Indeed restricting to the packed edges of one component and the entire free edge set retains its maximum packing by supplementation, preserves its chosen pages and keeps exactly its unpaid triangles. Remaining triangles meeting a purchased base are already covered.

Let c count components containing no multiple-qualifying-page owner and no heavy spoke. Use the strict bound in each of these and the multiple-tip saving of extensions.md in all remaining components. This gives

    τ(G) ≤ 2ν(G) + b − r − c.

In particular one inactive owner of arbitrary type is allowed when the active packing is nonempty and no active residual spoke is heavy. This argument does not give a strict saving for every nonempty all-soft packing.
