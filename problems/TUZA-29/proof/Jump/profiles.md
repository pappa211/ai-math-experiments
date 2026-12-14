# Profiles under the absence of a tight subfamily of rank one less

TUZA-29, ordinary argument only, 14 December 2026. These are deductions, with no resolution of the hypothetical failure.

Let H be a smallest failure as in [the canonical lift](../../B/canonical-lift.md). Write h for the maximum number of triples with no shared pair, and t = τ(H) = 2h for the minimum number of pairs meeting every triple. Assume throughout that every subfamily of rank h−1 has cost at most t−3. Then every subfamily of cost at least t−2 has rank h, by the hereditary inequality at smaller ranks. Removing any two pair resources leaves a maximum packing, since the cost falls by at most two. Write H−A for deleting all triples using at least one pair in A.

## Two legs per tip

Fix ab. Let K = H−{ab} and let D consist of tips i with abi in H. Assume D is nonempty. Put Aᵢ = {ai,bi}, A(I) = ⋃_{i∈I} Aᵢ for I ⊆ D, and K(I) = K−A(I). Write

    r(I) = h − ν(K(I)),
    c(I) = τ(K(I)) − (2h−1−2|I|).

Then

    0 ≤ r(I) ≤ |I|,      0 ≤ c(I) ≤ 1+2(|I|−r(I)).

Both functions are nondecreasing, and c(∅) = r(∅) = 0. Indeed τ(K) = 2h−1 by member criticality and restoration by ab. Restoring the pair resources from A(I) gives the lower bound on τ(K(I)), and the hereditary inequality gives the upper bound. For i outside I the two new pair resources can lower τ by at most two, proving the monotonicity of c. No submodularity or matroid property is assumed.

For each i one has r({i})=1 and c({i})=0. Appending abi gives the rank cap, and the absence assumption gives the cost cap. Every i has a distinct j with r({i,j})=1. Take a maximum of H avoiding ai and bi. It must use ab since otherwise abi could be appended. Remove its abj to obtain a packing of K({i,j}) of size h−1. Thus the graph on D joining i,j when r({i,j})=1 has no isolated vertex. Its edges are exactly the pairs for which abi and abj may replace one another while fixing the other h−1 members. If |D|=2, writing D={i,j}, every minimum cover of K({i}) avoids both pairs of Aⱼ. Otherwise adding ai and bi covers H at cost t−1. Consequently τ(K(D)) lies in {t−4,t−3}, as deleting one of Aⱼ cannot decrease the cost and the other decreases it by at most one.

The equality c(I)=0 is equivalent to simultaneous purchase of all 2|I| legs from A(I) in some minimum K cover. In this case some j outside I has to be entirely unpaid, since a K cover paying a leg of every tip also covers H. In particular c(D)>0. Conversely for any j a minimum cover of H with just abj deleted is a minimum K cover, avoids Aⱼ and pays a leg of every other tip. This uses member criticality at abj. It does not force both legs at all the other tips.

If r(I)=|I|, either c(I)=0 or c(I)=1. In the latter case K(I) is tight and proper, so it is an allowed block union. Then for every j outside I one has

    r(I∪{j})=r(I).

Indeed no block can contain both a and b, since its pair shadow is complete while ab has been deleted. Each block therefore sees at most one of aj,bj. A maximum block packing can avoid any one pair, so a maximum of K(I) can be chosen avoiding both. The same argument works for one additional tip at a time. It does not justify simultaneous avoidance for several.

## A test using replacements outside H

A proper subfamily F of cost 2m−1 and rank m can be enlarged by a set B of new triples, subject to |F|+|B| < |H|. Suppose this enlargement has rank m. If it cannot be a union of the allowed blocks, some minimum cover of F meets every member of B. Indeed otherwise the enlarged cost is at least 2m and the smaller-family inequality and classification apply.

In particular take F=K({i}) of rank h−1, and any set of new ab-pages with each pair of legs blocking every maximum of F. Then adjoining these pages preserves rank, since they share ab. If they are original H members the border absence alone suffices to get the simultaneous cover, without any cardinality test. For artificial pages one needs the size test and to exclude a canonical completion. A single leg need not be payable by a minimum F cover just because it occurs in a smaller critical core of F. Minimum covers of that core need not extend to F at unchanged cost.

## Another description of member criticality

In any finite triple family, take an inclusion-maximal subfamily P for which deleting its members lowers the cost by exactly |P|. In a critical H one can start it with any prescribed member. Then P is a packing, since two intersecting members could be paid by a single pair when restoring P. Every minimum cover of H∖P avoids all sides used by P, by the same restoration argument. Removing a further single member of H∖P cannot lower its cost by maximality. Therefore every pair in any minimum cover of H∖P has at least two private members, meaning triples covered only by that pair in this cover. A sole private member could be deleted to save the purchase, and none would allow saving it outright.

A related exact formula isolates ordinary matching. For H with all pair degrees at least two, let G have vertices the members of H, with adjacency via shared pairs of degree exactly two. Let S range over sets of pairs of degree at least three and put W(S) equal to the H members missed by S. Then, writing μ for the ordinary matching number,

    τ(H) = min_S |S| + |W(S)| − μ(G[W(S)]).

For an upper bound pay S, one shared pair per matched edge, and a side of each remaining vertex. For the lower bound take S to be the high-degree purchases of an optimum and assign each missed member to a remaining purchase that covers it. Each purchase assigned twice supplies a disjoint matching edge. This proves the identity. Member criticality implies for each T that some optimum S misses T with a maximum matching on W(S) leaving T exposed. In fact use the optimum of H∖{T}, whose purchases necessarily avoid T. Assign missed vertices there to its low-degree purchases as above, and add T back as a singleton, obtaining equality in the identity.

For any inclusion-maximal minimizing S, write W=W(S). Let Y be any nonempty set of high-degree pairs outside S, and X the vertices of W hit by Y. Then

    μ(G[W]) − μ(G[W∖X]) ≥ |X|−|Y|+1.

This follows by comparing S with the strictly more expensive S∪Y in the formula. In particular for one extra pair the matching number drops by exactly |X|. Hence in every maximum matching on W, every vertex in X is saturated and no matching edge joins two vertices in X. No exposed vertex on W can contain a high-degree side. The maximizing S here may differ from the S witnessing criticality at a prescribed T.

The unsolved step is to use numerical tightness to rule out these profiles. Neither the simultaneous purchase nor the avoidance statements above imply a choice valid for every tip at once.
