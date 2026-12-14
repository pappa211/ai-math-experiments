# Induced forest lifting conditional on the avoidable critical case

Ordinary argument, 14 December 2026. This is a reduction. The stated premises for avoidable families are open. No solution or formal verification is claimed.

## Objects and premises

For a finite set H of distinct three-point subsets, the resources of each member are its three pairs. Its shadow is the set of supported pairs, and τ is minimum cover cost in pairs. Two members are adjacent when they share a pair. Connectivity means connectivity by this adjacency. Let a(H) be the maximum number of members inducing a forest in this adjacency graph. A maximum forest means a forest of this order. A pair has load 0, 1, or 2 in a forest, since three members on it would induce a triangle.

Write H−e for the subfamily avoiding the pair e. Call a supported pair avoidable if a(H−e)=a(H), unavoidable otherwise. Call H tight if τ(H)=a(H), and critical if deleting any one member lowers τ. These are definitions for this note only. There is no equality assumption concerning packing number.

Consider the following two premises.

1. Every nonempty connected critical tight family D in which all supported pairs are avoidable has full shadow on its ground points.
2. For every nonempty connected tight family D in which all supported pairs are avoidable and the shadow is full, suppose X is a set of neighbors of a point u, and for all distinct x,y in X every maximum D forest avoiding ux uses uy twice. Then D has an optimum cover containing all ux for x in X.

In 2, criticality is not assumed. The following strictly scoped alternative suffices for 1 and 2 together, with the assumption made only on **critical** families.

* For every D as in 1, with n ground points, D has full shadow and τ(D)=floor((n−1)^2/4). Also, for any u,X as in 2 in this D, one has |X|≤ceil(n/2)−1.

We prove under either set of premises that every connected tight family has full shadow and each of its sides has load at most one in some maximum forest. This implies that adding any member using any missing pair to an arbitrary tight family increases a by one, the criterion P.

## Elementary facts

The order a and the cost τ are additive over connected components. Appending one member to a forest gives another forest if it contacts at most one member in each tree. In particular an attachment to one side with load at most one in each of different components is permitted. Distinct members share at most one side.

A cone on r≥2 leaves consists of all triples containing a common apex and two leaves. Its shadow is full. Its forest problem is that of selecting edges of the complete graph on the leaves with line graph a forest. These are precisely the linear forests, so its maximum order is r−1, attained by every Hamilton path. Its cost is r−1. Buying all but one apex spoke suffices, and if j spokes are omitted then all j(j−1)/2 pairs among their leaves are needed in addition to r−j spokes. A spoke can be exposed at load one at a path end, and a rim pair has load at most one.

If r≥4 any extra triple on the leaves can be appended to some maximum cone forest. For leaves i,j,k of that triple and a fourth leaf z, start the path with i,z,j,k, then put all other leaves after them. This contacts at most one of the three rim sides. For r=3 adding the sole leaf triple gives a complete four-set, which has cost and forest rank two, every side avoidable. In the four-set a maximum avoiding a side consists of the two members omitting that side, sharing its opposite. Any adjacent side has load one in this maximum.

## Inductive structure

Prove by induction on member count the forest inequality τ≤a as well as the following descriptions for tight families, component by component.

* Every connected tight family is either a cone, or has full shadow with all sides avoidable.
* In the second case premise 2 holds in that particular family, either by the two initial premises or by the critical alternative as detailed below.

The empty family causes no issue. For the inequality at a nonempty H, if τ(H)>a(H) then for any side e, τ(H−e)≥τ(H)−1≥a(H). By induction H−e is tight with the same forest rank a(H). Every member on e contacts at most one side in each component of H−e, since two sides in a full shadow would force e to be present in that component. Every such contact can be exposed at load at most one. Thus a forest of order a(H)+1 is obtained, a contradiction. The same argument proves P once the structure has been shown for all orders.

