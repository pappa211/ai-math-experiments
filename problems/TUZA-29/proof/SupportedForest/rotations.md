# Removing trees with private contacts to singleton components

Ordinary argument, pending independent checking. This concerns a finite simple graph G with **all its triangles** H. Adjacency of members of H means sharing a side. Let F be a maximum induced forest of this graph. Among all maxima minimize its number d of components, then the number of singleton components. Write S for the set of sides occurring in F. A side is private if it occurs once in F and double if twice. A contact of a triangle outside F means an adjacent member of F. A component blocks that triangle if it contributes at least two contacts. Every outside triangle must be blocked somewhere.

Call a component K **marked** here if an outside triangle uses two distinct private sides of K and one side of a singleton component. This terminology is local to the note.

**Proposed result.** Set aside all singleton components, all components of order two and all marked trees. Write b for their combined order. One can buy at most b sides from S meeting all their members, such that every still unhit triangle outside F is blocked by one of the remaining trees in the original F.

Consequently it suffices to cover the residual obligations at the remaining trees within their combined order, still buying from S. This is not a full induction. Discarding the small and marked components may enable simultaneous forest extensions previously forbidden by them. If the full support statement is eventually proved, the two color classes of F are packings, so τ(G)≤|F|≤2ν(G).

## 1. Structure and rotations

If an outside triangle U has precisely three contacts, two on private sides of K and one in another component L, its two contacts in K give a path P. Delete any vertex v of P and insert U. This breaks the unique cycle in F+U. The component count becomes d + deg_{F+U}(v) − 3. Every vertex on P has degree at most three after addition since the contact sides are private. Hence each has degree exactly three. In particular neither contact is a leaf. If the two contacts instead use one double side, we still exclude a leaf endpoint by this same calculation, but do not assert a degree bound of three after addition in this case.

In the private-side case with L a singleton, each branch off the cycle at an old path vertex v has exactly one vertex. Otherwise the exchange there detaches a nonsingleton branch and merges the rest of K with U and L, decreasing the number of singletons.

Apply this to a marked K. Denote U by V₀, the singleton by W₀ and P by V₁,…,V_{r−1}. The branch off each V_i is a leaf W_i. Here r≥3. The V's cyclically share sides s_i between V_i and V_{i+1}, indices modulo r. The W_i meet V_i through p_i. These are all the contacts in this list, and the 2r indicated sides are distinct. Write Q_i for the two sides of W_i other than p_i, and D_i for its three sides. All Q-sides are private and the D_i are pairwise disjoint. Different marked trees can use the same W₀. Each marked tree has only one such list up to reversal. Its only two vertices of degree two have unique private sides, which determine V₀.

We can omit any one V_i instead of V₀. The corresponding W_i is now a singleton. This rotation preserves the support, size, component count, and singleton count. The structural statements therefore apply after any such single rotation.

## 2. Purchases on small components

Buy any one side at each singleton. For each order-two component consisting of abx,aby, buy ab and xy when xy is supported. If xy is absent from G buy just ab. Otherwise xy is in G but outside S. In this last case buy ax,by and call ab **switchable**. We may replace abx,aby by axy,bxy, preserving the four private sides and exchanging ab for xy. All internal faces are paid in every case. Thus the only possible blockage of an unhit row by an order-two tree is via a switchable side.

Whenever several switchable sides share a point, or more generally are pairwise incident, all those switches can be performed simultaneously. The two opposite tips of different such components are disjoint, since a common tip would give the private side from the shared center point to that tip in both components. Thus the introduced sides are distinct. This preserves optimality under both tie-breaks. The introduced side for each switch is disjoint from its dropped side, so the switch does not introduce a new contact with any triangle through that dropped side.

Use Z for sides of G outside S together with switchable sides. In a calculation involving a set of pairwise incident Z-sides we can make all of them unsupported simultaneously. This does not change any of the marked lists or their singleton components.

