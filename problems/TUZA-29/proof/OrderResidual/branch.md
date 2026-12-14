# A maximum packing must have an owner with three repeated points

TUZA-29 ordinary proof. This supersedes the earlier unicycle note. No formal verification. In particular no resolution of the unrestricted conjecture is asserted.

Let H be a finite family of distinct triples with sides their unordered pairs, and write h for its maximum packing size and τ for minimum cover size by sides. H−Q denotes the members avoiding all sides used by the packing Q. Assume

* h≥3 and τ(H)=2h.
* Some maximum packing spans the ground set of H.
* Every two sides can be avoided together by some maximum packing.
* For **every** maximum P and every nonempty proper subset Q of P,
  τ(H−Q) ≤ 2(h−|Q|)−1.

The last assumption is exactly the special case where the smallest nonempty subpacking of a maximum with tight residual, minimizing over all maxima, is the whole maximum, given the smaller-family inequality. It is stronger than requiring the bound only on point-incidence forests. Spanning at the smallest combined obstruction was proved separately in ../Family/SPANNING.md.

In a packing call each packed member an owner. Call its points high when used by at least two owners, and low otherwise. Among spanning maxima choose P maximizing the number of high points.

**Claim.** At least one owner of P has three high points. In particular the ground set has at most 2h−1 points.

## General consequences

These hold for every maximum M, whether or not spanning. A member outside M meeting just one packed side is a private page at that side's owner. The owner i together with all its private pages is exactly H−(M∖{i}), so all the pages at i must use a single side of i, called their base. Each page can replace its owner in a new maximum.

Every supported side occurs in at least two members, since a maximum avoiding the other two sides of a member must still meet that member. Every member's three sides can be bought together in an optimum. Indeed the member extends to a maximum by the same avoidance argument and a possible one-member replacement. Use the bound for deleting that member and restore its three sides.

The owner graph joins packed members sharing a point. It is connected and remains connected on deleting any one owner. In fact let W be a proper subset of the owners and A range over components of the remaining owner graph. Every member of H−W touches a surviving owner by maximality, and all its touched owners lie in one component, since any two sides of a triple meet. Consequently

   2h-3|W| ≤ τ(H-W) ≤ ∑_A τ(H-(M∖A)).

When there are at least two components the right hand side is at most 2(h−|W|) minus their number. This proves the two connectivity assertions.

An owner with two low points is a pendant. Write it as zab with z high. Every other member abt is private, and at least one exists. Its tip t must be high. Indeed replacing zab by abt would disconnect the owner graph for an absent t. If t were low, deleting the previous owner of t in the new packing would separate abt from the remaining h−2 owners. Also z belongs to at least two nonpendant owners unless the entire packing is a star at z. Otherwise deleting the unique nonpendant there disconnects the others. The star itself is impossible because abt requires a second high point. In particular z stays high on moving a pendant to another high point.

## Pendant contacts for the chosen maximum

We now use maximality of the high count in P. For a pendant zab, no member zau has u low outside this pendant. To see this, take a private abt. The other possible private base za is forbidden, so the side zu must be packed in a different owner zuw. Swapping the pendant to abt makes zau private at zuw on zu. Therefore that owner cannot be another pendant, and w is high.

The side au needs a second member. Its third point must be b or w, since in P the points a,u are low and every member meets a packed side. The choice b would make u a low tip at a pendant. Thus auw occurs. If w≠t it remains private on uw after the swap, contradicting base uniqueness at zuw. Hence t=w. Replace zab,zuw by abw,zau. The support is unchanged, all high points remain high, and a becomes high. This contradicts the choice of P.

It follows that a member containing a pendant spoke za or zb outside the pendant is covered on a packed high-high side. Indeed its tip must be high and that high-high side must be packed by base uniqueness. This holds whether or not P contains owners with three high points.

## A general count on low-pair contacts

Call an owner with two high points ordinary. Let p,s,b count pendants, ordinary owners and owners with three high points respectively. An ordinary owner is active if it has a private page based on a high-low side. Let u be the number of ordinary owners which are not active, including any whose private base joins its high points.

Buy all s+3b packed high-high sides and the low pair of every pendant. Besides private pages of active owners, the only members possibly missed are contacts

       R=y a c,   i=x y a,   j=z y c,

where a,c are low and i,j are distinct ordinary owners. Indeed a nonprivate member must meet two packed sides, and every remaining such side has one low and one high point. The shared endpoint of these sides must be high. The preceding paragraph rules out pendant contacts.

