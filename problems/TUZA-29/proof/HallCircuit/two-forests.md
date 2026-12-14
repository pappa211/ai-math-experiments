# Two contact forests and the missing path exchange

Draft, 2026-12-14. Ordinary arguments, unreviewed. No proof of the unrestricted inequality is claimed.

## Setting

Let G be an edge-minimal strict failure of the ordinary graph inequality. Write k for its packing number. Single-edge deletion and restoration give τ(G)=2k+1. Every proper edge subgraph satisfies the inequality. Fix a maximum packing P, and call its triangles owners. Use B for their 3k sides. Let C be any cover, I=C∩B the packed purchases, O=C∖B the exterior purchases, N=B∖I. Each owner has at least one purchase.

If a nonempty set D of owners is removed by deleting all its sides, every residual packing can be supplemented with D. Thus all triangles meeting the sides of D cost at least 2|D|+1 to cover, even allowing any graph edge as a purchase. Otherwise a cover of the actual residual gives the contradiction.

I use the following elementary version of the graphic independent transversal theorem. Given finitely many sets of edges of a multigraph, it is possible to choose a forest with one edge from each set if the union of every sublist of t sets has graphic rank at least t. Here rank counts vertices minus components, including isolated vertices. For completeness, induct on the number of sets. If a nonempty proper sublist is tight, use induction on that sublist and contract the chosen forest. It spans the union of the sublist. The required inequalities survive for the other sets by adjoining the tight sublist before contraction. If there is no such sublist, choose a nonloop from one set and contract it. Rank of any nonempty union of remaining sets drops by at most one and that union had at least one unit of slack. This also handles just one set.

## Ordered routing for the owner forest

Use vertices P and O. For each graph triangle T meeting N outside the packing, order its contacts in N arbitrarily as e₁,…,eₛ, and select any one purchase of T. On the list for side eᵢ put an arrow from its owner to the owner of eᵢ₊₁ if i<s. For eₛ put an arrow from its owner to the chosen purchase, identifying a packed purchase with its owner. One may instead use a separate order for each part of any partition of the contacts and route the last of each part to any purchase on T. A list records the realizing triangle with each arrow.

There is a forest choosing exactly one arrow for each side of N, for every choice of these data. If C is minimum the forest is a tree.

In fact take any nonempty Y⊆N and let D be the owners touched. Let D′ be the other owners receiving an arrow on the lists for Y, and L the exterior purchases receiving such arrows. Buy all sides of D except Y, all sides of D′, and L. This pays every owner in D∪D′. A further triangle touching Y is paid by considering its last contact from Y in any part meeting Y. The next side, if one exists, belongs to a bought owner and lies outside Y. If it does not exist the chosen purchase was bought. Thus

    3|D|−|Y|+3|D′|+|L| ≥ 2(|D|+|D′|)+1,
    |D|+|D′|+|L| ≥ |Y|+1.

For each nontrivial component of the union of the lists the same argument applies separately, because all arrows on one side list have the same tail. In particular no list is empty. This gives the graphic rank bound. When C is optimum, |N|=3k−(2k+1−|O|)=k+|O|−1.

## A path that would enlarge P

Suppose no owner has three purchases and some owner has just one. This applies for an optimum C without triply bought owners and |O|≥2. Use the forest above, with singleton contact parts, prioritizing a packed purchase whenever possible. The two directions leaving an owner with just one purchase may be followed forward arbitrarily until they end. They cannot return or merge, and they end at distinct exterior purchases since every owner has positive outdegree. Their union is a path between exterior vertices.

If each realizing triangle along these arms touches precisely the owners shown by its arrow, and for owner-to-owner arrows its two contacts are the unbought tail side and a purchased head side, then all the packed contacts along this path are distinct. This holds because an internal owner uses an incoming purchased side and an outgoing unbought side, while the fork uses two different unbought sides. The same hypotheses hold automatically if every triangle outside P meeting N has at most one N side and at most two packed sides.

If the path has d owners it has d+1 arrows. If in addition no free edge (edge off B) occurs on two of the realizing triangles, replace the d owners by these d+1 triangles. This is an actual augmentation. Consequently in a strict minimum with the two contact bounds **every** such pair of arms repeats a free edge. In a K₄-free graph the repetition is nonconsecutive. Indeed two external triangles meeting distinct sides of one owner cannot share another edge without the owner's three vertices and their common tip spanning a K₄.

This test also works for nonoptimal C. In particular one may designate any one or two sides to leave open at each owner, at least two at one of them, and buy all remaining graph edges, provided the open sides contain no graph triangle. It suffices to obtain the path above. The usual difficulty is that a triangle containing two open sides may have its second packed contact invisible, or may route to a second owner at the very side needed for continuation.

## A second forest running in the opposite direction

Now fix P and choose a minimum C minimizing |O| for this P. Write e=|O|. Label each triangle avoiding I by an arbitrary one of its exterior purchases. For any X⊆O let A(X) be all packed contacts of triangles with labels in X. Every such contact lies in N. For nonempty X **every** set of packed sides meeting those triangles has size at least |X|+1. Otherwise replace X by that set and contradict minimality of the cover or the tie break. In particular each c∈O has at least two private triangles bought only by c. If there were just one, its packed contact would suffice to replace c. No private triangle is impossible by minimality. Different triangles through c have disjoint sets of packed contacts.

One may discard an arbitrary Z⊆N containing no entire packed contact set of any triangle avoiding I. For each c∈O form the graph on A({c})∖Z joining two sides whenever they occur on **different** triangles with label c. This is a connected complete multipartite graph with at least two nonempty parts. The union for X has support A(X)∖Z of size at least |X|+1 by the same replacement argument. Each individual graph lies within one component, so applying the bound componentwise gives the graphic rank condition.

Consequently there is a forest on N with exactly one edge per exterior purchase c joining sides of different triangles labelled c. It can avoid any prescribed Z as above. Counting isolated vertices, it has

    |N|−e = k−1

components. This statement is independent of the owner forest. The two triangles witnessing each of its edges have exactly their common purchase c in common. That pair by itself cannot be packed.

## Attaching the remaining purchases in the absence of four-cliques

Suppose G is K₄-free. In each owner U with r≥2 packed purchases, all but at most one of those purchases c have a private triangle touching some n∈N outside U. Indeed each has a private triangle, which differs from U. If two such purchases have private triangles meeting B only in their own purchase, then these alternatives on different sides have no other common edge by the four-clique exclusion and give an augmentation.

Choose r−1 such purchases per U and attach each as a leaf to one such n of a witnessing private triangle. For r=1 no leaf is required. The resulting forest still has k−1 components, and each owner has exactly two of its sides present. Its last side can be attached to either of those two by an edge witnessed by U itself. This gives a forest with one edge per purchase on all 3k sides.

Alternatively, before attaching the last side, connect the two present sides of each owner by an additional edge. There are k edges added on the k−1 components after contracting the previous forest, so one connected component of this multigraph has at least two independent cycles, allowing loops and parallel edges. This forces incidences, but a walk through the same unbought side twice, two pages sharing the same exterior purchase, or a hidden third side may prevent a packing exchange. No simultaneous realization of the two forests or repair of all these collisions has been shown.
