# Independent review of the selection lemma

**Verdict.** The weighted and unweighted fractional selection proofs pass ordinary mathematical review. Neither the two-layer conjecture nor the numerical integral packing inequality follows from the proof as written. No global novelty, external peer review or machine verification is claimed.

## Independence and scope

I froze the following analyses after reading the mathematical statement and before reading the campaign proof.

- statement-first-weighted.md, [historical version of review/Selection/statement-first-weighted.md](../../history/REVISIONS.md)
- statement-first-integral.md, [historical version of review/Selection/statement-first-integral.md](../../history/REVISIONS.md)

During my integral investigation the author separately mentioned considering tight four-vertex blocks. My finite test treats all small covers and all arbitrary triple families uniformly. I then read B/represent/selection.md, [historical version of B/represent/selection.md](../../history/REVISIONS.md). I did not perform a literature search.

## Proof audit

1. Every member assigned in a row c uses the resource c, accounting for w(c). The residual capacity on c is exactly w(c) and on an unbought resource e it is 2w(e). Residual use counts both partner pairs, including other purchases.
2. At a fixed threshold t in the author's normalization, deletion of the unique purchased side forces one partner price strictly above t. For two purchased sides c,d of a member, q(c)+q(d) is at most twice the third price. Two deleted sides therefore force the third price strictly above t. In an all-purchased member whose three sides are candidates for deletion, all prices are strictly above t, so deleting the whole member would require a red-blue cut crossing a triangle. This is impossible. The author's convention on equality y=t works exactly.
3. A positive q(c) gives integration range of length L=min(q(c),(q(c)+y(c))/2). The deletion integral is L/2 if L≤y(c) and L−y(c)/2 otherwise. Both expressions give q(c)/2 in their respective cases. Nonpositive q gives zero. Minimum weight of C bounds expected deletion weight by insertion weight without any uniform-cost assumption.
4. The separating functional exists because the set of partner loads is nonempty compact convex and the downward capacity set is closed convex. Its sign is forced by the unbounded downward directions. The rowwise minima are independent, giving exactly the needed inequality. Zero-cost supported rows are harmless because the simplex of mass zero is the singleton zero load. An unsupported zero-cost purchase may be discarded. The stated empty case holds on the supported domain.
5. My threshold is twice the author's threshold and differs only in the handling of a null set of equality times. The proofs are mathematically equivalent.

The introductory sentence speculating about a failed prescribed cover should be removed in the absence of an example. The weighted denominator and the scope of the fractional versus integral conclusions should stay explicit.

## What the labels add

Write p(T)=∑_c x(c,T)/2. Then p is a packing with capacities w, total w(C)/2, and for **every** D ⊆ C,

    ∑_{T meeting D} p(T) ≥ w(D)/2,

where meeting means containing at least one pair of D. This follows by counting the rows in D. Conversely, any packing p satisfying the subset inequalities supports such an allocation. Send demand w(c)/2 from each c to incident triples, each with a sink of capacity p(T). A finite flow cut of capacity below the sum of demands exists exactly if one of the subset inequalities fails. Double a full flow to obtain x. Excess packing mass can be discarded. This identifies the added simultaneous constraint precisely.

The numerical fractional bound supplies only the total. For example, on the four triples of a four-set let C consist of the two opposite pairs 12 and 34. Every pair misses two triples and C hits all, hence C is minimum. Packing a full unit on 123 attains |C|/2 and is even a maximum integral packing, yet gives zero mass to the row 34. The example distinguishes witnesses. It does not rule out deductions by transforming instances or selecting another packing. I make no claim that no other known theorem implies the lemma. In particular, plain pointwise packing optimality or the total bound alone does not furnish the displayed simultaneous inequalities.

The factor two in the weighted result cannot be lowered uniformly. Consider a cone with apex v over all edges of a complete graph on n other vertices. A minimum cover is any n−1 spokes through v. Indeed, if k spokes are omitted then all k(k−1)/2 leaf pairs among their endpoints must be bought, giving at least n−k+k(k−1)/2≥n−1 purchases. Every assigned triple uses two spokes, so with n spokes some spoke has load at least 2(n−1)/n, tending to two. The cone is a family of triples and need not equal all graph triangles on its shadow.

## Integral tests and boundaries

See statement-first-integral.md, search.cpp, search.py, and atlas7.log for the direct search up to seven underlying vertices and one necessary constraint on singleton private choices. One proper coloring of the conflict graph yields two packings, so a universal positive answer would imply the ordinary integral bound. Resource load at most two alone does not imply such a coloring. The three triples 123,124,134 have pair loads at most two but form a three-cycle of conflicts. This merely distinguishes conditions on a given selection and is not a counterexample with a prescribed minimum cover.