The low pair ac has another member. Its third point can only be x or z by maximality, so at least one of xac,zca occurs. Suppose xac occurs. This is a private page of i on xa. In P the point y must have packing degree two. Otherwise replacing i by xac would increase the number of high points without changing the support. Also xac is the **only** private page at i. Indeed replacing i by another page xat would turn j into a pendant at z with low points y,c. Its page yca would have the low tip a, which is impossible. These conclusions apply symmetrically to zca when present.

For each R buy ac and charge this purchase to an owner having the indicated sole private page. No owner can be charged twice because its page fixes the other low point, which has a unique owner, and any two owners meet at most once. Buy one private base per remaining active owner. This covers H, proving

  τ(H) ≤ (s+3b)+p+(s-u) = 2h+b-p-u.

In particular b≥p+u. Whenever **both** private pages occur for an R, skip the other owner’s private base as well. Its only page is covered and every contact R is already covered, saving one more purchase.

## Consequences of no three-high owner

Suppose b=0. Thus p=u=0 and every ordinary owner is active. For any R exactly one page xac,zca occurs. In the notation where xac occurs, the base at j must be yc. Otherwise it is zc and swapping j to its private page with tip different from a makes i a pendant with a low tip c, as in the preceding argument. Consequently there is an optimum C consisting simply of the s packed high-high sides and the s private bases. This hits every R directly.

Orient each owner i=x y a as x→y when its private base is xa, with a its unique low point. At each high point v there is at least one outgoing owner. Otherwise take the owners through v. Their high-high sides and private bases, two per owner, cover every member touching one of those owners. A missed member would have to use at least two unbought spokes at v, giving an R there, whereas every R uses a private base at v. The group is proper since if every owner contained v, their other high points could not be high. The strict residual bound therefore gives a contradiction.

## A second maximum forced by the purchases

Each bought high-high side e needs a member using no other purchase, since C is minimum. The member cannot be private at the owner of e. Hence it uses an unbought spoke of a different owner j. This completely specifies the form

        e=vy,   j=x→v with low point  a,   W_j=avy.

Here x is different from y. Every private page xat of j must have t=y. Suppose t≠y. Switching j to xat frees va and does not use ay, so W_j becomes private on the high-high side of its owner i. To avoid two private bases, the switched page must obstruct every private page of i.

If i is oriented v→y, its private base is vc for its own low point c. A page on vc cannot meet xat in a side. The bases vc and xa are disjoint and a tip on vc cannot be x or a, since vx,va were packed. If i is oriented y→v, its base is yc. There are at least three owners through v, since i,j are incoming and there is also an outgoing owner. Thus t cannot be low, as switching j to a low tip would increase the high count. The disjoint bases xa,yc could give intersecting pages only if t were y or c. Both are excluded. This proves the assertion.

Each high-high purchase therefore needs a witness provided by a different j, since j has a fixed target v and now a unique private tip y. There are equally many purchases of this kind and owners. Every owner j consequently has exactly one private page, with high tip y, and has the indicated witness W_j. Moreover any sole-purchase witness using its unbought spoke va must be that same member by the argument just given.

All W_j together form a maximum M. They use distinct high-high sides and each has its own distinct low point. The page xay of j is still private in M at W_j on ay, since xy was unpacked in P and both packings use the same high-high sides.

## The link of a low point

Fix j=x→v with low point a and tip y. Exactly three members contain a,

         xva,   xay,   avy.

There are no members on two low points. Indeed these would have to be private with a low tip or a contact R, itself forcing such a page. A member through a on neither xa nor va would have to be private on a high-high side of P. This is impossible. For a member vau with u distinct from x,y, the high-high side vu must be packed or the member would have a different private base va. It would then be another sole-purchase witness on va. Finally a member xau with u distinct from v,y would have to use the packed high-high side xu, or it would be a second private page on xa. In M that member would be private on xu, impossible because every M owner already has a private page on a high-low side. This proves the list.

Take an optimum cover containing all three sides of xva. Keep xv and replace xa,va by ay, since the displayed list exhausts the members using a. This saves a purchase, the final contradiction. Hence b≥1.

For the point bound, let m count high points. Each occurs in at least two nonpendant owners, as observed above. Thus 2m≤2s+3b. Counting low points as well yields

      |V(H)| = m+s+2p ≤ 2h-b/2 ≤ 2h-1/2.

Integrality finishes the stated bound.
