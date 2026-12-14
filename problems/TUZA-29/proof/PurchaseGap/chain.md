# A strict saving via heavy spokes of a common center

This argument is separate from the frozen nonstrict bound. Use [all_soft.md](all_soft.md) with k>0. Assume every heavy spoke has a mate in no designated pair. Delete the vertices for all heavy spokes and their mates from the original directed graph of designated pairs. **Keep all surviving pairs**, even those closed by a heavy spoke. Suppose that no odd-cycle edge of this remaining graph has an omitted heavy mate as its closing side.

Then there is a cover containing every prescribed base and using at most 2k−1 edges. The extra odd-cycle hypothesis holds, for example, if all the surviving odd cycles are good by [cycle.md](cycle.md). The assumption on heavy mates and the extra odd-cycle hypothesis are used here, so this is not a strict version of the full result.

## Implications of equality

Call the heavy spokes T, their mates Z and all other spokes V. Each Z spoke has no original designated contact. Let D on V be the remaining graph described above, with the original directions. Every vertex has at most one outgoing arc.

Apply [parity.md](parity.md) to D with auxiliary isolated labels for the spokes of T. The third side of a paid contact may be used when in V or T. All required helpers exist by hypothesis. The geometric verification is unchanged. A label in T has no outgoing dependency and cannot be a vertex of a directed cycle. Between two centers two steps apart on a surviving cycle, any spoke would create a chord because we kept every designated pair in V, including those with closing side in T. Alternatively the isolated heavy labels can be viewed just as extra independent coins for supports.

Add every spoke of T to the resulting cover, irrespective of the auxiliary coin. This covers all omitted contacts. We have expected cost k after bases, counting |T| fixed purchases and |V|/2 random ones. Suppose every cover with the prescribed bases needs at least k further edges. Then every outcome of positive probability costs exactly k. In particular **every combination of initial breaks and bipartite classes** of parity.md costs k after adding T, since the independent thinning permits no flips with positive probability for every combination. These unflipped choices cover all contacts of D on their designated pairs alone. Every individual vertex in V can be selected by an initial choice in its component.

Three facts follow.

1. No vertex of D is isolated. Otherwise its two initial choices give different costs.
2. If a leaf has a paid contact, its closing spoke must lie in Z. Indeed if that spoke lies in T it is already purchased. If it lies in V it has a different base endpoint and thus a different component from the leaf, so we may select both. In either case we may discard the leaf. All its occurrences as a closing spoke are already covered by the unflipped initial choices or by T.
3. Two paid leaves in different components cannot have the same closing side. Select both leaves, discard them and buy the common closing instead. This saves at least one purchase for the same reason.

If T is empty, [strict.md](strict.md) already proves the result. Hence assume it is nonempty.

## What prevents dropping a heavy spoke

Fix t=xa in T with center a and tip d. Consider all original designated contacts incident to t. Their other endpoints have base endpoint x and tip d. An endpoint in T is bought, and none is in Z. Among endpoints in V there are the following obligations if we drop t.

* For a free contact or an incoming paid contact, select its other endpoint. This endpoint is now a sink in D, since its sole outgoing mark was spent on t.
* For a paid contact xab directed from t, the closing side ab has center a. If it lies in T it is already bought. If it lies in V we may select it. All these choices are possible independently since the base endpoints b are pairwise different and all differ from x.
* For the remaining paid contacts xab, the closing side ab belongs to Z. Require the other endpoint xb. Call these required endpoints the targets.

If every target could be selected simultaneously with the required sinks in the initial choices, the other closing spokes just specified could be selected as well. Adding every heavy spoke except t would still cover every triangle, including all occurrences of t as a closing spoke. Such occurrences were kept in D when their designated pair was in V. This would save a unit.

It follows that **some target sends a paid arrow in D**. Indeed, otherwise every target, like every required sink, is either a sink or an endpoint of a free edge. A component can have only one sink, or only one free edge, and cannot contain both, by the outdegree count. A component with either is a tree. The two ends of a free edge cannot both be targets. If xb and xc were such targets with bc free, the triangle abc would have its only two packed contacts ab,ac both centered at a, impossible by the common-head rule. Thus in the supposed absence of a paid outgoing arrow at any target there is at most one required vertex per component. This gives the forbidden simultaneous selection.

## The opposite spoke of that target

