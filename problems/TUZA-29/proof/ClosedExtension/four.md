# Non-strict restoration with full four-point blocks

Private candidate proof, 14 December 2026. Unreviewed. An elementary finite table is used in the middle. This is not a route to the full conjecture without a further reduction.

## Statement

Let x aᵢ bᵢ be p>0 members in a common maximum of a family H of triples, with eᵢ={aᵢ,bᵢ} pairwise disjoint. Write R for the residual avoiding all these members' sides. Suppose x is absent in R and R is a pair-shadow-disjoint union of odd cones with at least five leaves, allowed five-sets, and **complete** four-sets. Then

    τ(H) ≤ τ(R) + 2p.

The gain over the first part of fan.md is allowance for complete four-sets in R. One loses all claims of strict saving and of equality structure. Three-face four-sets in R are not allowed. No criticality is assumed.

Pay the same listed optima as in fan.md on the cones and five-sets and call the surviving members outside R the preliminary family. These are x-edges xuv and pages aᵢ bᵢ t, including the original fan among the x-edges. A point in a matched pair is matched, and its other endpoint is called its mate. An old block means a component of R. It contains at most one endpoint of each matched pair. A four-block means an old complete four-set.

For each four-block, we will choose a perfect matching of its six sides and buy those two sides. The final family is what remains of the preliminary family. Both families retain the fan. We use the following tests, all justified by exchanging members in the given maximum, freely changing the packing within each old block. In a four-block a set of marks is avoidable by some maximum if all the marks have a common point, by taking the face omitting it. The empty set also works.

## Local tests for preliminary members

1. An x-edge from an endpoint of i to an unmatched point t forces every page of i to have tip t. Otherwise add both that x-edge and a different page in place of the fan member. The marks seen by one old block are at most two and are incident if two, so apply fan.md and the four-block rule.

2. Take an x-edge xγη with γ belonging to i and η to j for distinct matched indices. If j has a page with tip outside i, every i-page tip in eⱼ equals η. Otherwise the two pages and the x-edge augment on i,j. For clarity, every old block sees at most one leg per page. A block seeing the x-edge mark γη and any page leg sees incident marks. A block seeing a leg from each page must see incident marks in this test, since one tip is in eⱼ and the block cannot contain both endpoints of eⱼ. No block sees all three, as it could not contain η and the other endpoint of eⱼ.

3. In the same setting, suppose i has a page with tip t outside eⱼ and j has a page with tip s outside eᵢ.
   * If t=s there must be a four-block containing γ,η,t.
   * If t≠s there must be a four-block with one endpoint a of i, one endpoint b of j, and t,s. Thus the legs at,bs are opposite sides.

   Indeed the two pages and x-edge otherwise augment. A block with three marks sees the sides γt,ηs,γη, a path on four points or a triangle. In a five-set an unpaid triangle is impossible and a path is avoidable. In a large cone any three unpaid marks can be avoided. In a four-block the only failures are the triangle when t=s, or opposite page marks when t≠s. The four-block in either case is unique whenever specified, by uniqueness of a block on any one pair. In the distinct-tip case a second x-edge between the two indices using both other matched endpoints is impossible. Otherwise surrender the one four-block of the obstruction and both prescribed fan members, and add the two pages and the two x-edges. Every other block sees at most one x-edge and at most one page mark, as two page marks would require t,s together. When both occur they are incident.

In the final family the equal-tip case of test 3 is impossible since unpaid four-block sides form a four-cycle. Call an x-edge as in the distinct-tip case an exception, with its specified four-block and pair of page witnesses. The aim of the next steps is to arrange that every final exception can be assigned to one of its two matched indices so that all edges assigned to that index use the **same** endpoint.

## Local directed cycles

In a four-block label the points a,b,c,d. An arc a→c means that a is matched and the preliminary family contains the page on its matched pair with tip c. For matched points use capitals for their mates. Consider arcs

    a→c, c→b, b→d, d→a

in the presence of preliminary x-edges with endpoint pairs AB and either CD or Cd. These are all matched points. We claim that another four-block must consist of the four endpoints of the two x-edges. On that other block prescribe purchase of the two x-edge pairs.

