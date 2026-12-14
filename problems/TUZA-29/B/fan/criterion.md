# Two different link induction tests

Let H be any finite family of triples. Each triple uses its three pairs. For v write Q for H without v, and J for the ordinary graph with edges xy whenever vxy is in H. Only consider v in the support. Choose a matching I of J, viewed as a set of pairs. Then

    ν(H) ≥ |I|+ν(Q−I).

Consequently the existence of some v and matching I with 2|I|+τ(Q−I) ≥ τ(H) in every such family would give the inequality by induction. An even stronger sufficient test is τ(H)−τ(Q) ≤ μ(J), since τ(Q−I) ≥ τ(Q)−|I|. This stronger test holds if an optimum Q cover leaves a bipartite subgraph of J. In fact a vertex cover of the remaining link of size at most μ(J) pays all missing pages via spokes. It suffices to leave no odd cycle in the link. This test and the optimization of actual Q−I cost are different from paying all members lost when deleting the sides of a fan.

For a precise minimax formulation let f(A)=|A|+τ(Q−A)−τ(Q) for link edges A. Then the first sufficient criterion at v says

    max_{I matching in J} (|I|+f(I)) ≥ min_{Y⊆V(J)} (|V(J)∖Y|+f(E(J[Y]))).

Here Y lists the unpaid spokes and the base of each page remaining on Y must be bought. Buying any prescribed set A of bases costs exactly τ(Q)+f(A) including those bases. No interchange of a maximum and a minimum is justified.

The files criterion.cpp and test66.py record preliminary tests. The former uses direct branching on one uncovered face for cost and recursion over choices for the first link vertex for the two local maxima. For n≤6 it enumerates all triple families and for n=7 it sampled using a fixed seed and greedy member deletion. The logs checks/fan6.log and checks/fan7.log found weak-test failures on all points but no full-score failures on all points of the same family. Those tests are exploratory only. The H66 control passes the full-score test at both orbit representatives. More importantly the [projective plane construction](../../proof/Topology/plane.md) with [independent review](../../review/Plane/critique.md) now refutes the stronger conclusion needed by this induction. The quantifier over all triple families, disconnected instances included, cannot hold.

## Keeping part of the link

For nonempty I one can retain the pages not touching the chosen fan, giving the residual H−S where S consists of the matched bases and their spokes. If I is maximal the two residuals coincide. In general one should keep the extra pages. A positive answer to this weaker test for some nonempty fan in every nonempty H is sufficient. A failure for a prescribed pivot does not refute it.

For this variant the exact net gap at a specific fan is

    τ(H)−2|I|−τ(H−S) = max_C ( |C∩I|−|V(I)∖W_C|−(|C|−τ(H)) ),

where W_C consists of endpoints of spokes paid by a cover C of H. Indeed τ(H−S) is the minimum number of pairs outside S in such a cover. The maximum above is equivalently the number of selected rows triply paid minus those singly paid, minus any excess cost. This formulation permits purchases anywhere and compares residual optima to the true original cost.

In the plane example an ordinary point u and a line {u,x,y,z} give a two-member fan {uyz,vux} removing all ten members on the corresponding five-set. The other line blocks remain, together with the spokes on the eleven points different from u,x. Their unpaid points automatically meet the missing line in at most two. The cap bound therefore gives 2·12+11−4=31 for the residual by using minimum covers in those unaffected blocks. Since τ(H)=35 the partial fan succeeds. This was also checked independently. Thus dropping all unselected spokes can lose the margin needed for this test.
