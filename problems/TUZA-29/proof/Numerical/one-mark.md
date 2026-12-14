# One marked side per member, each mark used at most twice

Ordinary proof proposed for independent checking. A side means a two-element subset of the ground set. A packing shares no side and a cover buys sides. Let H be a family of triples with a fixed set of marked sides such that each member uses exactly one mark and each mark belongs to at most two members. All remaining sides are called plain.

**Conditional claim.** Fix a maximum packing M. Start with the plain sides of M as a proposed cover, and call another member through the mark of a packed member its mate. Assume that whenever one or two currently missed mates replace their packed partners compatibly, no currently hit mate of a member *remaining in the packing* becomes missed by the new plain sides. Then there is a cover using only plain sides of size at most 2|M|. The extra hypothesis can fail for a prescribed packing, as shown below. Its availability for some maximum packing remains open here, including in the case of exactly one side of degree two per member. There is no claim here of strict inequality or of the rank jump.

## A partial orientation

In a finite simple graph B suppose that at each vertex some pairs of incident edges are forbidden to enter together, and that the forbidden pairs at that vertex are disjoint as pairs of edges. There is a partial orientation, with each edge used at most once and each vertex having at most one outgoing edge, satisfying all the prohibitions, in which the tails cover all edges of B.

Take a maximum-cardinality partial orientation satisfying the outdegree and prohibition conditions. Suppose u,v have no outgoing edge and are adjacent. Consider the original in-tree of v consisting of all vertices reaching v by a directed path. Following arrows gives a unique path and there is no cycle among these vertices. Now u lies outside this tree. If one can direct u→v, the maximum is contradicted. Otherwise exactly one current incoming edge x→v is its forbidden partner. Replace x→v by u→v. This preserves the cardinality and constraints, and v,x now have no outgoing edge. Repeat the same operation trying v→x. Each new head is a child in the original in-tree, and its incoming edges have not yet been changed. At each step the proposed edge between vertices without outgoing edges is unoccupied. A finite descending path reaches a vertex where the new arrow can be added without displacement, a contradiction.

## The graph of possible replacements

Start with both plain sides of every packed member. Call these plain sides packed, and the other plain sides free. Every missed member must be the other member through the mark of a packed member, by maximality. Write I for the indices with such a missed member. For i in I use the notation

    Pᵢ = a b c,    Qᵢ = a b d,

where Pᵢ is packed, Qᵢ is missed and ab is the mark. The free plain sides ad,bd of Qᵢ correspond respectively to the packed plain sides ac,bc of Pᵢ. Use the free sides as vertices of B with one edge ad—bd for each Qᵢ. This graph is simple, since two distinct sides determine at most one member.

For an arrow ad→bd pay ad and omit ac. Apply the same correspondence for the other direction. Each paid free side is used as a tail at most once, and the cost stays at 2|M|. All packed members remain hit, and a partial orientation whose tails cover B hits every Qᵢ.

A member R with exactly one packed plain side cannot be missed either. If that side ac is omitted, the corresponding choices are Pᵢ=abc, Qᵢ=abd, with ad paid. Suppose R differs from Pᵢ. If R does not share a plain side with Qᵢ, replacing Pᵢ by Qᵢ leaves both of its plain sides free. In that case it can be appended unless its mark is used by a remaining packed member. The latter possibility contradicts the extra hypothesis since R was originally hit. So R must contain ad or bd. Only ad can occur together with ac, and ad is paid.

## Checking the two omitted sides

Suppose R uses two omitted packed plain sides, from Pᵢ,Pⱼ. It cannot be one of these members. The two corresponding Qᵢ,Qⱼ must share a plain side. Indeed if not, they could be inserted together and R would now have both plain sides free. As above, R could be appended unless its mark was used by a remaining packed member, and this exception is ruled out by the extra hypothesis. The shared plain side makes i,j incident in B.

If Qᵢ,Qⱼ have the same tip (the point off their mark), their marks share an endpoint a. Then Pᵢ,Pⱼ meet exactly at a since they are packed. The plain sides of R must both use a, hence correspond to the same shared vertex of B. For both omissions the two arrows would have the same tail, impossible.

Otherwise write

    Pᵢ=y a c,    Qᵢ=y a x,     Pⱼ=x b f,    Qⱼ=x b y,

with marks ya,xb and shared free plain side xy. The letters x,y,a,b are distinct. In particular a=b would make Qᵢ and Qⱼ the same member, using two marks. The only possible common point of Pᵢ and Pⱼ is c=f. Indeed c=b would put the free side yb in Pᵢ, and f=a would put the free side xa in Pⱼ. They must have a common point, so c=f. The two plain sides of R therefore join c to one of y,a and one of x,b. Of the possible marks yx,yb,ax,ab only ab is not already known to be plain. Thus R can only be cab with plain sides ca,cb. The two arrows that omit these sides are ax→xy and by→xy.

At xy forbid these two incoming edges together whenever the respective P members have the same point off their marks and their mates have opposite tips as above. The forbidden pairs at xy form a matching. For each fixed c there is at most one Pᵢ using yc and at most one Pⱼ using xc, by packing. Each candidate edge determines c. The partial orientation lemma now proves the conditional claim.

## What is missing

The conditional proof may fail to cover an originally hit mate of a third packed member. After the proposed swap that member's mark still blocks an augmentation. For example on distinct letters a,b,c,d,x,y use four members abc, abd, acx, axy with marks ab and ax. The packing abc,axy is maximum, because two marks cover the family. Initially abd is missed by the packed plain sides and acx is hit. Replacing abc by abd makes acx missed. The arrow ad→bd in the construction omits ac and thereby misses acx. The other arrow works on this example, so it refutes automatic stability and does not refute the unrestricted numerical inequality.

Equivalently the plain-side cover number is the ordinary vertex-cover number of the graph whose vertices are plain sides and whose edges are members, colored by their marks. A packing is a matching with distinct colors. In a smallest strict failure of the plain-side inequality every color occurs twice and deleting any edge lowers ordinary cover number by one. Indeed the cost must be 2h+1 by single-edge deletion. Deleting any two vertices keeps matching rank h because the residual covering cost is at least 2h−1 and the inequality holds on every proper subfamily. A singleton color would therefore permit an augmentation. Deleting both endpoints of an edge together with one endpoint of its color mate reduces rank by at least one, since a maximum avoiding the first two would have to use the mate. The residual thus has cost exactly 2h−2 and rank h−1 by proper-subfamily minimality. The geometric constraints matter. An abstract four-clique with opposite edges paired as colors has rainbow matching number one and ordinary cover number three.

A transfer to unrestricted triple families is absent. In particular splitting a side of multiplicity d into d port vertices and placing an auxiliary pair of same-color edges on each consecutive pair of ports, with a private other endpoint on each edge, enforces the intended packing capacity but loses cover cost. One can use all d−1 colors while leaving any chosen port exposed by directing a path away from that port, and using s≥1 ports externally leaves just d−s usable auxiliary colors. The auxiliary graph has ordinary cover cost d for d≥2 since it is a union of d stars. It would need cost 2(d−1) to transfer a tight bound by this addition alone. This obstruction already occurs in the abstract colored-graph model.
