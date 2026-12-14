# A capacity bound for books and four-cliques

Ordinary proof, 14 December 2026. Pending independent review.

Let X be a packing of e triangles in an ordinary graph G and let B be the union of their edges. Suppose that

* a minimum cover of G contains B,
* F=G−B has triangle components (under edge sharing) that are complete four-sets or books with at least two pages, and
* ν(G)=ν(F)+e.

There is no requirement on unsupported edges of F. Write r for the number of book components. A book means triangles on a fixed edge (the center edge) and distinct tips (the leaves), with no other triangles in this component. The two ends of the center edge are its centers. A two-leaf book is called a diamond. Its five edges comprise its center edge and four spokes between its centers and leaves. The claim is

    e ≤ r.

Consequently τ(G)≤2ν(G). Indeed writing h=ν(F), each book contributes one to both quantities, each four-set contributes one to rank and two to cost, and τ(G)=τ(F)+3e=2h−r+3e. In particular the argument rules out these residuals with j=0 at any e in the ordinary strict minimum. This proof makes no use of an equality classification or maximality of e.

## Active pages and exchanges

Fix a minimum cover C of F buying all book centers (meaning the center edges), and a perfect matching in each four-set. Then C∪B is minimum in G by joint purchasability. For each base uv in B call w active when uw and vw lie in F outside C. Only such pages are called active. An omission of some bases from C∪B can be paid for by edges meeting their active pages provided triangles with at least two omitted edges are checked separately. Every base has an active tip, else omit it. Two bases of one member T of X cannot have identical singleton active lists. Otherwise omit them, buy their common spoke and keep the third base. Thus every pair of bases of T has active pages at distinct tips.

If two bases at distinct active tips in T can have all four spokes avoided by a maximum in F, their pages replace T and increase total rank. In particular for each such pair some book has all its leaves hit by the spokes. A four-set can be packed on the face omitting the single vertex of T it might contain. A book has its center edge paid, hence can be packed on any leaf whose spokes are unused. Components are independent. We also use a simultaneous exchange with two members of X, replacing them by four pages while dropping one book triangle. The pages must be edge-disjoint, with all spokes avoidable by maxima in every other component. This too would increase rank.

Call a book assigned to T if all its leaves lie in T. A book has at most one assignee, since it has at least two leaves. In a book distinct leaves cannot be adjacent in F, since that creates another triangle on a book spoke. Every vertex of T is nonadjacent in F to the other two vertices. Thus a book containing two vertices of T has those vertices as leaves. If a book has no center in T and blocks an active pair as above, every leaf hit belongs to T. If a book has a center in T, the only possible blocking is a diamond centered at the common vertex v of the two bases, whose two leaves are the two tips. Indeed each active spoke in this book must use v.

The following incidences will be counted as demands. When T has no assigned book, impose one demand at each vertex of T. When all books assigned to T are diamonds on the same leaf pair of T, impose a single demand at the third vertex. Impose none otherwise. At every demand vertex v of T, all compatible active pairs on its two arms must be blocked by a centered diamond at v. This was just proved in the first case. In the second case, to block the pair by an assigned diamond on T's other vertices, both distinct tips would have to be its centers. This would make v a third leaf, impossible.

A demand is attached to a unique diamond at v. The two arms have nonempty active lists contained in its leaf pair, with both leaves in their union. In fact, fixing one compatible choice pins the book of each of the two spokes at v. Pair either chosen tip with any different tip on the other arm. The same book must block the pair. This proves the assertion.

## Two demands at a diamond

A diamond with centers c,r and leaves x,y can carry at most one demand at c. Otherwise four arms at c would have active lists within x,y. If three or more arms have x active, omit those arms and buy cx,cy. Their other endpoints are all unpaid F-neighbors of x, so no edge between them can be unpaid in F, and every B edge between them stays purchased. This saves a purchase. The same applies to y. Otherwise all four arms are singletons, and omitting two using x costs only cx.