It remains to prove the description for a connected tight H. For disconnected H each component is tight by the inequality on smaller families. First suppose H is not critical. Choose a critical subfamily C with the same cost. It is tight by induction and monotonicity of a. Its components have full shadows and expose every individual side. Any member of H outside C must use at least two sides of one component, else it could be appended to a maximum C forest. Its third side is then in the same component shadow, proving that H consists only of members internal to C components. Thus C has just one component by connectivity of H. If C is a cone the only enlargement possible is the complete four-set as proved above. In that four-set any X satisfying the condition in 2 has size at most one, and every side is purchasable in a two-cover by opposite sides. Otherwise C has full shadow with all sides avoidable and the same holds for H. In the critical-alternative version, all maximum C forests remain maximum in H. An X as in 2 for H is therefore such an X for C, of size at most ceil(n/2)−1. Put u and all of X into one part of a balanced partition. Buying the within-part pairs covers H for floor((n−1)^2/4), which is optimal since τ(H)=τ(C). This proves the second item in this case.

Suppose now H is critical. If all its sides are avoidable apply the premises directly, using the same balanced-partition argument under the critical alternative. Otherwise let e=uv be unavoidable and R=H−e. Then

    a(H)−1 = τ(H)−1 ≤ τ(R) ≤ a(R) ≤ a(H)−1.

Thus R is tight and the induction descriptions apply to its components. Write X for the tips of the pages uvx at e. Each such page contacts any given R component on at most one side, by fullness.

With just one page, any supported leg of it could be bought in an optimum of R. Indeed in any smaller tight family every supported side can be so bought, since otherwise its deletion would retain cost and rank and P at the still smaller residual would give an augmentation. This would cover H at cost τ(R), impossible. Consequently in this case H is a singleton by connectivity.

With two or more pages, consider distinct x,y in X. If the components they contact are disjoint, the two pages can be appended simultaneously, as their only common side is e and all old contacts can be exposed in independent components. This would give a(R)+2, impossible. A common component must contain ux and uy or vx and vy, since it cannot contain both u and v. Therefore the following two equivalence relations on tips together cover all pairs of distinct tips. The first groups tips with their u-legs in the same component and gives unrepresented tips singleton classes. The second does the same at v. One of these relations is universal. Indeed if the first is not, all cross-class pairs must be in the second, which by transitivity makes it universal. Exchange u,v if needed. There is then one component D of R containing ux for all x in X.

Each vx occurring in R belongs to a component distinct from D and from those of all other supported vy. Otherwise the full shadows of two components would both contain xy. Such a component contacts no other page. If vx is supported there, take a cover of H with just the member uvx deleted at cost τ(H)−1=τ(R), available by criticality. It consists of optimum covers of all R components and nothing else. Change the optimum of the component containing vx to buy vx. This now covers H too cheaply. Hence no vx is supported. By connectivity R=D. In particular v is external to D.

No optimum cover of D buys all ux, since that would cover H. For distinct tips x,y any maximum forest of D avoiding ux must double uy. Otherwise appending uvx and uvy to that forest adds two members. The new members are adjacent to one another, and at most one of them has any contact with the old forest, at load at most one. This is a contradiction. Thus if all sides of D are avoidable, premise 2 as provided by induction rules out this extension.

The remaining D is a cone. When it has two leaves, its sole row consists of u and the two tips, so H is a three-leaf cone with apex u. With at least three leaves and u not its apex, among two demanded sides ux and uy at least one is a rim side. Choose a Hamilton path on the leaves avoiding this rim side with u as endpoint, by starting at u and going to another leaf. The other demanded side is exposed at load at most one, contradicting simultaneous nonextension. Finally if u is the apex, all demanded sides are spokes and every proper subset of the spokes fits in an optimum. Hence X consists of all leaves. H is a cone with one more leaf. This completes the induction.

## Remaining obstacle

The no-force hypotheses concern a maximum induced forest, not maximum packings. The argument does not prove them. The role of the extra simultaneous-purchase hypothesis 2 is precisely the last full-shadow noncone extension. Knowing that all pairs of demands can be bought would not establish purchase of their union. The upper bound on |X| in the critical alternative is sufficient and has not been proved here.
