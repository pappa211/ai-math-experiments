# Blind statement-first audit

Only the triple generators, definitions and assertions received from the parent were used for this design. No proposed proof or certificate has been consulted.

Generate H from 012 014 017 019 024 025 036 049 by translations of the first nine points fixing 9. Expect 66 triples because 036 has period three, with pair multiplicities 5,5,4,4,4 on the five distance classes. The ten-point incidence bound gives 3ν ≤ 10 floor(9/2) = 40. In any packing of 13 the six unused pairs have positive odd degrees, so their graph consists of a 3-star and a disjoint matching of size three. Enumerate all 10·84·15 = 12600 such graphs and extend by exact cover, always choosing a residual pair of minimum available multiplicity. This produces the full packing list.

For τ compute the basis of deletion sets certifying a 17-cover. A pair set C certifies every D containing the residue H minus the triples touching C. Use branching on a triple, choosing one of three covering pairs or charging it to the residue. Small residue sets may suffice for pruning. Test 19-cover nonexistence and every single deletion separately by pure covering recursion with packing and multiplicity bounds.

Finally every D reducing ν to ≤12 must hit the packing list. Branch over deletions in an unhit packing or a high-frequency member, pruning D when some 17-cover works. For exactness find a D by this search or explicit low-complexity cases, hence check 13-packing absence and 16-cover absence. Implementation can adapt if the packing list is large. A family of selected triangles need not be the full triangle set of its pair graph. The implication for ordinary graph Tuza must respect that distinction.
