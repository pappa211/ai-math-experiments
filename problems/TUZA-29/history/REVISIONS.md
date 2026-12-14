# Earlier versions and their corrections

The quotations below are superseded mathematical passages from earlier stages of the same campaign. Each heading links to the corresponding text at the pause. A quotation records a stage of the argument, including errors. The [status guide](../SCOPE.md) governs interpretation.

## [Compulsory double load](../B/forest/target.md)

> a(R)=t−1. Then H−A and H−B must be tight. Indeed every t-forest avoiding A must have load two at B and conversely, which would leave at most t−2 after deleting both.

Invalid inference. An optimum after deleting a side need not be the restriction of any earlier optimum. In the first case either intermediate rank can be t−1 or t.

## [Common tips and a mixed path](../C/statement.md)

> The proposed strengthening allowing pairs with c_i c_j a packed spoke is under investigation. A two-step path with one free and one packed center edge can have the free edge in a private page of the third owner. It is not legitimate to count that page and both cross triangles simultaneously in that case. No all-type-one theorem is claimed at this point.

The warning about simultaneous counting is valid. In [C2](../C/C2-proof.md) the outgoing orientation of the packed spoke prevents that conflict. The earlier “no theorem” statement described the stage before that argument.

## [Cap estimate](../proof/AverageFan/graph.md)

> For completeness these graphs satisfy Tuza. Choose a maximal matching of base pairs subject to at most one selected pair per block. At most n/2=82N blocks have been used. If the unmatched points meet each class of a forbidden triple in at least εN points, the first subset property gives an unused block with an available pair, impossible. As in the cap argument, the heavy classes of unmatched points are thus in at most two groups or in a single U. Either way there are at most 8 heavy classes, so at most 8N+LεN<12N unmatched points. The corresponding apex triangles, together with one non-apex triangle per block avoiding any marked pair, give at least b+(n−12N)/2=τ(G)/2 triangles.

Superseded count. The revised argument shows directly that the unmatched set meets each block in at most two points and has size at most 6N. Use that estimate and the [review](../review/FullLink/review.md).

## [Unpaid sides](../proof/ClosedExtension/fan.md)

> A partition of the latter type exists. Supplement the omissions if necessary to two triples zab and zcd with common point z. Place z, one of a,b and one of c,d in L and take the remaining two points for D. Each of these four choices works. Every individual side is left unpaid by at least one choice, except possibly ab or cd which in fact are always unpaid in these four choices. Thus the assertion holds for each side. The same individual nonpayment is clear on cones.

Clarification. The two named pairs are always unpaid in those four choices. The exclusion in the original wording is unnecessary.

## [Why the last page misses d](../proof/PurchaseGap/cycle.md)

> In the second line T_2 uses I_2,I_3,H_2. The three U triangles use distinct previously unused spokes and their free sides a_j c_j are distinct because no c_j is a cycle center. The last triangle is the page of H_2. It misses d by nonadjacency to a_2 of that vertex, and neither r_2 nor c_3 is any cycle center. Hence neither of its free edges can coincide with one of the three free sides a_j c_j. The only previously used edge of H_2 is its spoke a_2 a_3. This verifies the packing gain and rules out the last case.

The explanation needed the additional fact that c₃ differs from d because c₃ is a center with chosen tip d. The replacement includes it.

## Reading the historical audits

Where an audit quotes a SHA-256 value, it identifies the corresponding public scientific file. In places where the review concerned a different draft or where a command example or local context changed, a version link replaces the old digest. These are historical judgements, with the qualifications recorded in the audits. The [source map](../../TUZA-29-SOURCE_MANIFEST.json) gives the hashes of this edition.

* The [chain audit](../review/Chain/audit.md) covers an earlier version and a recheck of the [surviving chain](../proof/MixedLower/chain.md). The first version could not be identified byte for byte.
* The [selection review](../review/Selection/review.md) concerns an earlier draft of [selection](../B/represent/selection.md). The initial bytes could not be recovered. Read its objection alongside the surviving argument and the later [formal expected-load statement](../Research/Representative.lean).
* The initial version of the [plane example](../proof/Topology/plane.md) was identified by omitting the later partial-deletion discussion. Distinguish those stages when reading the review.
* The [formal overview](../Research.lean) grew from an import scaffold. The [six](../checks/replay-55b99e5.log), [eight](../checks/replay-4f74838.log) and [sixteen](../checks/replay-9467023.log) module reports document the successive formal scopes. Only the final unit was rebuilt here.
