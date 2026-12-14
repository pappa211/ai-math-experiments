# Moving the missing label along a path

Use arbitrary finite families H of distinct point triples, whose three sides are their unordered pairs. Fix a minimum side cover C, t=|C|. A selected forest is a selection of members whose intersection graph under side-sharing is a forest. A labelling assigns one distinct c∈C to each selected row containing it. The assertion that every minimum cover has a labelled forest of size t implies Tuza, by the two color classes of the selected forest.

Suppose H,C fail with a minimum number of members globally. H is critical for τ since any smaller family retaining the cost would retain this minimum cover. For each c there is a labelled forest of order t−1 omitting c entirely, by deleting all rows using c and observing that C−c remains a minimum cover. More generally every nonempty set of labels can be deleted with the analogous conclusion. No strict inequality of τ versus 2ν is assumed.

## Path structure

In ANY labelled forest F of order t−1 there is one unassigned label. Let B consist of all labels that can be unassigned in some valid re-labelling of this same F. There are precisely |B|−1 selected rows using B. Each contains exactly two B labels. They form a path on B in the sense that, for some listing b₁,...,b_j, the selected rows using B are exactly R_i containing b_i,b_(i+1) for 1≤i<j. If j=1 no selected member uses b₁. Other labels may occur on the path.

Indeed consider the incidence graph between labels and F rows. It is a forest, since no side occurs more than twice and contracting the doubly used sides to edges gives a subgraph of the selected forest. From the missing label move to rows incident to it and then to their assigned labels. Repeat along all alternating paths. Each reached label can be freed by re-labelling along its path, and comparison of two assignments by their alternating symmetric difference gives the converse. Each reached row has a unique assigned label and at least one other reached label. The reached graph is connected, has j labels and j−1 rows, so its 2j−2 edges force degree two on every such row. Each label has degree at most two, proving the path assertion.

## Exchange rule

Call a row private when it uses exactly one label of C. Choose F of order t−1 maximizing its number of private rows and then minimizing j. Suppose an outside row T contains just one B label b. If j≥2, then for **every** i the underlying set F−R_i+T fails to induce a forest. Indeed deleting R_i splits B into two nonempty paths. Assign T to b, all other labels on its subpath by the path away from b, and leave exactly one label of the other subpath unassigned. No label of this other path touches any selected row outside it. The new forest would have at least as many private rows and strictly smaller j, since R_i is not private.

For an endpoint b of a nontrivial B path, remove its incident row. Every T containing just b from B must have, among its other two sides, two incidences in some one remaining tree (a double side counts twice). Otherwise it could be added to the remaining forest, as b is now unoccupied, violating the rule.

For j=1 any outside **private** T with label b which can replace some selected row preserving acyclicity must displace a private row. This follows by assigning it the missing label and leaving the old assigned label of the removed row unassigned. No assertion is made that the new missing label will be absent from the forest. In particular if T has two contacts in total forming a cycle, every old row on the cycle is private.

The current target is to use these rules simultaneously over all such forests and the price τ(H−B)=t−|B|. They do not yet force an enlargement or a cheaper cover.
