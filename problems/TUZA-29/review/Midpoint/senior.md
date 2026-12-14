# Midpoint independent strategic assessment

Ordinary reasoning, TUZA-29, 14 December 2026. These new deductions have no independent audit. I found no contradiction from the accumulated restrictions and no candidate resolution. This assessment is selective, not a second audit of every archived proof.

## The shortest route I would pursue

Keep the actual parent and the option of changing the old cover and packing independently. Fix x, X=N(x), n=|X|, F=G−x, J=F[X], h=ν(F), t=τ(F), s=2h−t. Use α, μ for graph independence and ordinary matching. The following formulation separates two integer optimizations on the same vertices.

    I = max over covers C of F of α(J−C) − (|C|−t)
    Q = min over packings P of F of n−2μ(J−E(P)) + 2(h−|P|).

Indeed the unbought spokes to x are an independent set in J−C and the triangles packed through x are a matching in J−E(P). Consequently τ(G)=t+n−I and 2ν(G)=2h+n−Q. The goal is Q≤I+s. It suffices to get just one C,P meeting this comparison at one x. C can be nonoptimal and P need not maximize old rank. No minimax exchange is involved.

A strict edge minimum has Q=I+s+1 at **each** x. This yields a common test for the restrictive effects of a large active graph and of packed old edges. Pick any maximum P in F and any old optimum C, independently. Write K=J−E(P). Choose a Tutte–Berge barrier S, meaning that the odd components D_i of K−S number q=n−2μ(K)+|S|. For **every** choice R of one vertex per odd component, A=(J−C)[R] is triangle-free, all its edges lie in E(P), and

    vc(A) ≥ q − α(J−C) ≥ s + 1 + |S|.

Thus at least this many distinct packed triangles have unpurchased edges in A, since one triangle contributes at most a star there. Averaging independent uniform representatives gives the necessary count

    Σ_{i<j} |(E(P)−C) ∩ E(D_i,D_j)| / (|D_i||D_j|) ≥ s+1+|S|.

Here E(D_i,D_j) means pairs across these vertex sets. The argument uses only the displayed barrier identity. The elementary version needs no matching theorem. For any maximum M in K and its unmatched set U, every edge of J[U] lies in E(P) and vc((J−C)[U])≥s+1. For arbitrary P,C subtract 2(h−|P|)+|C|−t from either lower bound. The strong quantifiers on P,C permit new tie-breaks.

Choose P among maximum F packings maximizing μ(K). For any corresponding M, **every edge of J[U] is compulsory in Y=F−M**. Indeed ν(Y)=h, and if a maximum avoided one such edge, it would be an old maximum exposing that edge and all of M. In particular a P triangle wholly in U cannot have a private alternative in F, meaning a different triangle touching just one packed edge there. Such a switch misses M and frees an edge in J[U]. For an owner with two vertices in U and one outside, any private alternative off its U-U base must use the M-mate of the third vertex as its tip, or the same argument works.

The unresolved comparison is between the expense of covering these compulsory rims and the slack in F. In general 2ν(Y)−τ(Y) can exceed s by |M|. Also simultaneous compulsory use of a set does not imply additive rank loss on its subsets. If h+|M|=ν(G), every matching B in J[U] does have ν(Y−B)=h−|B| by appending M and B, but the slack mismatch remains. A useful first attack is to choose barriers, expose alternative unmatched vertices and study all the resulting compulsory edges at once. The difficult case is many singleton components and a nonbipartite graph of packed rims. A proof only when some maximum misses x still needs a reason such an x exists. The exact Q formulation keeps the price of sacrificing old rank.

## Which bets justify time

* The separated inequality in B/aug would finish immediately. A proof just for an uncovered link of one optimum suffices, and allowing the full link in the packing side is weaker still. In a least failure of the stronger inequality all active edges are individually optimally purchasable, so changing the old cover genuinely matters. At vc(A)=μ(A)+1 every maximum matching M leaves F−M tight. Removing one edge from M to obtain B, the old graph F−B has slack one and **every** possible last matching edge is compulsory. This follows from τ(F−B)=t−|B| and ν(F−B)=p−|B| by restoration and the rank cap. On an odd cycle the two adjacent last edges appear in this situation. Larger gaps need a new argument. I would avoid an unrelated classification of free-edge tight pairs.
* The other direct route is the three tight graphs in B/overlap. One compatible restoration for a single triangle or the universal assertion in A/01 finishes. A theorem about disjoint compulsory edges alone leaves simultaneous payment at every remaining codegree. Flow closure does not insert triangles. Keep the shared residual and vary its covers if using this route.
* The reviewed overlap-three theorem is a genuine advance. Its branching and clique arguments have explicit multiplicity costs. Even replacing three by any fixed number leaves unrestricted multiplicity. The bounded-exchange examples require using some additional genuinely global feature. The incidence cycles and books of TUZA-28 do not bound the remaining obligations at high multiplicity. Likewise a cheap rank-two remainder leaves potentially one excess purchase per deleted triangle. The rank-one component restoration still needs a decomposition and rank transfer.
* The mixed packing plus red residual inequality would finish directly. The chain examples explain why dropping the red term fails. The numerical jump would finish a broader family classification, and full integral labelled representation would finish via a stronger demand. Neither fractional mass nor pure criticality supplies these missing steps. The joined homology route still needs a joint estimate sensitive to actual cost. I see little reason to keep testing separate bounds, prescribed projections or additional examples that obstruct only a local recipe.
* The ordinary strict graph, a minimum for equality classification, a separately minimized defect-one core and the critical triple-family minimum cannot exchange their strongest restrictions. In particular the first requires tightness at each single triangle deletion while the critical tight minimum has positive slack there. I see no supported combination giving a contradiction.

The priorities proposed at that stage were the pivot comparison with all costs retained, compulsory-edge exchanges, direct simultaneous restoration and mixed packing with the red residual. These were research suggestions at the pause.
