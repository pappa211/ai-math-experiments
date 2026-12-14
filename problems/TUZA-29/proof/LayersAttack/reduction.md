# Layer blockers and incompatible labels

TUZA-29. Ordinary investigation, no assumption of graph closure. The unresolved main assertion is the one in [selection.md](../../B/represent/selection.md).

Let H be any finite family of triples. Each member uses its three unordered pairs as resources. A packing avoids repeated resources. For a minimum cover C of H, an assignment gives each c in C an incident member and a layer, with each layer a packing of occurrences. Different labels may use the same member only in opposite layers. For a set X of resources, H−X deletes all members touching X. Write τ for the minimum cover size.

Suppose H,C is a counterexample with the fewest members and k=|C|. It is critical, since every deletion preserving τ preserves minimality of C and cannot help the assignment. For any nonempty set B of labels, deleting B retains a minimum cover C∖B, since restoring the purchases B covers every removed member. Hence every such reduction has an assignment avoiding B.

## The extension problem

Choose c=ab in C. Put R=H−c and C'=C∖{c}. For each member abx of H put L(x)={ax,bx}. These are disjoint sets of two resources.

1. No optimum cover of R meets every L(x). Such a cover would cover H at cost k−1.
2. For each x, an optimum cover of R meets all the L(y) except L(x) and misses L(x) entirely. Use a cover of H deprived of the member abx with cost k−1. It must avoid all sides of abx.
3. Every L(x) meets both layers of **every** assignment for R,C'. Otherwise assign c to abx in a layer missing L(x).

The condition in 3 holds also for members through c containing a second label of C. If that label is already used in a layer, that layer does meet L(x). There is no assumption that assignments after insertion must be extensions of one particular assignment. Conversely a proof that 1 and 3 are incompatible for all R,C',ab and x-families suffices for the conjecture by deleting c as above. This is a stronger sufficient claim, not a characterization of failure. In a successful assignment other labels might use members through c.

If both resources of some L(x) are unbought in C' and neither is individually purchasable in an optimum of R, then the following stronger assertion fails on a **proper** restriction.

> For a minimum cover and any one unbought resource z, there is an assignment using z in at most one layer.

In fact deleting the first resource leaves C' minimum. In that restriction the second must be used in both layers by 3. In particular the extra assertion, if available on smaller instances, would imply that every L(x) contains at least one resource individually purchasable in an optimum. The needed joint purchase is a separate matter.

## Incompatible labels

Call c,d incompatible if no two members through c,d respectively are disjoint in pairs.

**Adjacent labels are compatible in the minimum failure.** Write c=ab and d=ac. Each label has a private member, meaning that no other label of C is used. Any member through c other than abc must share a pair with any member through d other than abc. Their tips must therefore coincide at a single point x. The private members are abx and acx. The joint member abc must be present since otherwise replacing c,d by ax saves one purchase. The pairs bc and ax together thus hit every member using c or d. Neither is bought. For ax this follows from privacy. If bc were bought then replacing c,d by ax would again save one purchase. In H−{c,d,bc,ax} the remaining labels are optimal, by restoring bc,ax. An assignment there extends by using abc in opposite layers for c and d. This proves the assertion.

**The incompatibility graph on C is a matching.** For incompatible c=ab and d=xy with four different endpoints, every member through c or d lies on these four points. Indeed a pair intersection between abt and xys requires the tip t in {x,y} and s in {a,b}. At least three of the four possible members occur, since otherwise one common pair covers all members on these labels. Each of the two labels therefore has degree one or two in H, and at least one has degree two. A degree-two label has only one possible incompatible disjoint label, the pair of its two tips. A degree-one label ab, with sole member abx, could have two incompatible neighbors only of the forms xy,xz. The two pairs ax,bx hit every member on all three labels. Replacing those labels by these two pairs saves at least one purchase. The adjacent case was excluded above.

### Three faces

