# Two packings representing a minimum cover

Proposed sufficient conjecture. In a finite family of triples with pairs as resources, choose a minimum pair cover C. Can each c in C be assigned a member T(c) using c, and one of two layers, so members in the same layer have disjoint side sets? Multiplicities across the two layers are allowed, within a layer each chosen member represents exactly one purchase. Even existence for some minimum C would imply the ordinary inequality since one layer has size at least |C|/2. This is a stronger requirement than either covering C by the union of two packing supports or the original numerical inequality.

## Fractional version

For each c in C there are nonnegative real weights on the members using c, adding to one. They can be chosen so that the total weight using any fixed resource as a side is at most two. Distinct appearances through different c count separately. This version allows splitting a purchase among several representatives and does not impose two independent layers.

Proof. Let U be all unpurchased resources in the shadow. The label c already accounts for one unit of load on itself. Thus assign one unit per label to pairs of other resources in a member with that label, using capacity one in C and two in U. Give every pair resource e a nonnegative real price y(e). Write

    a(c) = min_{T containing c} Σ_{e a side of T other than c} y(e),
    q(c) = a(c) − y(c).

All minima exist because a redundant purchase could be dropped. We prove

    Σ_{c in C} max(0,q(c)) ≤ 2 Σ_{e in U} y(e).               (1)

For t>0 take S={c: q(c)>t and a(c)>2t}. Delete from C every label in S of price at most t. Among the other labels in S delete precisely those crossing a cut of the ground vertices. Buy all U pairs with price strictly over t. This covers every member, for the following reasons.

* For a member with one bought side c which is deleted, its other two prices sum to at least a(c)>2t.
* With two bought sides c,d both deleted, adding the inequalities q(c)>t and q(d)>t shows the third price exceeds t.
* With three bought sides c,d,e in S, addition for c and d shows y(e)>t, and likewise for the others. Thus all three could be deleted only if all crossed the cut, which no triangle does.

For a uniform random two-coloring of the ground vertices the expected number deleted is bounded by the number bought, by optimality of C. Integrate this inequality over positive t. Each bought U resource contributes its price. Each c with q(c)>0 belongs to S for t less than min(q(c),(q(c)+y(c))/2). Its deletion probability is one half for t below y(c) and one above. Its resulting integral is q(c)/2, both when q(c)≤y(c) and when q(c)>y(c). This proves (1).

Consequently Σ a(c) ≤ Σ_{c in C} y(c)+2Σ_{e in U} y(e). For completeness the attainable partner loads form the compact convex sum of the per-label convex hulls of the allowed incidence vectors. If that sum fails to contain any vector coordinatewise below the capacity vector, separating it from the capacity vector minus the nonnegative orthant gives a strictly separating functional with nonnegative coordinates y. Its minimum over the sum would exceed the price of capacities, contradicting the inequality. Thus the fractional selection exists.

The proof works more generally with a nonnegative cost w(e) on each pair, a minimum w-cost cover C restricted to supported pairs, demand w(c), and capacity 2w(e) including assigned labels themselves. Use weighted deletion costs and integrate to obtain Σ w(c) max(0,q(c)) ≤ 2Σ w(e)y(e) over U on the right. For an empty family take C empty. If an optimal cover includes unsupported zero-cost pairs, discard them.

## Limits

Halving the total chosen loads gives an ordinary fractional packing of size |C|/2, with additional labels specifying which purchased resource generated each portion. At integral demand the desired next step is a simultaneous integral assignment with a bipartite conflict graph. A bound of two on resource loads alone does not exclude odd conflict cycles, even for three faces of a four-set. No rounding theorem has been assumed.