To see existence, surrender the four fan members and the block abcd and add the four pages and the two x-edges. The pages and x-edges are compatible. Any other block sees at most one of Ac,Cb,Bd,Da as these use distinct lowercase points. If it sees one x-edge and a page mark they must be incident, since containing a point and its mate is impossible. With both x-edge marks, the only possible additional mark is Bd in the case of AB and Cd. That gives a path, harmless in a five-set. Thus only another four-block seeing both x-edges can prevent augmentation.

The prescription is consistent. At least three points of the new block have mates in the original one, so any two possible original blocks would have at least two points in common, forcing them equal. The two possible different matchings of the same new block are also excluded. When all four points are capitals, each alternative pairing would join two mates of points linked by an arc in the displayed cycle, forbidden by test 2 using the other outgoing arc of the two points. When the new points are A,B,C,d, pairing A with C is forbidden by a→c and c→b. Pairing A with d is forbidden by d→a and a→c.

Further, there is no final exception witnessed by a block with this prescription.
* For ABCD the only possible arcs in the new block use AB or CD. For instance a page on the pair of a with tip C, compared against b→d using the x-edge on AB, would require a four-block containing C,d and one of a,A. Both choices are impossible by the unique block already containing ad or AC. A page with tip D fails since D,d are mates. Cyclic permutation proves the other cases. All remaining arcs are paid.
* For ABCd, an unpaid opposite obstruction would require either AC and Bd, or Ad and BC. Neither direction of BC can occur. The page B→C compared to a→c under AB involves two mates as distinct tips. The page C→B compared to d→a under Cd needs a block containing B,a and c or C, impossible by the already used pairs ac,BC. For the same mate reason C→A and d→B cannot occur. Thus any surviving obstruction here uses A→C and B→d, and requires an x-edge between the pairs of a,b. AB is bought and ab is excluded by test 3 since AB was present. For either Ab or aB use the same four-page exchange as above with the two x-edges on Ab or aB and on Cd. These two x-edge marks cannot be together in any other block since their lowercase points differ. Any co-occurring page mark is incident. This augments, ruling out these last possibilities.

The cases with the mixed lowercase point in other positions are obtained by naming the four-cycle appropriately.

## The local table

After making all the above prescriptions, omit the paid x-edges but keep the preliminary page lists for the tests here. In an unprescribed four-block label its points 0,1,2,3, their mates 4,5,6,7 in order when defined. Write Pᵢ for the set of local arc tips from i. Only x-edges between two indices i,j with opposite local arcs i→t, j→s are considered, so endpoints of unmatched labels never need dummy mates. The entire table has the following claim.

There is a perfect matching M on the four points, and one endpoint chosen in each matched pair, such that for every x-edge under consideration one of the following holds.

* Its own pair is purchased in M, or for each pair of opposite witness arcs their legs are purchased in M.
* At least one endpoint of the x-edge belongs to the four-block. The x-edge uses the chosen endpoint of an index i whose local list Pᵢ has at least two tips and whose arc to its partner in M is present.

The second option allows the chosen endpoint itself to be a mate outside the block. Assign such a surviving exception to the indicated index. We may disregard purchases elsewhere, as they can only remove witnesses and edges.

Here is a small exhaustive verification. The files four.py and fourpaths.py implement it, with run command from the campaign root

    python3 -B proof/ClosedExtension/fourpaths.py

The reported bad count is zero. The loop over the 4096 directed graphs on four points uses permutation symmetry, giving 218 templates and in total 832 maximal compatible sets of x-edges. No libraries beyond the standard Python library are needed. For reproducibility the following are all details of the enumeration.