After relabeling, the three present members are abx, axy, bxy, with labels ab,xy. The pair ax and the pair bx are unbought, and at least one of ay,by is unbought by privacy of xy, say ay. The pair set {ax,bx} covers all three. Hence C∖{ab,xy} remains optimal in H−{ab,xy,ax,bx}. In every assignment there ay must be used in both layers. Otherwise choose the empty layer at ay for axy, and use the other for abx. This gives the same single-resource obstruction as in the extension problem.

### Four faces

All four cross pairs ax,ay,bx,by are unbought. Indeed buying an opposite pair of cross pairs would cover all four members. If even one were already bought, one new purchase would suffice in place of the two labels. Denote the four cross pairs by U. Put R=H−{ab,xy} and r=k−2, so C'=C∖{ab,xy} has size τ(R)=r. In R every member containing one of these ports has its third point outside {a,b,x,y}. In particular it contains just one port.

For any opposite pair of ports u,v,
```
    τ(R−{u,v})=r.
```
Otherwise restoring u,v covers H too cheaply. Consequently each single-port deletion leaves the same cost r.

For an adjacent pair of ports u,v,
```
    τ(R−{u,v})=r−1.
```
For the lower bound restore u,v and one more side to hit the remaining face. For the upper bound remove the one face on neither u nor v. By criticality there is a cover of cost k−1 avoiding all sides of this face. Of the four ports only u and v are allowed in that cover. It could also buy the label opposite the removed face. If it buys that label, one of the remaining faces, using the label of the removed face, still requires u or v. Buying both an opposite label and a port is impossible if no second port is bought, by the single-port identity. Buying both ports and the label is impossible by the lower bound. Thus the two ports are both bought and the upper bound follows. Equivalently one may argue directly that each allowed port is forced by one of the surviving faces once the opposite label is excluded.

Every three ports have deletion cost r−1 in R, by the adjacent-pair upper bound and restoring the three ports to cover all four faces. All four ports have deletion cost at least r−2. Thus for any u in U, writing p,q for its two adjacent ports, the family R−u has an optimum C' omitting the ground-disjoint p,q, and deleting p,q together lowers its cost by exactly one. Every assignment for this smaller family must fail the following test.

> Can one avoid p in the first layer and q in the second?

Indeed the two faces through u use the two different labels ab,xy. One uses p, one uses q, and neither uses the opposite port. Append these in opposite layers. This proves the claimed obstruction. It is enough for just one pivot u to pass the test. No proof of the general test is claimed.

## A defect-one restriction

For either obstruction above, let J be the smaller family with minimum cover K, and Z the one or two marked resources, all unbought. Then τ(J−Z)=|K|−1. If the cost had stayed unchanged, minimality of H would yield an assignment avoiding all marks. In the one-resource case restoration gives the matching lower bound.

Choose an optimum D of J−Z with |D∩K| as large as possible. Discard A=D∩K and all incident members. For F=(J−Z)−A and B=K∖A we have
```
    τ(F)=|B|−1,       B covers F.
```
No member of B is purchasable in **any** optimum cover of F, since restoring A would contradict the maximal intersection. Hence for every b in B we have τ(F−b)=τ(F), with B∖{b} optimal there. In particular for every proper subset S of B, the family F−(B∖S) costs exactly |S|. To see this choose b outside S, then delete the other labels of B outside S from F−b, where those labels are all in an optimum.

A related description without discarding A is to choose an inclusion-minimal B' contained in K which cannot be bought together in any optimum of J−Z. Such a set exists because |K| exceeds the cost. If h=|K|−|B'| then
```
    τ((J−Z)−B')=h,
    τ((J−Z)−(B'∖S))=h+|S|−1   for nonempty S contained in B'.
```
The first identity uses the cover K∖B' and non-affordability of B'. The second uses joint affordability of every proper subset. The two descriptions choose different subsets and do not assert that a nearest optimum can be used as a prescribed assignment.

## Scope

Excluding the two smaller marked obstructions would eliminate incompatible labels in the minimum failure. It would still leave the case in which every pair of labels has some compatible representatives, and the joint condition of the extension problem. An assignment of the prescribed optimum is stronger than the existence of at least one assignable optimum. The reasoning above does not settle either assertion or the numerical inequality.
