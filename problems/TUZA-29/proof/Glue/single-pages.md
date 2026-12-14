# Exactly one page per port

A conditional search criterion for the three-port construction in [ports.md](ports.md). This is an ordinary argument for families of triples. For graphs one must additionally check that the proposed additions introduce exactly the prescribed rows.

Let R be a tight family of rank r≥2 satisfying the inequality on pair deletions. Take three triples Xᵢ on distinct ports pᵢ not supported in R, each using two supported pairs Aᵢ. The Aᵢ are pairwise disjoint. Thus the triples are compatible, meaning no shared pair. Adjoin these three triples to form J. Write n=r−2 and W=R−A₁−A₂−A₃.

The signature at r is equivalent to all of the following.

1. For one or two groups I, deleting the union of their Aᵢ from R leaves rank r−|I|.
2. W has rank n.
3. No minimum R cover meets all three Aᵢ.

Indeed in a proper restriction of a piece with the signature, appending the |I| chosen rows gives the stated rank cap. Buying their legs and applying the hereditary bound gives the reverse inequality. A full maximum must use all three new rows, giving the W rank by deleting them and by the two-group cap. An optimum R cover hitting all three Aᵢ would already cover J.

Conversely the stated rank losses give exact rank in all restrictions, since one can classify packings by the subset of new rows used. The residual after deleting one or two full groups is tight by restoration and heredity. Thus there is a minimum R cover buying the legs of any two chosen groups, covering any proper restriction at cost 2r. One extra purchase completes a full cover, and the third condition makes the extra unit necessary.

## All partial leg costs

For any subset S of the six legs let R[S] retain the legs of S and delete the remaining marked legs, keeping all other resources of R. If S contains an entire group, then

    τ(R[S]) = 2n−2+|S|.

For the lower bound restore deleted legs to R. If S is a union of nonempty full groups, equality follows from tightness after deleting the other groups (or from R itself). Otherwise start with just the full groups in S and add one purchase per extra leg.

If S is nonempty with at most one leg per group, then

    τ(R[S]) = 2n−1+|S|.

In this case restoring all missing legs hits every Xᵢ and must pay at least τ(J)=2r+1. For a singleton S, containment in its full group gives the matching upper bound 2n. For larger S add one purchase per further leg. In particular 2n−1 ≤ τ(W) ≤ 2n by deleting one leg from the singleton or by heredity.

All twelve ways of selecting two legs from different groups therefore give cost 2n+1. Their rank is exactly n+1 by heredity and the cap from deleting the third full group. Each selected leg is compulsory, because retaining only the other leg gives rank n by the singleton cost and the full-group cap. Conversely retaining both legs in the **same** group always has rank n and cost 2n. Neither leg belongs to any optimum there, because deleting just that leg leaves cost 2n.

## A warning about the individual crossed tests

For arbitrary families a disjoint compulsory pair at defect one by itself is easy. On five distinct points take

    abc, abz, acz, abw, bcw.

The marks az,bw are disjoint. Deleting either leaves three faces of a tetrahedron, of rank one and cost two. The last four rows can only contribute two packing members since each hits a mark, and abc conflicts with all four. For instance acz,abw pack. The three pairs of abc cover all rows. If one buys ab then acz,bcw remain pair-disjoint. Buying ac leaves abz,abw,bcw with no common pair, and buying bc leaves abz,acz,abw with no common pair. Hence the cost is three. Both marks are compulsory, yet deletion of both leaves just abc, with slack one. Closing the graph shadow adds bcz,acw, so this is not a graph example.

## Descent of the tight obstructions

Call a marked leg p inactive if R[{p}]=W. Here W and the singleton restrictions exclude all synthetic Xᵢ. In particular an inactive leg implies that W is tight. If p is inactive and t is a leg from a different group, R[{p,t}] has a row containing both. Without it R[{p,t}] would equal R[{t}], contradicting their unequal costs. This joint row is unique since two distinct pairs determine at most one triple. Its third pair lies outside the six marked legs.

Not all six legs can be inactive. Otherwise they are pairwise incident, since legs within a group also meet. Thus they form a star with center o and six distinct leaves. Every two legs in different groups give the corresponding row through o, and there are no other new rows of R over W. Within a group the only possible joint row is the synthetic Xᵢ itself, absent from R. Therefore J consists exactly of W plus the cone over the complete graph on the six leaves.

Choose two groups and a perfect matching across their two pairs of leaves. Its two rims must block the maximum packings of W. Otherwise append the two corresponding cone rows to a W maximum in the restriction of R retaining only the two groups, of rank n+1, a contradiction. Since W is tight and hereditary, both rims can be purchased in a minimum W cover by deleting them and restoring them. Pick one purchased rim and buy the four spokes to leaves other than its endpoints. These cover the whole cone, giving cost at most 2n+4, whereas J costs 2n+5. Thus at least one singleton really adds a row.

