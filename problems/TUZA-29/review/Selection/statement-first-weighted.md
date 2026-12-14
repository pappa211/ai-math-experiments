# Independent statement-first reconstruction, weighted selection

I used the supplied statement only, before consulting campaign notes or another proof. This is an ordinary mathematical proof, without machine verification or priority claim.

Let H be a finite collection of triples, E their supported pairs, w positive on E, C any minimum-weight cover by pairs. For c in C, write H(c) for its incident triples. For T write P(T) for its three pairs. The requested selection exists.

## Separation

Reserve one unit of cost w(c) at each c for the entire row of its own selections. In the residual problem an allocation of mass x(c,T) uses that amount on both pairs in P(T) other than c, with capacity b(e) equal to w(e) on C and 2w(e) off C. For any prices y(e) ≥ 0 define

    d(c) = min over T in H(c) of the sum of y on P(T) other than c
    h(c) = d(c) - y(c).

The support assumption ensures each minimum exists. It suffices to prove

    sum over c in C of w(c) h(c) ≤ 2 sum over e outside C of w(e) y(e).       (1)

Indeed, attainable residual loads L form a compact convex set, the linear image of the product over c of simplices of mass w(c). Its sum K with the nonnegative orthant is closed and convex. If b lies outside K, a strict separating functional y gives y·b < inf over z in K of y·z. Such y is nonnegative by upward closure, and the infimum is exactly the sum of w(c)d(c) by separate minimization in each row. This contradicts (1). The empty family is immediate. One may also take the separating functional to be the displacement from b to the nearest point in K.

## Exchange

Fix t > 0 and red-blue color the underlying vertices. Put in all outside pairs e with y(e) > t/2. Remove from C just those pairs c with

    d(c) > t,  h(c) > t/2,  and either c is bichromatic or y(c) < t/2.

For c and c' of C in a common T with third pair e, we always have

    h(c) + h(c') ≤ 2 y(e),

by adding the two upper bounds from T. If T loses exactly its only C-pair, the other two prices sum to more than t, so one of them is inserted. If T loses both its two C-pairs, the displayed inequality forces the third price above t/2, again inserting it. If T loses all three C-pairs, applying the same inequality cyclically forces all three prices above t/2, so the removal rule requires that all three are bichromatic. This is impossible. Thus each exchange produces a cover, and the cost removed is bounded by the cost inserted.

Choose colors independently and fairly, average that bound and integrate in t from zero to infinity. Each inserted e contributes 2 w(e) y(e). For a fixed c with h(c) ≤ 0 the removal length is zero. Otherwise write d=d(c), y=y(c), h=d-y. A bichromatic c is removed for an interval of length min(d,2h), a monochromatic one for the portion also satisfying t>2y. For d≤2y those lengths are 2h and zero. For d>2y they are d and d-2y. The average is h in either case. As all sums and probability spaces are finite, this gives (1), even with max(h(c),0) in place of h(c).

## Boundaries

The probability argument uses a bipartition of the underlying vertices. The same proof applies whenever the three-pair members entirely inside C have a distribution on proper deletions of C in which each C-pair is deleted with probability 1/2, where proper means deleting no entire such member. The proof imposes no closure of H under the supported graph. Integrating covers yields a fractional allocation and offers no rounding into two integral layers. Summing the allocation rows and dividing by two yields a feasible fractional packing of value w(C)/2 with capacities w. This implication does not give an integral packing of that size.