Call a diamond full when it carries two demands. They are at opposite centers. Suppose the corresponding members are T at c and U at r. If they have no common vertex, omit their four arms and the edge cr, and buy all four diamond spokes. This saves one. To check the removed center edge, its only F pages are those of the diamond, and a removed arm cv has some active tip i in x,y. Thus rv cannot be unpaid in F since ri and vi are unpaid. It cannot be a removed arm at r by disjointness. The remaining checks are immediate since each opposite base stays paid, and no arm at c meets an arm at r. Hence T=cai and U=raj for some common point a and distinct i,j. The members cannot coincide as cr lies in F.

The arms ca,ra have identical active lists. Indeed on x,y the condition is just that the corresponding spoke at a is unpaid in F. If singleton, omit both arms at the price of that spoke, keeping cr. Therefore both have both leaves as active tips. The remaining arms ci,rj admit distinct active tips. Otherwise both are singleton at, say, x, and buying cx,rx,ay permits omitting all four arms. The only cross-arm meeting is at a, with cr still paid. By renaming the centers and the private vertices as necessary we use

    T=cai,   U=raj,   ca and ra double,   ci uses y,   rj uses x.

In particular the two simultaneous choices of pages for expanding T or U separately are

    cax, ciy        and        ray, rjx.

Their respective outside spokes, off this diamond, are ax,iy and ay,jx. In the rest of the proof all named spokes in such pages are unpaid in F. The letter a denotes a point, not an edge.

## Simultaneous exchange at an assigned full diamond

Suppose xy belongs to a member V=xyz, and the diamond on x,y is full with the notation just obtained. The points c,r,a,i,j are all outside V. Each has an unpaid spoke into x,y and each differs from x,y. For a tip s of yz outside c,r, try expanding V by xyr and yzs while expanding T as displayed. For an expansion of U instead, use xyc and yzs. The four spokes of the diamond are used exactly once. For T the outside spokes are

    ax, iy, ys, zs,

and for U they are

    jx, ay, ys, zs.

These are each between V and its exterior. Four-sets can avoid them by omitting the sole V vertex they may contain. A book with a center in V can block only via a diamond at y on the two tips of its two y spokes. A book with no center in V can block only if assigned to V. Coincidence of outside spokes is possible only at y, by equality of those tips. These are all obstructions to the simultaneous exchange. We will use the following two consequences.

1. If this diamond is the only book assigned to V, every such s belongs to {a,i}. In fact a tip outside those two would require two different diamonds containing ys, one with second leaf i, one with second leaf a. By exchanging the roles of x,y and T,U, each active tip of xz outside c,r belongs to {a,j}.
2. If the only other book assigned to V is a diamond on x,z, the first conclusion s in {a,i} still holds. Such a second diamond cannot block the T exchange, since this would require a,s to be its centers, and y is a common F-neighbor of both. If s differs from a, the pair of active pages xya, yzs also forces a diamond at y with leaves a,s. Indeed the assigned x,y diamond misses the x leg, and the x,z diamond is excluded by the same third-leaf argument. Thus s different from a,i would require incompatible diamonds on ys in the T exchange and the pair comparison.

In these assertions it suffices that the specified other book cannot block the exchange being used. In particular the second assertion uses the T exchange only.

## A uniquely assigned diamond cannot be full

Suppose it is, using the notation above. At z there is a demand as explained earlier. Write P,Q for the active tips of xz,yz. They are subsets of a common two-set, admitting distinct choices. At least one tip outside c,r occurs, else z is a third leaf. By the first consequence above, an outside tip in P other than a must be j. It cannot be in Q as i differs from j. Consequently rj has only x active, since yj unpaid would put j in Q. If P is the singleton j, buying xj permits omitting rj and xz. If P={j,p}, then Q={p}. Buying xj and zp permits omitting rj,xz,yz, again impossible. Here rj is disjoint from the two V bases. The same argument excludes i from Q.

The only outside tip is thus a. It belongs to both lists because ax,ay are unpaid. A second tip must occur in c,r, so z is an active third tip of ca or ra, a contradiction.

## Two assigned full diamonds on different pairs

