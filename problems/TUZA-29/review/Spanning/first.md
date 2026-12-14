# Spanning and residual claims, independent first pass

Reviewed the supplied statements with B/canonical-lift.md only among research files. Ground vertices mean the union of the family. This is ordinary reasoning, independent of proposed proof paths. I use the allowed blocks including optional extra faces.

## Ground connectivity and spanning

Take any maximum M. Every family member meets some packed pair. Group the members according to the ground component of that pair in M. Two packed pairs in one member share a vertex, so the group is unique. Each group has rank exactly its number of packed triples, by adjoining the packed triples of all other groups. If there are multiple groups, the proper inequalities force each group tight and their costs additive. A shared pair between two groups then saves one by choosing optimum covers buying it in both groups, possible by the block description. This contradicts pair connectivity.

Splitting each vertex along its link components preserves all pair incidences, and each allowed block survives intact, since its links are connected (on five points a complete four-graph less at most two edges). Thus one may argue on split vertices.

Choose M maximizing ground support among maxima. Let A consist of the vertices of packed degree at least two. Each unused u has link contained in the packed pairs. For xy in its link with packed xyz, exchanging xyz for uxy shows z is a packed leaf. If x is also a leaf, codegree at least two of ux forces uxz, since xy and xz are the only packed pairs through x. The same exchange would make y a leaf as well, impossible by connectivity and k>1. Thus x,y belong to A, and the move preserves A and the set of packed pairs inside A.

Starting with this packing, consider all packings reachable by the same moves. Each move preserves the triples with three vertices in A and changes only the leaf assigned to a fixed pair in A. Let D be the set of all vertices ever unused. The link of every element of D consists of fixed packed pairs in A whose assigned leaf can become unused. Let S be all such pairs appearing in these links. Every originally assigned leaf at a pair in S belongs to D, by exchanging there (or it already changed at some earlier step). Thus S covers all members through D, and all remaining members after buying S avoid all pairs in the |S| corresponding original packed faces. This gives cover cost at most |S| + 2(k−|S|) by the proper inequality, a contradiction when S is nonempty. Hence M spans.

## Residual decomposition

Remove T and all members sharing a pair with T. The same grouping as above, using M minus T, applies to the remaining family. The cost is at least 2k−3, so the sum of deficits of groups against twice their ranks is at most one. In a tight group Q every block B of rank r contains r packed faces and therefore at most one vertex outside Q. A five-point block uses all five vertices. No block has two terminals (points of T), by its complete shadow.

The following removal test is useful. The family F without the faces of B must have rank at least k−r+1. Otherwise its inequality and that of B force both tight with additive costs, impossible since connectedness gives a common pair affordable in optimum covers on both sides. Consequently some packing of the outside cannot be extended by r faces of B.

All outside contacts with the shadow of B are via a terminal z of B, or via a point p of B in a different ground component. Indeed another residual group uses a packed pair inside that other group, and the rest of the tight group is shadow disjoint. In a cone of rank at least two choose two leaves away from z,p. Their pair has codegree one, impossible. The three-leaf cone is likewise impossible with at most one contact point. In a complete four-set with at most one contact point, a face avoiding the point contradicts the removal test.

For a five-point block the only contact is through z. An outside packing has at most two contacts, on pages zaw and zbv for T=zab. If two such pages with distinct tips w,v exist in the block then zw,zv must conflict in B. Indeed keep the other groups' original packed faces. Any supporting block of aw or bv in Q is different from B and these supports are distinct, since otherwise it shares w,v with B. Thus one can avoid these legs and append both pages if zw,zv are avoidable. The conflicts through z form a matching by the block omissions. At least one such conflict must occur by the removal test. At most one occurs among page comparisons, since two disjoint conflicts would yield a cross comparison which is a nonconflict. Every maximum must therefore use one of this fixed conflict pair, either in B at full rank or via the outside packing which fails extension. Contradiction.

Thus only rank-one blocks with both contact points distinct survive. The outer point p is in another ground component, z is a terminal inside Q, and the packed face consists of z and two nonterminals inside Q, as claimed.

## Tree exclusion

A spanning tree with 2k+1 vertices has only star branches in tight groups, each packed leaf zxy admitting xyp with p in a different branch (a three-leaf cone centered at z would give xy codegree one). This restricts all packing trees to diameter at most four packed faces. A path on five faces makes the two branches at its central face nonstar. A full independent tree exclusion remains open in this pass.

The results are conditional structural statements and alone do not establish unrestricted Tuza.

