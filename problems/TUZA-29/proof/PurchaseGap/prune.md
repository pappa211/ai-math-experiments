# Eliminating odd cycles with one-sided owners

Use the notation of [soft.md](soft.md). We require a maximum packing with a chosen private page per owner whose tip is nonadjacent to its center. There are **no** conditions on the graphs of bases at individual tips.

After buying all bases, call a spoke heavy if at least two triangles mark it in the sense of soft.md. Call an opposite spoke its mate. Assume that for every heavy spoke, its mate occurs in **no designated pair**. The mate is allowed to close any number of triangles.

Then there is a cover of size at most twice the packing number containing every base.

This proof uses [cycle.md](cycle.md) and [parity.md](parity.md). It does not settle the case of a heavy spoke with a mate that receives a contact.

## Deleting pairs of spokes

Prebuy each heavy spoke, removing it and its mate from the available set of spokes. In this proof a deletion always means buying one spoke and removing the pair of spokes of that owner. Each deletion preserves the budget of one half per available spoke. A removed unbought mate may still occur as the closing side of an unpaid triangle. We ensure that no such mate occurs as a member of its designated pair.

On the available spokes use the directed graph of designated pairs of unpaid triangles, with arcs going out of marked ends. Every available spoke has at most one outgoing arc. Each subsequent deletion can be made if the mate to be omitted occurs in no current designated pair. Arcs can only disappear, so no new directed cycles are created.

Here and below an odd cycle means a cycle of odd length at least three in the underlying simple graph. It is necessarily directed, and its length is at least five as in parity.md. Call it good if all its owners had marks on both spokes immediately after the bases were bought. Call all remaining odd cycles bad. For an edge of an odd cycle its helper means the third spoke of the corresponding triangle, which is the closing side of that designated pair. Every helper of a good cycle is available after the first deletions. Indeed it cannot itself have been bought, and if its mate were heavy this would contradict cycle.md. We maintain this property for surviving good cycles.

One fact used several times is that **three packed spokes cannot form a directed triangle of centers pointing toward base endpoints**. The three owners would be distinct, since two spokes of one owner have the same center. They meet pairwise at a center for one of the pair, so their chosen pages are disjoint. Switching all three owners to those pages frees the triangle, contradicting maximal size.

## Opposite slots on a bad cycle

On any current bad cycle write its vertices as x a_i in cyclic order, with corresponding owners I_i=x y_i a_i having center a_i and common tip d, and unpaid contacts T_i=x a_i a_(i+1). Thus the spokes a_i a_(i+1) have center a_i. The base endpoints y_i are distinct. The indices here and below are cyclic.

At least one i has y_i a_i originally unmarked. This spoke is still available because its mate x a_i is on the cycle. By the sharpening in cycle.md, it occurs in at most one designated pair. If it still occurs in one, its triangle U_i has closing side a_i c_i packed with center c_i, and its designated neighbor has to be

    K_i = y_i y_(i+1) c_i,   center c_i,   tip d.

Indeed the opposite-contact argument applied to U_i and T_i forces this second base endpoint unless c_i=a_(i+1), which would contradict the orientation of the same closing side.

Consider the other spoke s_i=y_(i+1) c_i of K_i. If it occurs in a designated pair, the opposite-contact argument with the paid outgoing mark U_i at K_i forces one of two possibilities.

1. The other owner has second base endpoint x, so it is I_(i+1). This is impossible. Its contact with K_i either has packed closing side or is free and marks I_(i+1), so comparison with T_(i+1) forces y_i=y_(i+2) or c_i=a_(i+2). The first equality is impossible. In the second case the closing side is the packed spoke of T_(i+1), making the new contact an outgoing paid mark on y_(i+1) a_(i+1). This contradicts the sharpening since x a_(i+1) already occurs in two designated pairs.
2. The other owner has center a_i. Then this contact repeats the closing side of U_i, and is also marked at K_i. In this case the spoke y_(i+1) a_i of that other owner and the spoke y_(i+1) a_(i+1) of I_(i+1) form a designated pair closed by the spoke a_i a_(i+1) of T_i. All three sides are still unbought. As before, comparison with T_(i+1) forces the new owner to be K_(i+1) with center c_(i+1)=a_i, and we have the corresponding U_(i+1). The argument applies to this incoming contact whether or not the mate of x a_(i+1) was originally unmarked. Now the spoke y_(i+1) a_i already occurs in two designated pairs, so its mate cannot have an outgoing paid mark. Applying the same two possibilities to K_(i+1), its mate must therefore occur in no designated pair.

In either case where a K_j is obtained with s_j in no designated pair, this s_j cannot be a helper of a good cycle. If it were, the mark U_j on its mate forces by the last part of cycle.md that this good cycle has common base endpoint a_j and consecutive centers c_j, y_(j+1). In particular a_j y_(j+1) is a packed spoke centered at y_(j+1). But this gives the forbidden directed triangle

    y_(j+1) → a_j → a_(j+1) → y_(j+1).

We can therefore delete K_j by buying the spoke in U_j and omitting s_j. If the second possibility above occurred, do this first at j=i+1 and then, as needed, at j=i. This last deletion is legal since the sole possible contact at s_i has just been bought. If the bad cycle disappears at any stage, we may stop processing that cycle.

## Remaining dependencies

For the original bad cycle this exposes y_i a_i in no designated pair. If this spoke is not a helper of a good cycle, delete I_i by buying x a_i. Otherwise keep it. In this last case the bad cycle itself has a helper which is a vertex of that good cycle. Indeed apply cycle.md to the helper y_i a_i on the good cycle. Its mate x a_i is marked by T_i. The good cycle must therefore have common base endpoint a_(i+1) and contain the spoke a_i a_(i+1), just as claimed.

Continue whenever a bad cycle lacks such a witness consisting of an isolated opposite spoke needed by a surviving good cycle. Every step either deletes an owner, or certifies a witness. Isolation cannot be lost, and a witness can cease to work only if its good cycle is destroyed. Hence this finite procedure terminates with all remaining bad cycles witnessed.

To finish, assign a random balanced cover to components of the current graph. A balanced cover buys each spoke with probability one half and meets every requirement of the component, allowing its helper when available. Start with the bipartite components, using a uniform choice of bipartition class, in particular a fair coin for any isolated spoke.

If an odd component has a cycle edge with helper in an already treated component, delete that edge temporarily and take a bipartition of the resulting tree. The endpoints of the removed edge are in the same class. Buy that class when the helper is unbought, and buy the opposite class when the helper is bought. This keeps every marginal equal to one half and covers all requirements of that component. No older choices have to change.

Iterate this rule to exhaustion. Every witnessed good cycle has been treated by its isolated helper, and every bad cycle by the helper on a treated good cycle. All remaining odd components are good, have every helper available, and none of their helpers lies in a treated component. On their union all conditions of the projected-contact lemma in parity.md hold, by its geometric verification. Use the distribution supplied there to finish the balanced cover.

Thus the expected cost on available spokes is exactly half their number, and at least one realization costs at most this much. Restoring the base purchases and the one purchase per deleted owner proves the claim.
