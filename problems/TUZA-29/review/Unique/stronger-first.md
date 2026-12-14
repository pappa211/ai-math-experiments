# Independent stronger-claim attempt

I tried to produce counterexamples using omissions in five-point blocks and cycles linking three different blocks. The following argument rules them out. Written without opening any mathematical notes except my own first attempt.

Let T=abc be bad with R=R(T) a pair-shadow disjoint union of the indicated blocks, and τ(F)=2n−1. The upper bounds on block covers in my first attempt give τ(R)≤2ν(R), so equality and ν(R)=n−2 follow as before. Call the three sets of outside points
A={x | bcx∈F}, B={y | acy∈F}, C={z | abz∈F}.
Each is nonempty. Say a spoke ix is active if in the shadow of R.

## Spoke classes

For each i in T partition the outside points into classes [x]_i as follows.

* A block with apex i has all its leaves as one class.
* A five-point block with an omitted iUV gives one class consisting of the two remaining points. If both omissions use i the classes are disjoint.
* All other points are in singleton classes.

These assignments are unambiguous since each active spoke lies in one block and all blocks are complete in shadow. For distinct x,y there is a maximum packing of R avoiding ix,iy precisely if the classes differ. The construction is in my first proof. For the converse in a five-point block the two packed triangles use all five points, so avoiding ix,iy forces iUV. For distinct i,j each i-class intersects each j-class in at most one point, as their blocks cannot share a pair. A singleton may be active or inactive.

For every class L at i, all spokes iL except any designated one can be put into a minimum cover of R. All of iL can be included at cost at most one extra. If L is from a five-point omission both spokes fit into a minimum cover by grouping the two points with i in the three-point part of a partition. Choices at distinct i are independent. Also, two spokes from distinct nonsingleton classes at i can be included simultaneously in a minimum cover, one per class. If they belong to the same block, this must be a five-point block and the same partition construction works.

## Tripartite graph

Take three parts indexed by a,b,c, with one vertex for each corresponding class. Draw an A edge from [x]_b to [x]_c for each x in A, and similarly B edges between a,c and C edges between a,b. There are no parallel edges by class intersections. There cannot be three vertex-disjoint edges of the three different types. Such edges give distinct outside points, and the three wings bcx,acy,abz could be packed together with n−2 members of R by avoiding the two spokes at each i independently.

Two facts follow from the cover budget.

1. At any i, one vertex cannot meet all edges of both incident types. Otherwise include all its spokes at cost at most one extra, and add the opposite pair of T.
2. If all edges of one type, say A, meet a single vertex L at b, then A=L, and L is either an entire odd-star class or an inactive singleton. Indeed a minimum cover containing every b spoke of A, together with ab,ac, is impossible. The class cover observations give the assertion. All cx with x in A must be inactive as well, since one such spoke would allow omitting precisely bx while covering the rest at minimum cost. This argument applies to either endpoint and all types.

Some type must contain two disjoint edges. Otherwise each type is a star by bipartiteness. For distinct outside points two edges of different types would then be disjoint. At their shared part either one uses an inactive singleton by fact 2, or both have centers in that part, which are different by fact 1. Thus distinct representatives for A,B,C are impossible. Two singleton types cannot be equal by fact 1. If their union has at most two points then every type is a singleton, since all sizes in fact 2 are odd. This forces two equal singletons. These are exactly the obstructions to three distinct representatives for nonempty sets.

Assume A contains disjoint edges at x1,x2. Write b_i=[x_i]_b, c_i=[x_i]_c for i=1,2. Whenever a B edge and a C edge are disjoint, their c and b endpoints must be c_1,b_2 or c_2,b_1 to obstruct both A edges. There exists at least one such disjoint pair by fact 1.

Every B edge has c endpoint c_1 or c_2. Otherwise its a endpoint meets every C edge. Another B edge must miss that a endpoint by fact 1 and now forces all C edges through the same b_i. Thus C is a single point, say t. Fact 2 makes its a and b classes inactive singletons, whence t=x_i. The offending B edge through [t]_a must use t, contradicting its c endpoint. The roles of B and C can be interchanged.

Let B_i be the points of B using c_i, and C_i those of C using b_i. When both B_i,C_i are nonempty all their edges must have the same a endpoint, for otherwise the other x would complete a disjoint triple. Thus in this case both B_i and C_i consist of one point each. The following exhausts the possibilities up to symmetry.

### B=B_1, C=C_2

Fact 2 gives B=c_1, C=b_2 as full odd-star classes or inactive singletons. Since there exists a disjoint B,C pair, A is contained in c_1∪b_2. If these classes overlap at t, cover c_1 and b_2 except their respective t spokes at minimum cost, then add ab,ct. Thus the classes are disjoint.