## 3. Local restrictions inside a rotatable list

Fix a list from §1. An external side here means a side not belonging to any of its V's or W's. The following exclusions use just the list and the two optimizations, so remain valid after another change to F if the list and its original singleton component are intact and both optimized counts are preserved.

1. A triangle on sides from three different D_i cannot use any Q-side. If at most one is a link p_i, omit the parent of that link, or any of the three parents when all three are Q-sides. The other contacts are two leaves, and the third is a singleton. This contradicts §1. With two links p_i,p_j and a side of Q_k, omit V_i and then replace V_j by this triangle. The two possibly empty open spine segments between i,j remain with all their leaves. W_i,W_j and the new triangle join the segment containing W_k. If a segment is empty d drops. Otherwise both resulting components have order at least two and a singleton disappears.

2. For a triangle using sides from two distinct D_i,D_j and an external side, the latter must be double and not switchable. After any needed switch, suppose there are zero or one external contacts. If at least one D-side is a Q-side, omit the parent of the link (or either parent for two Q-sides). All contacts are then in distinct components. For two links with no external contact, omit V_i. The row now has two contacts on a double side with a leaf endpoint, plus one singleton, impossible by §1. For two links and one external contact in L, omit V_i and replace V_j by this triangle. The new row joins W_i,W_j to L, leaving the spine segments separate. If a segment is empty d drops. Otherwise both segments have order at least two and the singleton W_i disappears.

3. A triangle using one D-side and two sides in Z is impossible. Make those Z-sides unsupported simultaneously. Omit the D-side's parent and append the triangle.

## 4. Purchases at a marked tree

For each singleton W₀ and each root link p₀ used by one or more lists choose one common endpoint a of p₀ and the side bought on W₀. Use this same choice for all lists using that p₀. Number each cycle so s=s₀ is incident to a, and write s=ab. Thus a belongs to W₀ and b does not. Indeed V₀,W₀ are distinct triples sharing p₀.

Initially buy s₁,…,s_{r−1} and p₁,…,p_{r−1}. These 2r−2 sides lie in K and meet all its members. For some i>0 we will replace p_i by a side of Q_i, keeping W_i hit. Every V_i, including V₀, is already met by a purchased spine side.

Consider every triangle abz whose two sides other than s are either

* two Q-sides in K, in which case assign the purchase az, or
* one Q-side in K and one side in Z, in which case assign that Q-side. Call such an assignment compulsory.

In each case replace the link of the assigned pendant by the assigned Q-side. An assigned side uses a point of s, and its pendant cannot contain the other point, as it would then contain s. In the first case the two Q-sides necessarily use different pendants.

No W_i is assigned twice. Otherwise it has two private sides cz,cu for the same c∈{a,b}. Write e for the other point of s. Both ez,eu are Q-sides from other pendants or in Z. The triangle ezu exists by graph closure and uses the link zu of W_i. Any two other pendants used here are distinct since the same one would also contain zu. Thus §3.1, §3.2 or §3.3 excludes this triangle, according to the number of Z-sides.

Write U for the dropped links within K. A triangle using s and a link p_i∈U must have as third side either another spine side or an external double, nonswitchable side. This applies even to paid triangles. To see this, let cz be the assigned Q-side, e the other point of s. Then p_i=cu and W_i has third side zu. The third side of the proposed triangle is eu. But ezu is a triangle, and ez is either a Q-side from another pendant or in Z. The side eu cannot be a side of a pendant in this list. Indeed a pendant carrying both eu and ez would share zu with W_i, and a third pendant contradicts §3.1 or §3.2. If eu is a spine side, we are done. Otherwise it is external. If eu is private externally or in Z and ez is a Q-side, apply §3.2 to ezu. If ez is in Z and eu is in Z use §3.3. If ez is in Z and eu is private externally, switch ez if needed. Then ezu has only its contact via zu and one external contact, so can be appended.