Take a target xb sending a paid arrow to xc. Write

    I = x y₀ a,    J = x y₁ b,    L = x y₂ c

for the owners of xa,xb,xc, all with tip d. The three y points are distinct. The original incoming contact xab at xb is closed by ab∈Z, centered at a. The outgoing contact xbc is closed by bc centered at b.

The other spoke y₁ b of J has at most one original designated contact by the sharpening in cycle.md. It has a surviving one by Fact 1. It cannot send a paid arrow since xb has two original contacts. We claim its contact is free.

Suppose instead the mate receives a paid contact from an owner K with center g. By comparison with xbc that owner must have base y₁ y₂. The alternative g=c is excluded by the orientation of bc. The contact y₁ b g is closed by bg with center g. Both spokes of K are in V because the contact survived in D. The mate y₂ g has a surviving contact by Fact 1. Comparison with y₁ b g forces either the same neighboring center b or the owner L.

In the first case both K spokes send paid marks with the same closing bg. Both are leaves by the sharpening, so Fact 3 applies since y₁,y₂ are distinct. In the second case the contact is y₂ g c. The triangle gbc has packed spokes g→b and b→c oriented from centers to base endpoints. Its third side gc is free or a spoke. It cannot be free by the common-head rule or oriented c→g by the directed-triangle rule. Thus gc is centered at g. Once again both K spokes send paid marks and are leaves, so gc lies in Z by Fact 2. But gc is in the designated pair of gbc together with bc. This contradicts the absence of original designated contacts at Z. The claim follows.

Write the free contact as y₁ b f. Comparing with xbc and then with xab gives

    K = y₁ y₂ f with tip d,
    H = a b r with center a and page b r f,

where H is the owner of ab∈Z. Indeed comparison with xbc forces the second base endpoint y₂ since bf is free and bc is packed. Comparison with xab now has differing outer endpoints y₀,y₂ and differing opposing centers a,f, so its exception requires the chosen page of H to use bf.

## Successive heavy spokes

The spoke ra of H is heavy. The section “A mark on the mate of a closing side” in cycle.md applies to the local data just obtained. Its proof through the exclusion of q=y₁ uses only I,J,K,H, the incoming xab, the free y₁ b f and the outgoing xbc at xb. It does not require any mark on y₀ a or any other cycle data. Concretely for a mark r a e at ra with e≠x, the six replacements there are

    xab, y₁ b f, r a e, x y₀ d, y₁ y₂ d, r v f,

where r v e is the designated neighbor at r. A closing owner on ae, if additional, is switched to its page. The disjointness checks in cycle.md use exactly the same incidences. The obstruction must be a closing owner with center a, tip d and base e q for q=y₁ or y₂. If q=y₁, an extra designated pair at y₁ b contradicts the paid mark at xb and the sharpening. Therefore any such mark has a packed closing side ae in the owner

    W = a e y₂,    center a,    tip d.

At most one such W exists since it contains the fixed packed edge a y₂. The exceptional mark with e=x, if present, is also paid, closed by xa=t. Since ra is heavy, it has exactly these two paid marks.

Apply the obstruction to dropping a heavy spoke now at ra. The mark closed by xa has closing in T. Consequently the other mark must have closing ae in Z and its target must send a paid arrow in D. In particular the next heavy spoke is y₂ a, with tip d. Moreover y₂ is adjacent to f, the tip of H, by the spoke y₂ f of K.

To see the contradiction explicitly, iterate the local argument. Starting with t₀=xa, use the target just chosen and denote the heavy mate of its closing side by t₁=ra. At each subsequent heavy spoke the target with a paid outgoing arrow and closing side in Z is forced, since the mark closed by the preceding heavy spoke cannot qualify. Write t_i=x_i a and let d_i be its owner's chosen tip. Applying the local conclusions at every step gives

* d_(i+2)=d_i, since the owner W of the next closing has tip d_i,
* x_(i+2) is adjacent to d_(i+1), by the spoke of K just noted,
* x_i is nonadjacent to d_(i+1), since the mark at t_(i+1) closed by t_i has an opposing owner centered at x_i with tip d_(i+1).

For i=0 the second assertion gives adjacency of x₂ and d₁. The third with i=2 forbids adjacency of x₂ and d₃, but d₃=d₁. This contradiction proves the strict saving.
