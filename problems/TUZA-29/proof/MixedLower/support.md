# An optimal extreme fractional solution need not contain a successful packing

Ordinary note, 14 December 2026.

For a minimum triangle edge cover C consider a unit-capacity fractional packing x of the mixed triangles and put w_c = 1−load_x(c) on each c∈C. Optimize

    2 Σ_T x_T + τ_w(C),

where τ_w is the minimum weight of an ordinary triangle edge cover of the graph with edge set C. The latter term vanishes identically in the example below, since C is triangle-free.

**Claim.** Even an optimal extreme point may have no successful integral packing in its support. The example has 219 purchases, fractional packing value 218, and support packing number 109. The full graph has an ordinary packing of at least 110 mixed triangles, so it passes the integral test.

## Modules

A module is the complete four-partite graph with parts 0,1,2,3 of size three each. Its edges partition into nine copies of K₄. Label each part by integers modulo three and use the cliques with coordinates

    (x,y,x+y,x−y)

for all x,y. Any two coordinates determine x and y. A module needs 18 purchases. Indeed the nine cliques each require at least two, and matching its four parts in pairs and buying the edges between matched parts suffices. Every minimum has this form. The 36 remaining edges are triangle-free on 12 vertices, so equality holds in Mantel's bound. For clarity the sum of squared degrees is at most 12·36 by summing the endpoint degree bound over edges. Equality is forced by Cauchy's inequality, giving degree six at every vertex. The disjoint neighborhoods at the ends of any edge partition the vertices into two independent sets of six. Thus the remainder is complete bipartite and each of the four original parts lies wholly on one side.

## Forcing a central edge at the module minimum

Start with a central K₄ on a,b,c,d. On each of the two edges ab and bc make the following separate attachment. Call the edge uv.

Take two left modules indexed by i=0,1, each having u in part 0, and four right modules indexed by j=(j₀,j₁)∈{2,3}², each having v in part 0. For every i,j identify a single new vertex z_{ij} in part 5−jᵢ of the left module i with a vertex in part 2+i of the right module j. All these tips are distinct. There is room, since each left module needs two tips in each of parts 2,3 and each right module needs one in each. All unmentioned vertices are fresh. Use exactly the edges of the modules and the central clique. All the edge sets are disjoint.

Suppose every module is covered at cost 18. For each i let jᵢ be the number of the part matched to 0 on the left if it is 2 or 3, and choose jᵢ=2 if 0 is matched to 1. At the resulting column j neither edge u z_{ij} is bought. Thus if uv were not bought the two triangles u v z_{ij} would force the right module j to match its part 0 to both parts 2 and 3. This is impossible. Hence both ab and bc are bought whenever all modules cost 18.

## A triangle-free optimum

In every module buy between parts 0,1 and between parts 2,3. In the central clique buy ab,bc,cd. Call this set C. Every module triangle has one purchase. Every central triangle has one or two. For triangles not internal to these pieces, an unshared vertex cannot occur because all its neighbors belong to its own piece and no other piece joins two of them. The shared vertices in an attachment are u,v and its tips. Edges between tips occur only within a row or column, and then only between different labels 2,3, so all these edges are bought. A triangle among tips would have to lie in one row or column, where the tip graph is bipartite. Every tip spoke to u or v is unbought. Thus triangles using uv and a tip, or one endpoint and two adjacent tips, have exactly one purchase. Attachments at different central edges share only one vertex. This proves that C covers and is triangle-free.

There are twelve modules. The cost is 12·18+3=219. Lower cost would require a minimum in every module and exactly two purchases in the central clique. The forcing argument requires ab and bc, whereas two edges covering a K₄ must be disjoint. Thus C is minimum.

## The obstruction and its limit

All graph edges partition into the 109 indicated cliques. Assign weight 1/2 to each of the four triangles in each clique and zero elsewhere. This saturates every edge. Hence the total packing weight 218 attains the capacity bound |E|/3, and all triangles are mixed. It is an extreme point. Any two-sided convex decomposition must keep the same zero coordinates and all edge saturations. Within a K₄ these equations require every two distinct triangle weights to sum to one, forcing every weight to be 1/2.

In this support at most one triangle can be chosen per clique. Thus `2|M|+τ(C∖E(M)) ≤ 218` for every supported packing M. Leaving the support is easy. Take any triangle u v z_{ij} from an attachment. Its three edges belong to different indicated cliques. In each touched clique choose a triangle avoiding the one used edge, and in every other clique choose any triangle. This gives 110 triangles.

The example rules out extraction confined to an arbitrary optimal extreme support. It does not rule out choosing a different optimum or using global exchanges.

## A separate minimality caution

Already K₅ has a bad **feasible** fractional support while satisfying several necessary conditions from a least failure. Take C to consist of the internal edges of a 2+3 partition. This costs four and is minimum by Mantel's bound. Give weight 1/2 to all four triangles of the K₄ using the two-part and any two vertices from the other part. These triangles are mixed. The packing term alone reaches four. Every supported integral packing has size at most one, and the residual C graph costs at most one, so the integral test cannot succeed there. Yet every edge belongs to some minimum cover, every triangle is wholly bought in some minimum cover and deleting any triangle's edges drops the cost by three. For the last assertion the residual is a complete 2-by-3 bipartite graph plus the edge on the two-part. This feasible point is not asserted optimal. Nor is K₅ a strict failure.