No three dropped links of K form a triangle. If its three points avoid a,b, orient each link from the tip z of its assigned row abz to the other end. These origins are distinct because a row has only one assignment. A triangle would therefore be a directed 3-cycle. At consecutive links the corresponding pendants must alternate containing a and b, since otherwise they share a side from the common link endpoint to that point of s. This is impossible. If instead the triangle uses c∈{a,b}, its links are cu,cv,uv (none equals s). The pendant with dropped link uv contains one of a,b and it cannot contain c, as it would duplicate cu. Writing e for the other point of s, this pendant contains eu and ev. The two triangles abu and abv would use s, a dropped link and a Q-side, excluded by the preceding argument. More explicitly, the contradiction there when eu is in a pendant uses no assumption that eu is unpaid.

Thus all members of F in the set-aside components are paid at total cost at most b. Moreover, in the original S the only potentially unbought sides in K are s, members of Q_i for i>0, and dropped links p_i∈U. An unpaid triangle cannot have all three sides in K: without s this follows from §3.1 and the dropped-link assertion (two sides of the same pendant force that paid pendant). With s this follows from the assignment and the argument for s with a dropped link.

## 5. A second exposure for compulsory assignments

If p_i is dropped by a compulsory assignment, it has a second way to become private, independent of W₀. Make the assignment's Z-side unsupported by a switch if necessary, then replace W_i by its assigning row. After the deletion that row attaches only at s to V₁. This preserves |F|, d, and the singleton count, and p_i is now private at V_i. It leaves other marked lists and all their original singleton components unchanged. The new row is not the unpaid triangle being tested since the assigning row has been paid.

## 6. Simultaneous check

Suppose T is an unpaid outside triangle and no remaining component blocks it. First perform the switches on all switchable sides of T. These sides are pairwise incident. Small components now have at most one contact each. In the following arguments it is also legitimate to start afresh from the original F, for example when making a different switch for a compulsory assignment.

### Two sides in one marked K

Suppose T uses two sides of K. Write h for its third side. A support-changing switch just made on h makes h unsupported. If h lies in the original singleton W₀, the case of two pendant sides is covered by §3.1 except for three links. In that exception h=p₀, and two dropped links together with p₀ cannot form a triangle for the reason given below. If one side is s, then s and p₀ determine the paid V₀, and a Q-side plus a private external contact gives the forbidden leaf situation in §1. In using these statements for a dropped link plus s, use the explicit check in §4 as well.

Here is the three-link check. If p₀ and two dropped links form a triangle then each dropped link meets p₀. A pendant assigned through b cannot meet p₀ at all: both sides joining b to the endpoints of p₀ are spine sides of V₀. A pendant assigned through a can meet p₀ only at a because its sides are disjoint from those of W₀. The three links would all contain a, which is impossible.

For h external, §3.2 and §4 show that two pendant sides or s with a dropped link require h to be a nonswitchable double side. With s and a Q-side, an unsupported h gives a paid assignment and a private h gives the forbidden leaf in §1. Thus h must be a dropped link of a different marked tree K′.

With s and a Q-side, rotate K′ to expose h in a singleton. The forbidden leaf calculation still applies at K. With s and a dropped link cu, use the notation ezu from §4. Rotating K′ exposes h=eu privately in a singleton. If ez is a Q-side, the other two contacts are leaves in K, impossible by §1. If ez is in Z, make it unsupported: ezu would be appendable. These arguments do not require K to retain its original singleton.

It remains that T uses two pendant sides of K and the dropped link h in K′. If h is compulsory use §5 and then §3.2 at the untouched list K. Otherwise rotate K′ to expose h, and also rotate K to omit the parent of one of its two D-sides, choosing a link if there is one. We spell out the shared-root cases next.