If some t of c_1 is missing from A, cover all of b_2 at cost at most one extra and c_1 except t at minimum cost, then add ac. This contradicts the budget. The same argument works if bt is active even when t belongs to A, by including bt in a minimum cover outside the b_2 class block. Indeed b_2 is a full odd-star class or inactive singleton. By symmetry A=c_1∪b_2 and the only active spokes over these sets are those of their designated stars. The a spokes are inactive by fact 2.

### B=B_1∪B_2 with both nonempty, C=C_2

Fact 2 gives C=b_2. As both B_2,C_2 occur, each is a singleton. Thus C={x2}, its a and b spokes are inactive, and B_2={x2}. Every B_1 edge is disjoint from the C edge, so A⊆c_1∪{x2}.

All spokes over x2 are inactive. If cx2 were active, include it at minimum cost, add all c_1 spokes for at most one extra and include ab. To check simultaneous cost, the only possible shared block with a nonsingleton c_1 would be a five-point block. There one may include cx2 and one c_1 spoke at minimum cost before adding the other.

If A∩c_1 can be covered via b,c spokes at minimum cost, add ac,bx2. If B_1 can be so covered via a,c spokes, add bc,ax2. Both are impossible. Consequently A∩c_1=B_1=c_1, again a full odd-star class or inactive singleton, by the same argument as fact 2. Both other spokes at each of its points are inactive. This is the preceding configuration with a fourth face on the x2 cone.

### All B_i and C_i occur

Write B_i={y_i}, C_i={z_i}, with [y_i]_a=[z_i]_a. The two a endpoints differ by fact 1. Using both disjoint B,C diagonals gives A⊆(c_1∪b_2)∩(c_2∪b_1)={x1,x2}.

If neither triple of points (x_i,y_i,z_i) is constant, each x_i lies in a nonsingleton b or c class. Choose a spoke from such a class at each x_i. The two choices fit simultaneously into a minimum cover, even if they use the same letter, by the class observations. Adding ab,ac contradicts the budget.

Suppose then that one index has all three points equal. At the other index, if the three points differ in any way, at least two of the relations x_i∼_b z_i, x_i∼_c y_i and y_i∼_a z_i join unequal points. Use spokes from two such relations at distinct letters to hit two different wings at minimum cost. If the other index is constant but has any active spoke, that spoke also hits two wings at minimum cost. In either situation add the T pair of the third wing type and the common spoke of the first two types at the constant index. This covers F at cost at most 2n−2. By interchange of indices both must be constant with no active spokes. This gives the fourth face on both three-leaf cones.

## Result and converse

Relabeling a,b,c, the active family is exactly two apex cones at a,c on {b,c}∪X and {a,b}∪Y, with X,Y disjoint nonempty odd outside sets and optional fourth faces when the corresponding outside set has size one. Indeed the full star classes supply precisely their residual cones, and all spokes used by the wings outside those cones are inactive. Every other R block has shadow disjoint from this active family. The argument required the decomposition for R(T) only.

Conversely, with |X|=2r+1, |Y|=2s+1 the active packing number is r+s+2. Take one wing abx and one bcy with x∈X,y∈Y, and the residual matchings leaving x,y unused. Three wings cannot accompany a full residual packing. For a wing acz with z in X, a compatible ab wing must use the optional fourth face on the Y cone, hence Y is a singleton and a compatible bc wing must use the optional X face. Then X too is a singleton and there are only two outside points. The case z in Y is symmetric. The cover number is 2r+2s+3. Each cone separately needs twice its packing number (omitting k apex spokes costs at least all pairs of the k omitted leaves), and the only pair lying in both shadows is ac. If a fourth face is included, ab and bc may also lie in both shadows, so this last overlap argument needs care. Instead use the two underlying cones without their optional faces. Their shadows already share all three T pairs, but any shared cover pair other than ac is a leaf pair of one cone. The following direct count resolves this issue.

For a fixed selection of k of ab,bc,ac, each ordinary residual star needs its base 2r or 2s pairs. If both apex T pairs of one cone are selected this suffices for its wings. If at least one is absent, a minimum residual cover alone cannot hit the corresponding entire wing class, since it must omit some apex spoke and cannot contain any unused leaf-to-T pair. Thus at least one additional outside pair per such cone is required. All outside pairs of the two cones are disjoint. For k=1 both cones require one extra, for k=2 at least one does, and k=3 suffices. A cover must hit T, so k=0 is impossible. The resulting lower bound remains valid with either fourth face present, and selecting all three T pairs covers any optional faces.

For full triangle families of graphs the two cones necessarily reduce to complete four-point families. All leaves of any cone are mutually adjacent. With more than three leaves, taking two outside points in the same cone with the other nonapex T point b produces an extra triangle meeting the cone shadow. This is forbidden by the decomposition. With three leaves the fourth face is mandatory. The active core is therefore the two four-cliques sharing T, equivalently the triangles of K5 minus one edge. Inactive block components under full triangle closure are K4 or K5 since all block shadows are complete.
