# Recheck of the disjoint deletion argument, and consequence

The argument in review/Double/disjoint-many.md passes my independent check. No appeal to ordinary graph closure is needed. A group of three distinct tips requires three different blocks even when some tips are points of other marks. Any one such block buys the conflicting pair of spokes and the opposite side then covers the remaining group. A block may serve as a choice for several groups, but at most five. In a cone only its apex is eligible for incident conflict, and it lies on at most one marked triple. On five points at most five distinct terminals occur. A greedy repeated selection of an edge would not by itself give the needed factor. Instead the integral bipartite vertex-cover argument in the proof gives 5m≥3q. Complete-four groups can always use their own two purchases. If every group is complete, a shared side lets the two containing parts share one purchase, even if there are additional overlaps. Without such a side connectedness forces a single group and no remaining block, and this contradicts member criticality.

Here is a useful reformulation. Under the smallest combined failure hypotheses, for any set P of p≥1 pairwise **point**-disjoint members one always has

    τ(H−P) ≤ 2(h−p)−1.

Indeed if they do not extend, then ν(H−P)≤h−p−1 so the inequality on proper subfamilies gives the stronger bound 2(h−p)−2. If they extend, apply the proof above. The notation H−P deletes every triple meeting a prescribed member in a side. This reformulation does not claim that the nonextendible residual has positive slack relative to its *own* rank. In the ordinary strict graph minimum the same numerical upper bound cannot be asserted this way, since at p=1 there the residual must be tight.

## Marks missing from a subfamily

Let F be any subfamily of H with τ(F)=2h−1 and let D consist of all H pairs absent from its support. No member of H uses two D pairs. Otherwise one could append that member to a maximum of F avoiding its only possible supported pair, by the rank border. Each H member using a D pair has its other two pairs in F, called its legs. Every maximum of F meets its legs.

If P consists of p such members, point-disjoint or just two side-disjoint ones, let A be the union of their 2p legs. Then
     
    2h−1−2p ≤ τ(F−A) ≤ τ(H−P) ≤ 2h−1−2p.

These are equalities, so in F all the legs are simultaneously purchasable in one minimum cover. Also ν(F−A)=h−p by the proper-family lower bound on rank and appending P. Thus these prescriptions extend to a maximum using only F for the rest. In fact these conclusions hold whenever P is a packing of members each using a D pair and H−P does not have cost 2(h−p). The rank identity holds for every such P even without that condition, since the first lower bound alone supplies it. Hence every point-disjoint such prescription qualifies for the common-maximum statement directly, too.

For F=H−D at cost 2h−1, the graph on the remaining pairs joining the two legs of each discarded member is a minimal list of demands not met by an optimum F cover. An optimum F cover meeting all demands covers H, impossible. Upon removing any one discarded member, criticality of H supplies a cover of size 2h−1. The F part of that cover already needs this entire budget, so every other demand is met on its legs. Demands of one D label form a matching. Two demands of **distinct** labels can both have both endpoints bought whenever they have disjoint endpoints, by the double bound. Arbitrarily many such demands can all have both endpoints bought when the corresponding ground triples are point-disjoint. This gives a simultaneous restriction on a family of covers, rather than a single cover meeting the entire list. In particular taking D to be just one side is not enough to obtain a contradiction.

This last application is a coordinator deduction. It has not received a fresh outside audit, and is not required for the disjoint deletion result.
