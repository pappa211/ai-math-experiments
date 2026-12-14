# The binary case with arbitrary reuse of diamond tips

Ordinary proof. This strengthens [diamonds.md](diamonds.md), removing the assumptions on the graph of tip pairs. It uses C6's blocks and a third page through a common singleton center. The separate [pseudoforest proof](pseudoforest.md) deals with three-singleton interactions under its wing restriction.

Let G be K4-free and choose k edge-disjoint blocks at packing rank k, comprising p singleton triangles and q diamonds. Each diamond has a spine edge and two nonadjacent tips. Its four other edges are wings. Assume that every exterior triangle avoiding spines and using precisely one singleton side (a contact) uses a wing. This follows if q is maximum. Suppose no diamond tip belongs to any singleton. Contact wings may use arbitrary spine endpoints and diamond tip pairs may repeat.

Let p0 count singletons with no contacts. For p3 singletons with contacts on all three sides buy all their sides as well as all sides of the p0 owners. At each one-sided singleton buy its contact side, called its base, and at each two-sided singleton buy both its contact sides. Write t for the cost to cover all triangles on three remaining singleton sides after these purchases. Then
\[
     \tau(G)\le q+2p+p_0+p_3+t.
\]
In particular p0+p3+t≤q suffices. The three-sided cost can alternatively be reduced as described below.

## The first purchases

Buy all spines. Every triangle avoiding them uses at least one singleton side, as each diamond can choose a page avoiding one specified wing. Two wings in the same triangle would require the spine or the missing edge between tips. Every contact tip is a diamond tip, outside all singleton owners. Hence a triangle on two singleton sides has a closing edge which is not a wing. We need only consider such triangles when this edge lies outside all blocks. A singleton meets a diamond in at most one vertex.

For a singleton with one contact side, called ordinary, fix a witness contact on its base xy. Its remaining sides xa,ya are spokes at respective endpoints x,y and a is their center. The center is nonadjacent to the contact tip. For a two-sided singleton, called fixed, its two contacts on different sides have different tips. The contacts are edge-disjoint and cannot replace their owner together. Therefore they demand opposite wings from a common diamond, at the endpoint shared by their contact sides. The contact at each side is unique because the wing of the other there determines the diamond and the opposite tip.

Suppose a still unpaid binary triangle has a fixed owner with retained edge xy, where y is the shared vertex with the neighboring owner. Fix the neighboring witness first. Choose the fixed contact through x when the neighboring witness uses y and through y otherwise. In both cases the two contact sides are disjoint in vertices. For opposite demands at two distinct spindles, the shared vertex y would be adjacent to both spindles and, by choice, to at least one of the two witness tips, giving a K4. Hence the witnesses are compatible. Replace the owners by them and append the binary triangle, orienting the diamonds to avoid the used wings. This contradiction excludes a fixed owner.

## A third page eliminates the opposite-spindle case

For two ordinary owners, disjoint witnesses with compatible wing demands give the same augmentation. Suppose their witnesses demand opposite pages of a diamond on distinct spindle endpoints x,u. Write the owners as xya and uza, with common vertex a. As above a sees both spindles and cannot see either tip, so a is the center of both. For the closing edge of the binary triangle, xu is already bought as a spine and xz would give a K4 on x,u,a,z. Likewise uy is impossible. Thus the binary triangle is yaz.

Its insertion and the two witness insertions leave both xa and ua free. Replace the common diamond by the triangle xua on its spine, and insert the two witnesses and yaz. The other witness legs are at y,z, so cannot meet this triangle. They cannot demand opposite wings in a second diamond with spindles y,z since yz is outside all blocks. No second opposite demand crosses x with z or y with u, since x,u already supply the unique wings through their respective witness tips. The two witnesses have distinct tips and disjoint bases. Thus all other diamonds can be oriented and we obtain four triangles in place of three, a contradiction.

Every unpaid binary triangle consequently joins two spokes xb,xa through their shared base endpoint x, and the two witness legs there coincide or use opposite wings at x. Call this a pair of spokes.

## The residual graph is a matching

Buy the unique paired spoke at each ordinary owner having just one paired spoke. Consider an owner S=xyb with pairs at both its spokes. Fix a neighbor yc at y of owner R=ywc and contact tip f. For any neighbor xa at x of owner T=xza and contact tip e, the two involved binary triangles are xba and ybc. The centers a,b,c are distinct, since a=c would force a four-clique on x,y,b,a. The outer owners T,R are distinct.

The witnesses xze,ywf of T,R must be incompatible. Otherwise replace S,T,R by both witnesses and xba,ybc. The binary triangles are edge-disjoint with closing edges outside all blocks, and the witnesses avoid both triangles. The witnesses cannot share a leg, since then z=w and e=f, making x,y,z a triangle of neighbors of e.

They must therefore use opposite wings in a diamond. The wing at x cannot be involved. The opposite would have to be at y or w. The first is impossible since xy is packed. The second would put y adjacent to both spindles x,w and to the tip f, giving a K4. Symmetrically the wing at y is excluded. Thus ze and wf are the two opposite demands.

Now the fixed leg wf determines its diamond and hence e. The endpoint z can be either spindle endpoint of this diamond. At most one is possible, because if there were two choices of z then x would be adjacent to both spindle endpoints and to e, giving a K4. Hence xz is unique and determines T. This proves that xb has at most one neighbor, and the argument is symmetric for yb.

On the owners with both spokes paired the graph of remaining pairs is therefore a matching, and buying one endpoint of each costs at most one per such owner in aggregate. All binary triangles are covered. Adding the t purchases proves the bound.

## Three contact sides

One can instead buy a set of wings hitting at least one contact of every three-sided singleton, and treat each such singleton as fixed at its other two sides. The foregoing proof is unchanged since the two witnesses can be used in packing arguments whether or not already paid. Here t must be computed for the new remaining singleton sides. One upper bound on the extra wing cost uses a triangle of diamond tip pairs for each three-sided owner. Its three distinct contact tips and three different diamonds follow from the fixed-owner argument. Split the tip vertices randomly into two parts and in each diamond with tips in the same part buy one wing at each of its two spindle endpoints. At least one such diamond exists in every triangle of tip pairs, and its corresponding contact pair uses both wings at one spindle. The expected cost is q, and it is at most q/2 if each diamond is used in these determinations at only one spindle endpoint and one buys just its corresponding wing. Alternatively choose one arbitrary wing from one contact per three-sided owner, of cost at most p3.
