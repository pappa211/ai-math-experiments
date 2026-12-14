# Three compulsory pair resources and a Fano assembly

TUZA-29, 14 December 2026. Ordinary argument, not reviewed here. This is a reformulation, **not a construction of an unconditional counterexample**. It clarifies an obstacle to a search by gluing two compulsory resources.

Use either a finite family of triples covered by pairs and packed without repeated pairs, or the triangle family of a simple graph. A port means a marked pair. Deleting pairs deletes every triple containing any of them. Write J[B] for the restriction with just the ports in B available, keeping all unmarked pairs. Write R=J[∅]. All points and resources not explicitly identified remain private to the corresponding copy.

## The signature

A set S of ports has the following signature at r if

    ν(J[B]) = r + 1[B=S],    τ(J[B]) = 2r + 1[B=S]   for all B ⊆ S.

Thus R is tight, every port is compulsory in every maximum of J, and allowing all ports simultaneously raises both optima by exactly one. Equivalently, given νJ=r+1, τJ=2r+1, τR=2r and νR=r, it suffices that each port is compulsory and every single-port deletion satisfies the inequality. Indeed a proper restriction contains R and is contained in a single-port deletion, and the two bounds meet. The composition below only needs the lower bounds on cost and upper bounds on rank to obtain a strict example.

Let L be an arbitrary family of nonempty sets of abstract labels. For each member D of L take one such piece with ports indexed by D and parameter r_D, possibly different for each member. Suppose its pairs in the assembled system remain distinct within the piece, the same label always denotes the same pair, distinct labels denote distinct pairs, and all pairs other than these ports are disjoint across the pieces and from the ports. Use the union of the indicated triples. Write μ(L) for the maximum number of disjoint members of L and v(L) for the minimum number of labels meeting every member. Then

    ν = sum_D r_D + μ(L),             τ = 2 sum_D r_D + v(L).

For rank, assign each packed triple to one piece containing it. A piece contributing more than its baseline must use every port, so pieces gaining one have disjoint label sets. Conversely for a packing of L use full maxima in the selected pieces and pack the others at baseline with no ports. For cost, if labels U are purchased, each piece needs at least its baseline in private purchases to cover R, and pieces disjoint from U each require at least one extra. Add one label from every missed member to U to get a label cover. Conversely choose a minimum label cover and pay optimal residual costs after deleting its labels.

For two ports in each piece, L is an ordinary loopless graph, up to repeated edges. Endpoints of a maximal matching give a cover of size at most 2μ. So such pieces alone never cross the target. More generally in a mixed system a piece with at most two ports is reducible at the level of L, by taking its ports into the cover and discarding all members hitting it before adding that piece to a packing.

## Three ports

Use seven labels indexed modulo seven, with seven members {i,i+1,i+3}. Every pair of labels occurs once, since the six ordered differences from 0,1,3 give all nonzero residues. Every two members meet because any translation taking one point to another gives an intersection. Each label occurs three times, so two labels cover at most six members. A member itself meets all members. Thus μ=1, v=3.

Suppose J has the signature on three ports that are pairwise vertex-disjoint, or three ports forming a star. In the first case assign to each abstract label a disjoint pair of new points. In the second case assign to each label a pair from one common new point to a fresh leaf. For each member use a copy of J on the corresponding ports. Distinct copies share exactly the endpoints of their single common port. The hypotheses of the composition hold for the family of triples even if J contains other pairs among its marked endpoints. Consequently the assembly has

    ν=7r+1,                 τ=14r+3 > 2ν.

For a **graph** J assume additionally that the graph induced by the marked endpoints consists just of the ports. Then this is a graph disproof. The only edges between global marked endpoints are the label pairs, which form a matching or star, hence have no triangle. A triangle using a private point lies in that point's copy. In fact every edge incident to the private point belongs to its copy, and any closing edge between marked endpoints of that copy is already present there. This last assertion uses the matching or star assignment. This avoids accidentally introducing new graph triangles.

In the **family** setting, under the analogous assumption that the only supported pairs among marked endpoints are the ports, all other nontriangular port shapes also suffice. For a two-edge path plus a disjoint edge, put the seven labels on consecutive edges of a seven-cycle in their modular order. Each indicated member has the requisite shape. For a three-edge path, there is a different drawing. Take four spokes 1,2,3,4 from a center to four tips. Put three further labels A,B,C on tip pairs 13,14,24 respectively. Use the seven members

    ABC, A12, A34, B13, B24, C14, C23.

These have the same incidences as Fano lines for the count above. In detail each label occurs three times and each pair once, so each member intersects six others, all distinct, as required. Each gives a three-edge path. Although copies can now share more points, the induced-shadow condition ensures their shared pairs are precisely shared ports. In these two extra drawings no graph closure is asserted.

A triangular set of ports cannot serve as a general disproof mechanism. A single triple on its own three sides has the signature at r=0. The required Fano assignment by physical triangles is absent. Indeed the seven physical edges would be pairwise incident since every pair occurs in a line. Four or more distinct pairwise incident edges share a common endpoint, and three such spokes do not form a triangle.

## Converse without a hereditary requirement

