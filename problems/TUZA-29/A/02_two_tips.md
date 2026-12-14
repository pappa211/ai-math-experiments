# A. Multiple tip pairs, disjoint compulsory edges, and localization

This note studies ordinary Tuza. All graphs are finite and simple. An edge is compulsory for packing when every maximum edge-disjoint triangle packing uses it. A pair of edges blocks if deleting both lowers the packing number. An edge set is jointly eligible for a cover when some minimum triangle edge cover includes the entire set. The defect is 2ν−τ. A hereditary graph in this note satisfies ordinary Tuza on every edge-subgraph, including itself.

## 1. Why several common-terminal pairs alone are no weaker

If the incident-edge assertion in 01 fails on a tight hereditary graph H at marks ap,bp with ab absent, glue any number of independent copies of H at a,b alone, keeping every other vertex distinct. No triangle can use vertices private to two copies. The edge sets are disjoint since ab is absent. Thus both ν and τ add on every edge-subgraph. The graph remains hereditary and tight. Every maximum restricts to a maximum on every copy and so meets every copied pair. This construction works for arbitrarily many blockers with the same two terminals. Proving their universal exclusion for even one fixed multiplicity ≥ 2 would imply the original single-pair assertion. Requiring the pairs to be incompatible for covers prevents this simple example, since each individual blocking pair in a tight hereditary graph can be purchased together by a minimum cover.

## 2. The complete calculation on two pairs

Let H be tight hereditary of rank k with ab absent, and suppose the two pairs P = {ap,bp}, Q = {aq,bq} both block. Here p and q are distinct common neighbors of a and b. No hypothesis on pq is imposed. Write R = H−(P∪Q). Each one-edge deletion preserves rank since the cover drops by at most one. Deleting either pair gives τ = 2k−2 and ν = k−1, by the blocking hypothesis and the cost of restoring both edges.

For x∈P, y∈Q, write x′, y′ for their mates. K = R+x+y = H−x′−y′ has exactly the following possibilities.

| ν(K) | τ(K) | Consequence |
| --- | --- | --- |
| k−1 | 2k−2 | The omitted pair blocks and is jointly eligible. |
| k | 2k−2 | The omitted pair is jointly eligible and x,y are compulsory in K. |
| k | 2k−1 | The omitted pair is ineligible together and x,y are compulsory in K. |

Indeed K is missing two edges, so τ(K) ≥ 2k−2. Also K−x ⊆ H−P, so τ(K−x) ≤ 2k−2. Thus τ(K) ≤ 2k−1. The same packing bound k−1 when x or y is dropped proves the compulsory assertions. Joint eligibility follows exactly when the two-edge restoration gives 2k. The first row also makes x and y′ compulsory in the defect-one graph H−x′. The reason is that deleting x lowers rank there, and deleting y′ gives K. The symmetric conclusion applies in H−y′. The distinction between y and y′ matters.

Suppose **no minimum H cover hits both P and Q**. Only the third row can then occur. For every z among the four spokes, R+z is tight of rank k−1. In fact choose the other pair, say Q for z∈P. Every minimum H−Q cover avoids both edges of P since buying Q would otherwise solve the joint requirement. Deleting a single edge of P therefore preserves the cover number, as a decrease would make that edge eligible. This proves the claim. It also gives

    ν(R)=k−1,       τ(R)∈{2k−3, 2k−2}.

Every page of z whose other two edges are in R has its legs blocking every maximum of R, because adjoining z does not increase rank. When τ(R)=2k−2 this gives a smaller tight incident failure as soon as one such page exists. When τ(R)=2k−3 every minimum R cover leaves an unpaid page on **each** z, by the same single-addition identities. Nevertheless both spokes at one tip can be added at a total cost of one and neither added spoke appears in any minimum cover after adding both. These statements concern covers of the respective physical graphs.

## 3. Consequences for every ordinary strict minimum

Let G be edge-minimal with τ>2ν, put k=ν(G), and take any edge ab. The one-edge sandwich gives τ(G)=2k+1 and H=G−ab tight hereditary of rank k. Every common neighbor p supplies a blocking pair P, because a maximum H packing avoiding P would extend by abp. Every edge has at least two tips. A one-tip edge would be avoidable together with the other two sides of its unique triangle, since dropping two edges of G preserves k by the cover lower bound 2k−1. A zero-tip edge could be discarded preserving τ. No minimum H cover hits all the pairs since that would pay all of G at cost 2k.

The following alternative holds simultaneously across the graph.

* Some proper edge-subgraph J has defect one and two **vertex-disjoint** compulsory edges.
* For every diamond abp,abq, some maximum G packing avoids the star {ab,ap,aq}, and some minimum G cover contains the path {ap,ab,bq}. Here the packing and cover may be chosen separately and may vary with the ordered diamond. In this branch every edge of G has at least three tips.

To prove this assume the first branch fails. H−ap has defect one and bp is compulsory. Since aq is vertex-disjoint from bp, some maximum there omits aq. This proves the star assertion. For the path take K=H−ap−bq. In the third row of the table its compulsory edges bp,aq are vertex-disjoint. The remaining two rows give τ(K)=2k−2, so an optimum plus the three edges ap,ab,bq gives a minimum cover of G. If ab had just two tips the displayed path cover with ab returned would still cover G and save one edge. This proves the alternative. If pq is absent and one rules out even noncofacial compulsory pairs in defect-one subgraphs, the table also forces every one of the four mixed choices into its second row.

## 4. A more specific physical obstruction at codegree two

If ab has only p,q as tips, the incompatible-cover hypothesis of §2 holds. Choose x=ap and y=bq. In K=R+x+y every maximum contains owner triangles U and V for x and y. Their tips r,s are outside {a,b,p,q}, since ab, bp, aq are absent. Also r ≠ s, since a common tip would be a third tip at ab in G. Hence U,V are vertex-disjoint. Deleting U,V from a maximum gives a packing W of R of size k−2 = ν(R)−1. It is maximal in R. A triangle of R missing W would have to meet both U and V in edges, since otherwise it could replace just one or enlarge the maximum, contradicting compulsory usage of removed edges or optimality. A triangle cannot meet two vertex-disjoint triangles in edges.

In fact W has a strong constraint on every augmentation. Compare any maximum N of R with the maximum W∪{U,V} of K by the bipartite edge-intersection graph. Every component has at least as many K members as R members, by the possibility of switching just that component. The total excess is one. Both U and V lie in the unique component with positive excess, since a balanced component containing either could be switched, avoiding a compulsory edge. They have no common neighbor there. In particular N supplies a genuine alternating connection, involving at least two of its members, between two disjoint physical ends. This statement has no implication that a different choice of restored pages extends N.

One can sharpen the comparison independently of maximum N's choice. Remove either U or V from the K side. The remaining bipartite graph has a perfect matching, since a right subset meeting too few surviving left triangles could replace those neighbors in W plus the retained owner. The result would have size at least k while omitting a compulsory edge, impossible. Thus the two matchings have a symmetric-difference path connecting U and V via alternating links. No bound on its length is claimed.

## 5. Relation to the earlier campaign and limits

The one-edge and triangle deletion identities, single-support assertion for G−ab, no-isolate relation on tips from simultaneous avoidance after one pair is removed, and ineligibility of the opposite pair at codegree two occur in TUZA-28 in the tight edge deletion and wedge descent arguments. The purpose here is to track mixed survivors, compulsory disjoint edges and actual owner geometry. No classification of defect-one graphs is assumed. Gluing is a conditional obstruction to weakening a universal assertion. Neither branch of §3 has been eliminated.
