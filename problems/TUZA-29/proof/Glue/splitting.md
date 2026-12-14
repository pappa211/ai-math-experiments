# Splitting a port in a strict family

Ordinary conditional result for the arbitrary-family problem. The claim uses maximality of the number of supported ground points, after minimizing the number of triples in a strict counterexample. It is **not** a claim about edge-minimal graphs, about an arbitrary smallest equality-classification failure, or about link connectivity alone.

Suppose a strict counterexample exists. Choose H as just described, on its support, and put h=ν(H). The secondary maximum exists since the number of supported points is at most three times the number of members. Then τ(H)=2h+1. Every family with fewer members satisfies the target, by the primary minimum. Deleting a single member and adding one side back proves the cost equality. Also every pair of resources can be avoided by a maximum, since purchasing the two resources leaves cost at least 2h−1, hence rank h. In particular every supported pair has at least two tips. For a member abi, a maximum avoiding ai,bi must use ab since otherwise abi could be added. It must use ab at a different tip.

Fix a supported pair ab and denote its tips by D. Write R=H−ab, with all ab-pages deleted. This is tight of rank h by the one-pair restoration bound. Every family intermediate between R and H, other than H, also has rank h and cost 2h. Every optimum of such a family avoids ab since it must pay at least 2h on R.

For i in D let Lᵢ={ai,bi}. Draw the graph Γ on D joining i,j when

    ν(R−Lᵢ−Lⱼ)=h−1.

Equivalently one can switch abi to abj with the other h−1 members fixed in a maximum packing. The maximum avoiding ai,bi above shows that every tip has a neighbor. Indeed it must contain abj, and the remaining h−1 members avoid both leg pairs. The reverse rank bound follows by adjoining abi.

## Projection to the link components

The link Lₐ is the graph of edges xy with axy in H, without isolated vertices. It is connected. Otherwise splitting a into two points according to a nontrivial partition of its link components preserves all incidence between pairs and members and increases the number of supported points. The same holds at every point.

Each component of Lₐ−b contains a tip since Lₐ is connected. **The graph obtained from Γ by projecting its tips to these components is connected.** This includes the convention that the graph on one vertex is connected. An identical assertion holds with a and b exchanged.

To prove this, split the components into any two nonempty classes. Replace a by two fresh points a₁,a₂. Each row axy with neither x nor y equal to b uses the new point determined by the component of x,y. Each abi uses the new point determined by i. All pair incidences are preserved except that ab splits into a₁b and a₂b, both supported. Any cover collapses to a cover of H. A packing loses at most one member upon collapse, since only the two new ports can collide.

For the new family J, both proper one-port restrictions and its zero-port restriction have rank h and cost 2h, as they correspond to proper intermediate families above. Buying one port in addition to an optimum for the other restriction gives τ(J)≤2h+1, so equality holds by collapse. If ν(J)=h, this is a strict failure with equally many members and one extra point, impossible. Hence ν(J)=h+1. Every maximum uses both ports. Dropping its two port pages leaves h−1 members of R witnessing a Γ edge crossing the chosen split. This proves the projection claim. It also gives the exact two-port signature of [ports.md](ports.md), with both ports incident, their far endpoints unsupported as a pair, and the inequality holding on all subfamilies of J by the original primary minimum. It does not assert that such a split actually exists.

## Why further splitting does not produce the desired three-port piece

More generally split the components of Lₐ−b into one or more nonempty classes. Independently do the same in L_b−a. Use the indicated new point at each end of every row containing a or b, in particular the class of its tip on ab-pages. For each tip i, its two classes specify a restored port. Use only class-pairs realized by some tip. The incidences on all pairs except ab are still unchanged. Every proper restriction of the restored ports has cost 2h. For the lower bound it contains the relabelled R. For the upper bound use an optimum of the corresponding proper intermediate family in H, which avoids ab. Thus the full cost is 2h+1 by collapse and buying any one port.

If there are at least two resulting ports, either the a or the b partition is nontrivial. The projection claim for that endpoint supplies two tips joined in Γ whose new ports differ. Their pages are compatible after the split, so those two ports alone raise rank to h+1. With three or more resulting ports this is already a proper restriction. Consequently the three-port signature required by the Fano assembly cannot be obtained by this direct splitting of a missing pair in a maximally supported member-minimal strict family.

This does not exclude a three-port signature with a hereditary residual by a different construction. Conversely the unconditional-equivalence construction in [ports.md](ports.md) deliberately has a nonhereditary residual.

## Even mixing many such pieces cannot suffice

Here is a stronger obstruction to the proposed construction. Assemble any number of pieces along shared port labels under the disjointness hypotheses of [ports.md](ports.md). A piece may have arbitrarily many ports. Suppose each piece has a port-free residual of rank r, cost at most 2r after deleting **any nonempty set of ports**, and a chosen subset W of at most two ports such that making only W available already permits rank at least r+1. Parameters r and subsets W can differ across the pieces. The union then satisfies the inequality.

Choose a maximal collection of pieces whose W sets are pairwise disjoint. Use a rank r+1 packing with only W available in each selected piece and the baseline r packing in each other piece. Each W is nonempty by the residual rank. Buy all labels in the selected W sets. This hits at least one port of every piece by maximality, so the remaining cost is at most the sum of the 2r terms. The extra purchases are at most twice the number of selected pieces. This proves the inequality. The cost of the unrestricted piece is not needed.

In particular an arbitrary mixture of the split pieces above, even from different potential minimal strict examples chosen with the secondary maximum, cannot give a strict violation by this method. Extra identifications of nonport resources or new graph triangles outside the listed pieces are not covered by the argument.