Suppose W is tight. For every row added by a singleton p, its two other sides block W maxima since even with p available the rank remains n. These sides meet at the row's tip and their far endpoints form p, absent in W. Therefore W itself contains an open wedge blocking pair. No decomposition of W into blocks with complete pair shadows and individual pair avoidance is possible. Indeed distinct blocks can avoid the two legs independently and no block can contain both.

For every i the full-group restriction Kᵢ=R[Aᵢ] is a noncanonical tight family at rank n. To see this, suppose it decomposed into allowed blocks of the [canonical lift](../../B/canonical-lift.md). Every supported pair would be individually eligible in some minimum cover. But the two legs in Aᵢ are both ineligible by the partial cost calculation. Thus neither is supported in Kᵢ and Kᵢ=W, a canonical tight family already excluded. In particular n cannot be one. A rank-one family of cost two lies on four points and contains at least three faces. Given two rows sharing uv, a third row not using uv must use their two tips and one of u,v. Every other row meeting all three in pairs lies on the same four points.

## Two inactive legs from different groups

Assume p and t are both inactive and come from different groups, with other legs p′ and t′ respectively. Write c for the closing pair of the unique row on p,t. There is no optimum W cover containing c, since R[{p,t}] consists exactly of W plus that one row and has larger cost. Thus W−c remains tight of rank n.

Put F=R[{p′,t′}]. Its rank is n+1 and cost 2n+1. Both p′ and t′ are compulsory. So is c, since otherwise the joint row on p,t could be appended inside the two-full-group restriction of R, which still has rank n+1. Moreover p′,t′,c are not cofacial. For the geometry write p=oa and t=ob so c=ab. The other leg p′ meets p by construction and t by inactivity of t, so p′ is incident with o or equals ab. The latter is impossible since c is outside the six marked legs. The same holds for t′. Thus p′,t′ meet at o while c is disjoint from both.

Consequently F gives a smaller nontriangular three-port signature at n, with ports p′,t′,c and residual W−c. Its proper restrictions have rank and cost fixed by the residual and by heredity after deleting any compulsory mark. In particular p′ and t′ cannot have a joint row in F. Such a row could be appended to a maximum of W−c avoiding its third side, contradicting compulsion of c. Hence p′ and t′ are both active, or their joint row would be forced by the cost test above.

This smaller signature does not necessarily have one page per port, and its marked endpoints need not induce only the ports. In particular this is not an iteration or an automatic Fano realization. The argument does not rule out the case with all singleton labels active.

## A smaller assembly test on four labels

Independently, consider a piece F with four ports 1,2,3,4 which are either pairwise vertex-disjoint or spokes at one center. Suppose the port-free baseline has rank b and cost 2b. Specify two complementary pairs of labels, say 12 and 34. Assume:

* With only 12 or only 34 available the cost is at least 2b+1.
* With no full specified pair available the rank is at most b.
* With all ports available the rank is at most b+1.

Use three copies on the same four labels, one copy per perfect matching of the four labels. Require the same induced-shadow condition as in [ports.md](ports.md), so no unmarked resource is shared. This works for graph triangles under the induced graph condition there, since the global marked edges are again just a matching or star. The union has rank at most 3b+1. Two copies contributing above baseline would each consume one of their specified pairs, and such pairs from different perfect matchings must meet. Every cover costs at least 6b+3. Each copy needs at least 2b private purchases. If zero or one label is bought then every copy has an intact specified pair left and needs one more. With two labels bought, some copy still has that intact pair. Three label purchases suffice for the lower bound directly. Thus this test would also give a strict counterexample. No piece meeting the test has been found.

## Component constraint for the six marked legs

Assume W is tight and no R row contains two marked legs. The latter holds for a graph with clean disjoint terminal edges in the sense of [ports.md](ports.md). In such a graph each tip lies outside all marked endpoints. Two legs of different groups can meet only at a common tip and the edge closing them would join endpoints of different ports, forbidden by cleanliness. Two legs of the same group have the missing port as closing pair.

Decompose W into components by shared pairs. They are tight by heredity and additivity, and every single pair is individually avoidable in each one. Every row added on one marked leg attaches through both its other sides to one component. Otherwise choose component maxima avoiding those two sides and append the row, contradicting the singleton rank n.

Take the graph on the six legs joining legs of different groups, the complete tripartite graph with two vertices in each part. For each of its twelve edges, there is a W component in which using these two labels with the rows attached there yields a rank gain. Indeed a maximum in the two-label restriction has size n+1, and each packed row belongs to a component or is attached to one. Neither label alone can give a gain. Color each edge by one gaining component. No perfect matching can use three distinct colors, since those component gains would combine into rank n+3 inside R.

In fact one color must touch at least five different legs. There are eight perfect matchings, with each using one edge between each pair of groups. If every color touched at most four vertices, each edge of that color could pair with at most one disjoint edge of its color. Each such pair could account for at most one perfect matching in which a color repeats. At most six such pairs exist among twelve edges, insufficient for eight matchings. This forces broad overlap of the attachments but leaves open even the possibility of one common component. It does not imply the four-label assembly test.