Consider a V=xyz with just two assigned books, full diamonds K on x,y and L on x,z. Apply the full-diamond notation to K as above, and write b for the point playing the role of a for L. The centers of K and L are all distinct since the diamonds share x as leaf. If a=b, four different arms, joining that point to all four centers, have their active lists within x,y,z. Buying its three spokes to x,y,z lets us omit all four arms, since every one of the four centers is an unpaid F-neighbor of x. This saves one. Hence a differs from b.

Compare xya and xzb. Neither assigned diamond can block, since a and b are outside the respective center pairs. Consequently x is a center of a diamond with leaves a,b. In particular neither a nor b can be a center of K or L, by uniqueness of the component containing ax or bx.

Let S be the active tips of yz. No center of K lies in S. Such a point would also be an active tip of xz outside the centers of L. Comparing that page to xya as just done would force a diamond centered at x on a and that point, impossible. Likewise no center of L lies in S.

Each s in S outside a,b forces diamonds centered at y on a,s and at z on b,s by the second consequence. In particular any other member of S must be in {a,s} and in {b,s}, so S={s}. The same consequence forces s=i in the notation for K. But ix cannot be unpaid in F, else i is an active xy tip outside K's centers and comparing it with xzb would put i in {a,b}. Thus ci is singleton at y, and buying iy would allow omitting both ci and yz. This excludes s.

If S contains both a and b, the second consequence with s=b forces i=b, so T=cab. Applied to L with s=a it likewise gives a member containing ab with a different center, impossible in X. Thus, after interchanging y,z and their data if necessary, S={a}.

Now apply the second consequence to L with s=a. It forces a member W=dba for a center d of L, whose arms da,db both have active lists exactly x,z. Indeed ax,az,bx,bz are unpaid in F. We have a diamond centered at z on a,b from the comparison xzb,yza, as well as the one at x. Both are assigned to W. No book assigned to W can include d as leaf, since both its centers would give active tips on da or db and x,z are nonadjacent in F. Thus the books assigned to W are all diamonds on a,b. In particular W has a demand at d. Distinct V of the type in this section give distinct W, since its unique demand and its two active tips determine x,z, whose pair belongs to only one member V of X.

We claim W either has at least three assigned books or one assigned book is not full. Suppose instead that its only assigned books, the diamonds with centers x,X' and z,Z' on the same leaves a,b, are both full. Use the preceding full-diamond description at the former. Its common point h has both legs ha,hb unpaid in F. Unless h is one of z,Z', compare abh and dax. These have different tips and cannot be blocked by either assigned diamond. Nor can a diamond at a block the pair, since ax belongs to a diamond with a a leaf. Hence h is z or Z'. It cannot be z since xz belongs to V, with at least three active tips, whereas xh has just two. Thus h=Z'. Symmetrically the common point for the other diamond is X'.

The demand arms X'Z' thereby belong to a single member X'Z'p with demands at both X' and Z'. Its two arms towards p have identical active lists within a,b, because the spokes from both centers to a,b are unpaid. They cannot be identical singletons, so both are double. The third arm is double as well. No book can be assigned to this member, since its centers would have to be a,b, nonadjacent in F. Hence the demand at p gives a third diamond on a,b, proving the claim.

## Count

For each member T, let d be its demand count, q the number of diamonds assigned to it, g the number of other assigned books, and m the number of demands attached to those q diamonds. Consider the number

    3 − 3(q+g) − d + m.

Summed over T this is at least 3e−3r. Indeed every unassigned book contributes at most two demands, so its omitted term from the full count would be at most −3+2.

When q+g=0 the displayed number is zero by d=3. For g positive it is nonpositive by m≤2q. For q=1 and g=0, we have d=1 and m≤1 by the unique-assignment argument. For q≥3 we have the upper bound 3−q−d. For q=2 and g=0 on a repeated leaf pair the value is at most zero by d=1. The only possible positive terms are therefore +1 for the members V with precisely two assigned full diamonds on different pairs. Each such V has a distinct W as constructed above, with d=1, g=0, q≥2 all on a single pair and either q≥3 or m<4 when q=2. The term of W is at most −1. Thus the sum is nonpositive, proving e≤r.