* With at least one Q-side, if the original singletons are different or their root links are different, both rotations are valid together. In the shared-singleton case the two new spine faces attach at different private sides of that singleton. The two newly detached pendants are isolated, and the remaining Q-contact is in a different component. Appending T increases the forest size. If both root links coincide, remove the shared singleton when doing both rotations. The two new spine faces then join the two large trees directly. Appending T restores the original total size and merges both detached pendants into the large tree, strictly reducing d.
* With two links and different original singletons, rotate K′ alone and apply §3.2. With the same singleton but different root links, do both rotations, omitting V_i and exposing h at a new isolated pendant W′. Now replace V_j by T, where p_j is the other link in K. The two open spine segments in K remain, one carrying the rest of K′ via the old singleton. The row T joins W_i,W_j,W′. If a segment vanishes the component count drops. Otherwise the original singleton has disappeared and there are no new singleton components. For the same singleton and the same root link, the following geometric check finishes the case.

In this last case the pendant of h in K′ contains a, since h is not compulsory and the choices of anchor agree. Each of W_i,W_j contains one of a,b. If both contain a, all three pendants can share only a pairwise, so no triangle on the three links is possible. If both contain b, their links must be bu,bv and h=uv. The pendant of h is then auv. But abu uses s, a dropped link bu and a private external side au, impossible by §4 even if paid. Finally, if only W_j contains a, its link and h must be au,av for some u,v, while p_i=uv and W_i=buv. The assignment at W_i is through b, hence compulsory. This would require au or av in Z, impossible since both are dropped, nonswitchable links.

### At most one side in each marked tree

All remaining blockages are via dropped links, one per tree. Rotate each such tree to omit the parent of its dropped link. These contacts are then in separate singleton components. If two or three joining faces use precisely the same root link of one singleton, special care is required.

For three coincident root links, if all three dropped links are noncompulsory, the three selected pendants all contain the same a, so cannot yield a triangle of dropped links. Otherwise perform §5 for just one compulsory link instead of rotating its tree. The exposed contact is in its own original tree. There are now at most two rotations at the same root link.

For a repeated link of multiplicity two, remove the shared singleton as well. The two joining spine faces then connect directly, while a possible third joining face using a different root link of that same singleton stays separate. Otherwise no extra deletion is needed: faces using different links at a shared singleton simply join through it.

The only possible extra contact of T beyond these separate exposed contacts and its old private contacts is from a root link used on T. For one rotation, suppose T uses the root link and a dropped link within that list. Its third side can neither be an outside private side nor unsupported by §3.2. Thus we need only check two rotations with T also using a side of the original singleton. If their original singletons differ, perform just the other rotation and invoke §3.2 in the original list. If the two roots agree as singletons, each of the two dropped links would have to meet the singleton side at a different point. For two noncompulsory assignments these points are the respective anchors selected on the purchased side of that singleton, forcing the side itself to be purchased. For a compulsory assignment in the other tree we can use §5 in that other tree and then §3.2 in the first list, provided the root link appearing in T belongs to the first list. If the compulsory assignment is in the first list and its dropped link meets its own root link, its assignment was through its selected anchor anyway. This gives the same purchased-side contradiction unless the other assignment is compulsory, already handled.

Hence, when no shared singleton was removed, adding T after the exposures increases the forest size: its contacts are in distinct components. When a shared singleton was removed, inserting T restores the original size and strictly reduces the number of components. Indeed the detached pendants exposed by the two coincident rotations are separate, and T joins both. Before adding T the two large trees are joined and the two detached pendants isolated in place of two large trees and the old singleton. A third rotation at a distinct singleton preserves this count. A third rotation at that same removed singleton but with a different link contributes one extra component before T is added: its own large tree now sheds one isolated pendant without joining another tree. But then T joins all three isolated pendants, subtracting two from the count. In every case d drops.

## Status

The proposed proof is ordinary and unverified by an independent reviewer. In particular the equal-root cases and the support-changing switches deserve checking. No claim of a solution for forests with residual obligations is made.
