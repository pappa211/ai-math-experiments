# Two compulsory pairs at slack one

Ordinary proof. A pair is compulsory if every maximum packing uses it. Let Q have τ=2ν−1 and two distinct compulsory pairs e,f. Suppose that deleting all members through e leaves a family R satisfying τ≤2ν and, if tight, decomposing as an allowed block union. Then Q is an allowed block union plus a single component of one of the following forms, with pair-disjoint shadows.

1. A single triple.
2. A cone with an even number of leaves, at least four.
3. The two open cones on four points sharing a member and with different apices, as in classification.md with both tip sets singletons, neither optional face included.

In particular disjoint compulsory pairs force the third form and a nonextendable member.

Write m=ν(Q). Since e is compulsory, R has rank m−1 and cost 2m−2 by restoring e and the assumed inequality. Use the block facts proved in classification.md. Write e=ab, and call each abx a page. No R block contains both a and b. A page has at most one leg in each block. An R maximum avoiding its legs always exists, so each page occurs in a Q maximum.

If f is outside R, every page must contain f, permitting only one page. Its legs are unsupported in R since otherwise a block optimum could pay a leg and R optima would cover Q. This gives the singleton.

Suppose f belongs to an R block B. Every page has exactly one leg in B which is either f itself or conflicts with f, meaning that no B maximum avoids both. Otherwise choose a maximum of each block avoiding all page legs and f and append the page. Thus B contains one endpoint of e, say a. The resulting list of legs through a cannot be bought within a B optimum. Nor can any proper sublist fail to fit together with an outside leg of another page if the combination would hit all pages.

On a complete four-set only a pair and its opposite conflict, so at most one of those is incident with a. On a five-point block the conflicting pairs through a, including equality, number at most two. Indeed a pair disjoint from f can be avoided with f by centering at the fifth point, the two avoidances excluding just one of the three perfect matchings and omissions at most one more. If f is incident to a, at most one additional incident conflict occurs by the omission rule. In either block the list is affordable.

If B is a cone with at least five leaves, its only distinct conflicts are between spokes. For a rim together with a spoke, expose the spoke leaf and avoid any remaining prohibited rim in the matching of the other leaves. For two rims, expose one endpoint of the first and likewise avoid the second. Thus the only unaffordable case has a the apex, f a spoke and every leaf an actual page tip. The same conclusion holds in a three-leaf cone at its apex. For a fixed rim in that cone, only the opposite spoke conflicts with it. In the full-leaf case every opposite leg bx is unsupported, or else pay for one such bx elsewhere and all remaining spokes within B. Therefore the component is precisely the enlargement of the cone at a by leaf b.

It remains to take a as a leaf of a three-leaf cone centered at o with other leaves p,q. No incident conflict occurs between two legs through a since one can expose a. For f a rim, f and its opposite spoke again supply at most one leg through a. For f a spoke not incident with a, say op, the only possible page legs are oa and aq. Both must occur since one would be affordable. Neither other leg bo,bq can be supported elsewhere, as buying it and the other page's B leg would suffice. The component has the original three faces at o and the two pages abo,abq, exactly the two open cones sharing aoq.

In the singleton all three pairs are compulsory. In the even-leaf cone all spokes are compulsory and no rim is, by perfect matchings. In the two open cones, the apex-to-extra-leaf pairs of the two cones are compulsory, disjoint, and the common member is nonextendable by the packing count in classification.md. That completes the claim.

This argument uses the local block facts only. It gives no global bound on the number of blocker pairs consisting of two individually avoidable resources.