In either domain, if there is any strict counterexample, there is a piece of the kind just used on three disjoint ports, even connected through shared pairs. This converse depends on inserting strict subfamilies. It is not an equivalence with a hereditary version.

Take H a strict counterexample with τH=2h+1 and νH=h, connected through shared pairs. For the family domain choose a member-minimal strict example, for the graph domain an edge-minimal one. A single deletion followed by restoration costs at most one and proves the numerical claim by minimality. Components add, so one may use a single component. In the graph domain any triangle supported on edges in that component already belongs to it.

Start with a triangle T. For its three sides uᵢvᵢ introduce fresh points xᵢ,yᵢ and add Xᵢ=uᵢvᵢxᵢ and Yᵢ=uᵢxᵢyᵢ. The three ports are xᵢyᵢ. These are the full triangle list on this shadow. The only neighbors of yᵢ are uᵢ,xᵢ. The other two neighbors of xᵢ are uᵢ,vᵢ. Among original points there is only T.

With all ports available, T and all three Yᵢ pack, and buying one common pair uᵢxᵢ per book plus one side of T covers, so both optima equal four. If at least one port is absent, the three Xᵢ pack. Buy uᵢxᵢ in every book except one with missing Yᵢ, in which buy uᵢvᵢ instead. Thus both optima equal three. This falls short of the tight baseline by three. Three disjoint copies of H offset exactly this deficit and already prove the converse without connectivity.

For connectivity use four copies of H instead and a single new auxiliary book. Choose one endpoint p of a side of T, and choose a side through p, say pv₀. In each H copy choose a supported pair and identify one endpoint with p, writing its other endpoint vᵢ for i=1,…,4. All other points stay distinct. Add two fresh points q,s and triples pqs and pqvᵢ for i=0,…,4. In the graph case add the corresponding edges. There are no extra triangles since q has neighbors p,s,v₀,…,v₄, the only edges there being ps and the pvᵢ. Before adding q,s the pieces met only at p. The new book increases each optimum by precisely one in every restriction. Buy pq, and for the converse note that pqs needs its own new purchase. Pack pqs, and for the reverse bound all new members share pq. The result is connected through shared pairs, and the same is true of its port-free residual after disregarding unsupported pairs. Its baseline is

    r = 3+4h+1 = 4h+4,       3+4(2h+1)+1 = 2r.

Both optima increase by one only with all ports available. The only supported pairs among the six marked endpoints are the ports. This proves the claimed converse, in particular for simple graphs. It offers no independent source of a counterexample because removing all ports still leaves the four copies of H.

## Further constraints under hereditary tightness

Now suppose J has the signature on three ports S not forming a triangle, and suppose the inequality holds on all pair deletions of J. Every row meeting a port meets exactly one. Indeed if it met two, a maximum of tight R could avoid the one remaining pair (delete it and apply the cost and rank bounds). Appending this row would raise the rank without using the third port, impossible. A row meeting all three would make S triangular.

Write Gᵢ for the group of rows using port i. For X in Gᵢ let L(X) be its two unmarked pairs. Choose any set of k=1 or 2 compatible pages from distinct groups and let A be the union of their k leg pairs, so |A|=2k. Then R−A is tight of rank r−k. Appending the k pages within a proper restriction gives the upper rank bound, and buying A gives the lower cost bound 2r−2k. Thus A can be bought in a minimum cover of R. In particular every page has both legs supported in R, and they block its maximum packings. These two legs meet at their tip and their other endpoints form the absent port. This already rules out a residual decomposed into complete-shadow components whose maxima can avoid any one pair, since each component can see at most one of these two legs. It also implies every marked endpoint is in the ground support of R.

Any maximum of J contains one page from each group and exactly r−2 members of R. For the three corresponding leg pairs L₁,L₂,L₃,

    ν(R−⋃_{i∈I}Lᵢ) = r−|I|    for every proper I ⊊ {1,2,3},
    ν(R−L₁−L₂−L₃) = r−2.

The second equality follows from the chosen maximum and from the two-page bounds above. Thus there must be three disjoint, individually blocking leg pairs whose rank losses add in every two but not in all three. This property does not follow just from having two compulsory resources. Independently, every two entire page groups can be paid by some optimum cover of R, since that restriction costs 2r and the cover already spends at least 2r on R. No such cover pays all three groups.

For a fixed page X on port i, put K=J−E(X), where E(X) denotes all three sides of X. With neither of the two remaining ports available, K is just R−L(X), tight rank r−1. With at most one available it remains tight of rank r−1 by appending X inside a proper restriction of J. With both available its rank is at most r and its cost at most 2r−1, by purchasing one port on top of a single-port restriction. If its cost is 2r−1, heredity gives a two-port signature at r−1. Otherwise its cost is 2r−2 and there is a minimum R cover paying both legs of X as well as all pages from the other two groups, by restoring those two legs. This is a dichotomy for one X at a time and does not supply such a cover simultaneously for all pages on i.

## Number of copies

Six copies rather than seven suffice for a strict example in the forward implication. Remove any one of the seven lines. The remaining six are still pairwise intersecting, and two labels met at most five of the original lines since their two incidence sets of size three meet in one line. They therefore cannot hit all six remaining lines. The same construction gives rank 6r+1 and cost 12r+3.