* For each label pair i,j keep all x-edge types (each endpoint may be the local point or its mate) admitting two distinct opposite arc tips, subject to tests 2 and 3. A common tip requires both endpoints local or both external, because a local endpoint and the tip already determine the block. Two common tips require both endpoints local, since the other block with both mates and the two tips would contain an already used pair. This is possible(A).
* Declare two x-edges incompatible if they constitute the directed-cycle configuration above, since prescriptions already removed these edges. The helper iscycle(A,X) checks for the two-edge configuration up to rotating or reversing the naming. Alternatively declare them incompatible if the following exchange test succeeds.
* For two edges on four distinct endpoints let I be the set of touched matched indices. Try replacing their fan members by both x-edges and one local page at each of |I|−1 distinct indices in I. Alternatively surrender the block too and use |I| pages, one per index. Require no repeated side inside the block or among the outside marks. When retaining the block, its marks must have a common point. Outside marks need only be checked for a possible three-mark set or a disjoint pair in another old block. Such a set must have at most one point in the given block and contain no matched pair. If neither obstruction is possible the exchange succeeds, since remaining outside marks can always be avoided. This is augment(A,edges) with conflict(z). These tests need only detect sufficient cases of augmentation.
* Enumerate maximal sets of pairwise compatible x-edges by include/exclude recursion genmax. Testing the maximal sets suffices by monotonicity for fixed page lists. Try all 3 matchings and all 16 choices of endpoints. In the code a perfect matching is specified by the common bitwise exclusive-or of the labels of each pair, taking values 1,2,3. The two alternatives for one x-edge are encoded by survive and charged.

## Consistency between blocks

Discard assignments if the edge or the relevant opposite witnesses do not actually survive the purchases. Suppose that index i receives assignments from distinct blocks B and B'. Write the first block as

    B={a,b,t,s}

where a is an endpoint of i, b of j, their mates are A,B₁ respectively, and the pages on i with tip t and j with tip s survive in the final family. Write the first assigned x-edge as xγη, with γ on i and η on j. The preliminary i-pages include one further tip in {b,s}, whose leg at a is purchased by the local rule. Then η=b. Indeed if this additional tip is b use test 2. If it is s, test 3 for equal tips requires a block with γ,η,s. When η=B₁ this forces γ=A since as already determines B, and the local rule excludes both endpoints being external. In particular B₁ is not a preliminary i-tip, by test 2.

For any preliminary i-tip y outside B it follows that the four-block

    {A,B₁,y,s}

must exist. Apply test 3 to y and s. Neither a nor b can occur in this four-block because as and bs already belong to B. Thus at most one distinct preliminary i-tip is outside B.

There are two distinct preliminary i-tips in B'. If B' contains a then both are outside B, a contradiction. So B' contains A, exactly one tip y outside B, and one in B. The pair Ay forces B' to be the displayed block. Hence the shared point is s, which is a preliminary i-tip. Reversing the roles gives the analogous conclusion about the mate of the other matched index of B'.

If the other matched index in B' is j, then the first edge uses b and the second uses B₁. Both edges must use the respective internal i-endpoints a,A because the common preliminary tip s forces an old block containing their respective endpoints and s. This violates test 3 for disjoint x-edge pairs. If instead B' uses another index k, its endpoint in B' cannot be s since its mate lies in B by the reversed conclusion. It is not B₁ and must therefore be y. The two preliminary i-tips in B' cannot use B₁ and are consequently s,y. The final i-page for the B' obstruction cannot have tip y as that is the k-endpoint. Thus the final family has i-tip s and j-tip s alongside the first x-edge, contradicting the equal-tip prohibition there.

This proves consistency. In particular each charged index can use the one designated endpoint for all the final exceptions assigned to it.

## Paying for the final family

Use the active groups of fan.md on the final family. Inactive indices buy both spokes. Apart from exceptions, the earlier directed and mutual rules still apply by tests 1 and 2. An active single with at least two tips buys its base and, if required, its one designated spoke. A single with one tip has its four-set cover of size two including any designated spoke. A mutual pair uses the full five-set cover of size four including its at most two designated spokes. This is possible by putting the centre and those two endpoints in the triple of a two-plus-three partition. Thus all x-edges, including the exceptions, are paid, and the additional expenditure is at most 2p as claimed.

## Remaining limitations

This method needs three further steps before it could help settle the full problem. The first is accounting for old four-sets with just three faces. At their apex two incident marks already obstruct simultaneous avoidance. The second is finding a strict saving or deriving equality structure, since the table constrains which old optimum may be chosen. Finally a transfer would be needed even with both improvements. A smallest combined obstruction has no known guarantee that any nonempty fan in a maximum leaves a tight residual. The criterion in B/fan/criterion.md asks for precisely such a strong induction in a numerical form. In the strict graph minimum only the single-member residual is forced tight, and the canonical classification cannot be assumed for it in a proof of the weaker goal.

The script doublecharge.py is an exploratory partial enumeration predating the consistency argument. It is not used in the table or the proof.
