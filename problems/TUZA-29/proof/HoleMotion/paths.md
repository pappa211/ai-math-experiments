# Arbitrarily long paths after optimizing private rows

Ordinary argument. This is a control for the missing-label path approach in B/hole/position.md. It satisfies the desired full labelled-forest assertion for the displayed cover. It only limits reductions based on criticality, private optimality, and the availability of forests after deleting labels.

Fix j≥2. A family H of distinct triples has a minimum pair cover C of size t=6(j+1)+j with these properties.

* Deleting any single member lowers the cover cost by one.
* Among labelled forests of order t−1 the maximum number of private members is 6(j+1). Exactly one underlying set achieves it. Its freely omittable labels are a path of order j.
* Deleting any set of labels and all members using them leaves a labelled forest representing the entire remaining cover, including for the empty deletion. The full forest must sacrifice at least one private member compared with the best order t−1 state. Losing one suffices.

Here labels are pairs in C. A member is private if exactly one of its pairs belongs to C. A labelled forest consists of distinct members inducing a forest under adjacency by sharing a pair and assigned distinct labels, one contained in each member.

## Construction

Take distinct points a₀,…,aⱼ, called centers, and three further distinct tips z₁,z₂,z₃. At each center a take six fresh leaves grouped into three pairs L(a,s) for 1≤s≤3. All these leaves are different. The labels are all six leaf spokes au per center and the j links bᵢ=aᵢ₋₁aᵢ.

Include the following triples and no others.

1. At each a take every auv on two distinct leaves there. Also take auzₛ for each u in L(a,s). Call these 21 triples the cone at a.
2. Include Tᵢₛ=aᵢ₋₁aᵢzₛ for all i=1,…,j and s=1,2,3.
3. Include Rᵢ=aᵢ₋₁aᵢaᵢ₊₁ for 1≤i<j.

Thus C covers. The private triples are exactly the six leaf-tip pages auzₛ per cone and the Tᵢₛ.

## Cover cost

The cones have disjoint pair supports. Within one cone, if k leaf spokes are omitted and r of the three tip spokes azₛ are bought, a cover costs at least 6−k+binom(k,2)+r. The extra term counts leaf pairs forced by the clique triples. For k=1 and r=0 the page at the omitted spoke also forces a leaf-tip pair. This proves a lower bound of six in every case, and of seven if r≥2.

Buying all leaf spokes attains six. For one prescribed tip spoke azₛ one can still pay six, omitting a leaf spoke in group s instead. For two prescribed distinct tip spokes one can pay seven by omitting one leaf spoke in each corresponding group and buying the leaf pair joining the omitted leaves.

In any cover let D be the set of links not bought. For every bᵢ in D the three Tᵢₛ must be paid by tip spokes at their two centers. One of those centers therefore costs at least seven in its cone. In a run of l consecutive omitted links, choose every second link starting with the first. Their endpoint sets are disjoint and force at least ceil(l/2) extra units. Distinct runs have disjoint endpoint sets too. Moreover l−1 distinct chords aᵢ₋₁aᵢ₊₁ are forced by the Rᵢ in that run. The chords are outside all cones and distinct from all links. Since ceil(l/2)+l−1≥l, all omitted links have been paid for. This proves minimality of C.

## Criticality

In each case a cost t−1 cover after deletion suffices, since restoring a deleted member costs at most one.

* Delete auzₛ. Omit au from C.
* Delete auv with u,v in the same group s. Omit au,av and add azₛ.
* Delete auv with u,v in different groups s,r. Omit au,av and add azₛ,azᵣ. Omit one link incident to a and use the other center of this link to buy the third tip spoke at no extra cost. All R members still have at least one purchased link.
* Delete Tᵢₛ. Omit bᵢ and buy one of the other two tips at each endpoint at no extra cost, using different tips.
* Delete Rᵢ. Omit bᵢ,bᵢ₊₁. At aᵢ buy tips 1 and 2 for one extra unit. At both outer centers buy tip 3 for free. No other R loses both its links.

## The unique private optimum

Take all six private leaf-tip pages per center and all j−1 rows Rᵢ. The pages form separated edges in the intersection graph, one for each center-tip pair, and the Rᵢ form a separate path. Label the pages by their leaf spokes and assign the Rᵢ along the path leaving any one prescribed link free. No leaf spoke can be free. This gives the required order t−1.

If a labelled forest takes any Tᵢₛ, then at each of its two endpoint centers it must omit at least one of the two leaf-tip pages for s. Otherwise the three members using the tip spoke form a triangle in the intersection graph. For fixed s the selected links of type Tᵢₛ form a subgraph of a path, so a nonempty choice of h such links forces at least h+1 omitted leaf-tip pages. The counts for different s use disjoint pages. Thus taking even one T strictly lowers the private count below 6(j+1).

To have 6(j+1) private members one must therefore use all the leaf-tip pages. Each leaf spoke is already assigned, so no cone clique member can be used. To reach t−1 all j−1 members Rᵢ are then necessary. This proves uniqueness, the assertion about the freely omitted labels and the strict loss at size t.

## Full solutions after label deletions

Delete an arbitrary subset of C and all triples containing a deleted label. The remaining cover is minimum by restoration of the deleted labels. At each remaining leaf spoke take its private page initially. The remaining links form disjoint runs in the center path. For each run starting at bᵢ take Tᵢ₁ assigned bᵢ, followed by every R joining consecutive links of this run assigned its later link.

At each endpoint center of bᵢ, if both leaves u,v of the first group have their spokes present, replace auz₁ by auv with the same label au. This leaves at most one page on the tip spoke az₁. At that group there is either no page, a single page, or a page joined to its replacement partner through av. The chosen T attaches once at most to each of the two resulting separate pieces and to the start of the R path if nonempty. No center occurs in two different runs. All other chosen pages form isolated vertices or disjoint edges. These are all pair contacts, proving acyclicity and saturation. With no labels deleted this has 6(j+1)−1 private members.

This argument does not assert anything about every minimum cover of every subfamily. It gives no counterexample to the labelled-forest question or to Tuza.
