# Every optimum can require all-purchased triangles in a fractional assignment

TUZA-29 ordinary argument, 14 December 2026.

**Claim.** There is a finite simple graph with a unique minimum triangle edge cover C having the following property. Call a triangle red if all three edges belong to C. Even allowing every c in C to spread one unit of mass arbitrarily among nonred triangles containing c, some edge must receive total load strictly above two. A triangle's mass loads each of its three edges. This holds with arbitrarily high prescribed minimum triangle multiplicity of edges. All nonred triangles in the examples have exactly one edge in C.

Consequently any proof by two packings representing all purchased labels, or by a corresponding forest or directed assignment, needs to allow red representatives somewhere. Indeed two layers of edge-disjoint representatives have loads at most two. The examples satisfy Tuza. The argument imposes no restriction on how large a packing of nonred triangles might be if representation of the purchases is dropped.

## Parameters and the graph

Set a = 1/10000, η = 1/1000 and β = 1/100. Choose a sufficiently large even integer b, then a sufficiently large integer d depending on b, and write r = 5db. Let k tend to infinity through multiples of b. All constants including r are fixed as k grows.

Index 2r blocks by vertices of a complete bipartite graph with r vertices on either side, called the index graph. Block i has two shores X_i and Y_i, each of size k. All shores are disjoint. In each shore W choose a list of d partitions into batches of b vertices. Let J_W be the simple graph consisting of all pairs lying in a common batch of any partition of W.

* In block i take all edges between X_i and Y_i, called high edges. Within each shore W take all edges except J_W, called core purchases. Denote the sets of high edges and core purchases over all blocks by S and B, respectively.
* For each adjacent pair of blocks i,j take a perfect matching between X_i and X_j. Its edges are called matching purchases. Write A for the union of these matchings.
* For each ordered adjacent pair j,i take one partition of X_j and one of Y_i. Biject their batches and add all edges of the complete bipartite graphs on corresponding batches. Call these low edges. Require that for each Y_i the list of r neighbors j uses each of its d partitions exactly 5b times. The partitions at X_j and the batch bijections can be fixed arbitrarily.

There are no further edges. The proposed cover is C = B ∪ A. All high and low edges run between an X and a Y, so C covers. In one block the triangles are red or have one core purchase and two high edges. Between blocks every triangle consists of a matching purchase, a high edge and a low edge. Indeed no triangle meets three blocks. Between two blocks a triangle using two matching purchases is impossible by the matching property, and two low edges in a triangle would require adjacent vertices from the same independent batch.

More explicitly, a matching purchase e = xx' with x in X_i and x' in X_j has b triangles on the batch Q_i(e) in Y_i joined by low edges to x', and b triangles on Q_j(e) in Y_j joined by low edges to x. Every low edge is in exactly one such triangle. Call the pair (i,e) an incidence. This incidence designates the b high edges from x to Q_i(e).

If C is minimum, the desired mass obstruction is immediate. Every nonred representative of a core purchase uses two high edges, and each representative of a matching purchase uses one. Yet

    |S| − |B| ≤ 2r k (1+d(b−1)),      |A| = r² k,
    2|B| + |A| > 2|S|.

The first bound follows from maximum degree d(b−1) in each J_W. The strict inequality follows from r > 4(1+d(b−1)).

## Auxiliary properties

We use choices satisfying the following conditions. Their simultaneous existence is proved below.

1. In each shore W every subset P has at least
   (db/10) min(|P|, k−|P|) edges of J_W across its boundary.
2. In any Y_i, for any P of size pk, consider the proportion, over all dk/b batches counted with multiplicity, having at least b−1 points in P. For 0 ≤ p ≤ a this proportion is at most ηp. For a/2 ≤ p ≤ 1−a/2 it is at most ηa/2.
3. Each high edge is designated by at most two incidences.
4. For arbitrary subsets P_i of X_i, each of size at most ak, the matching purchases with both endpoints in their union number at most βr Σ_i |P_i|.

## Optimality

Consider another triangle cover, and let F_i consist of all unpurchased edges internal to block i. It is triangle-free. Put δ_i = k² − |E(F_i)| ≥ 0 by Mantel's inequality. This is the extra cost within the block above its core purchases.

A matching purchase e is called blocked if every high edge designated by both its incidences is bought by the new cover. Write Z for all blocked matching purchases. Every omitted matching purchase outside Z requires a separate low edge, since a low edge serves just one triangle. Hence the cost of the new cover is at least

    |C| + Σ_i δ_i − |Z|.

We prove |Z| ≤ Σ_i δ_i, strictly when the sum is positive.

### The structure within a block

Any block with δ_i > rk can pay for all its incident matching purchases, with strict slack. Ignore those blocks and all matching purchases touching them. For each remaining block, successively remove from F_i any vertex of current degree at most 2n/5, where n is current order, until none remains. Call removed vertices bad and let m_i count them.

The remaining graph is bipartite. Otherwise a shortest odd cycle has length ℓ at least five and no chords. An outside vertex has at most two neighbors there, since three or more would give cyclic gaps all at least two with some odd gap at most ℓ−4, producing a shorter odd cycle. Summing degrees around the cycle gives at most 2n, a contradiction.

The loss in Mantel's budget at a removal from order n is at least n/10−1/4, by comparing n²/4 to (n−1)²/4 plus the removed degree. The average over any initial segment of removals from 2k is at least k/11 for large k, since the average order is at least k+1/2. Thus m_i ≤ 11r, and after charging these losses the remaining budget covers the square of half the imbalance of its bipartition, plus all missing crossing pairs of that bipartition.

Orient the new bipartition to minimize the number of retained vertices switching shores relative to X_i,Y_i. Extend it to removed vertices by leaving them unswitched. Let p_i k and q_i k be the numbers of switched vertices of X_i and Y_i. Then

    p_i + q_i ≤ 1,      |p_i−q_i| ≤ √(rk)/k + m_i/(2k) ≤ a/2

for large k, since restoring removed vertices can change the imbalance by at most m_i.

Write H_i for the number of high edges between retained vertices that cross the new bipartition and are absent from F_i. In addition to these missing crossing pairs, count the pairs of J_W crossing between switched and unswitched vertices in each shore. At most m_i db of the latter are lost by restricting to retained vertices. Condition 1 gives

    δ_i ≥ m_i (k/11−db) + H_i
           + (db/10) k [min(p_i,1−p_i) + min(q_i,1−q_i)]
        ≥ m_i k/12 + H_i + (r/60) (p_i+q_i) k.                 (1)

Indeed the bracket is at least 0.9(p_i+q_i). If one fraction exceeds 1/2, the bracket is 1−|p_i−q_i|, and otherwise it equals the sum.

### Accounting for blocked purchases

First charge any blocked purchase whose incidence contains a bad vertex, either its X endpoint or a designated Y vertex, to one such vertex. Each bad X vertex occurs in r incidences, and each bad Y vertex in br, since every batch has b preimages in each adjacent block before taking the perfect matching. This costs at most br m_i per block, strictly below m_i k/12 if m_i>0.

Among the remaining blocked purchases, charge any with at least two designated high edges at one incidence crossing the new bipartition to that block. Those crossing edges are missing from F_i. By condition 3 each such edge is counted at most twice, so this costs at most H_i.

Consider a still uncharged blocked purchase. At either incidence all but at most one designated edge have both ends on the same new side. Thus if the X endpoint is unswitched, at least b−1 members of the designated batch in Y are switched. If the endpoint is switched, at least b−1 members are unswitched.

In a block i with max(p_i,q_i) ≥ a, we have a/2 ≤ q_i ≤ 1−a/2. Condition 2, applied to the switched Y set and its complement, bounds the proportion of batches meeting either test by ηa. Over all incidences at i each batch of each partition occurs exactly 5b² times. This follows from the 5b repetitions of the partition and b endpoints per batch in each matching. At most ηa rk ≤ ηr(p_i+q_i)k incidences meet either test there. Charge every purchase touching such a block to one of those incidences.

In each other block, the test at unswitched X endpoints holds for at most ηq_i rk incidences, by condition 2 again. Charge purchases having such an endpoint to one such incidence. All remaining purchases have both X endpoints switched in blocks with p_i < a. Condition 4 bounds their number by βr times the sum of the switched X counts in these blocks, taking the empty set in other blocks.

Since η + β < 1/60, (1) pays all charges. There is strict slack if any block was ignored, any vertex was bad, or any fraction p_i or q_i was positive. If none of these holds then all high edges cross the unchanged partition. Every blocked purchase now uses b missing high edges at each incidence. Condition 3 yields |Z| ≤ Σ_i H_i / b ≤ Σ_i δ_i / b. This proves strictness whenever Σ_i δ_i > 0.

For equality we therefore have every δ_i zero, all partitions unchanged and F_i exactly the complete bipartite graph in block i. Omitting a matching purchase now requires 2b distinct low edges, each serving no other purchase. This precludes equality unless the new cover equals C. Thus C is the unique optimum.

## Simultaneous existence of the auxiliary choices

Take the d partitions in each shore independently, by uniformly permuting positions in k/b fixed batches of size b. First expose all partitions, and fix the required batch bijections. Then take the perfect matchings independently and uniformly. We use that if a probability bound for each fixed subset of size t is multiplied by the number of such subsets and the resulting bound is at most f(t/k)^t, with f uniformly less than one and tending to zero at zero, the sum tends to zero. Indeed split off a fixed finite initial segment and bound the tail geometrically. There are a fixed number of blocks and shores.

**Condition 1.** In each partition decompose every batch clique into b−1 perfect matchings by the same fixed rule on its positions. Such a rule is obtained by placing b−1 points on a cyclic group and pairing points equidistant from a chosen center, pairing that center with the last point, and varying the center. At each matching index the d partitions give d independent uniform perfect matchings of the whole shore.

Fix P of size t=pk ≤ k/2, positive. For one index let L count matching pairs internal to P across these d matchings. In a given partition the probability that any h prescribed position pairs of this index lie wholly in P is at most p^(2h), by sampling without replacement. Independence across partitions and expanding products therefore give for λ>0

    E exp(λL) ≤ (1+p²(exp(λ)−1))^(dk/2)
               ≤ exp((exp(λ)−1) dtp/2).

With λ = log(3/(4p)), the probability of L ≥ 3dt/8 is at most

    [(4p/3) exp(1−4p/3)]^(3dt/8).

After multiplying by (e/p)^t this is summable as above for sufficiently large d. The bracket is increasing up to p=1/2, strictly below one there and O(p) near zero. Thus each index contributes at least dt/4 crossing pairs simultaneously for all such sets. The probability that any fixed pair occurs in at least three partitions is at most binom(d,3)((b−1)/(k−1))³. Summed over all pairs this tends to zero. Consequently at least (b−1)dt/8 ≥ dbt/10 distinct pairs cross for sufficiently large b. Apply also to complements.

**Condition 2.** Put N=dk/b. For fixed P of size pk the probability that h specified batch occurrences each contain at least b−1 vertices of P is at most (b p^(b−1))^h. Choose an exceptional position in each batch and use sampling without replacement inside each partition. For p in (0,a] take h = ceil(ηpN). The union bound over choices of batches gives

    Pr[at least h successes] ≤ [e b p^(b−2)/η]^h.

For large b the bracket is below one throughout. Since h ≥ (ηd/b) pk, multiplying by (e/p)^(pk) is again summable for sufficiently large d. For p=0 the claim holds directly.

For a/2 ≤ p ≤ 1−a/2 take h = ceil(ηa N/2). The bound is now at most

    [2 e b (1−a/2)^(b−1)/(ηa)]^(ηa dk/(2b)).

The bracket is below one for sufficiently large b and then d can be chosen large enough to make the bound negligible even after multiplication by 2^k.

**Condition 3.** For a fixed high edge xy in block i, each neighbor j designates it with probability b/k, since x has a uniform matched partner in X_j and b positions there correspond to the batch containing y. The r events are independent. The chance that any high edge receives three designations is at most 2rk² binom(r,3) (b/k)³, tending to zero.

**Condition 4.** Put T = Σ_i |P_i| > 0, with all |P_i| ≤ ak. Orient the index graph from one side to the other. A selected source vertex's matching edge to any prescribed neighboring block has its target selected with probability at most w = min(a,T/k). For any h specified such trials, the probability of simultaneous success is at most w^h by sampling without replacement within each matching and independence between matchings. There are at most rT trials. The probability of at least ceil(βrT) successes is therefore at most

    (e w / β)^(βrT).

There are at most (2er k/T)^T choices of the sets of total size T. The product is bounded by

    [(2er/w)(e w/β)^(βr)]^T.

Since ea/β<1 and r can be made arbitrarily large, this is summable in T as before. This completes the existence proof.

## Scope and multiplicity

Each block by itself admits a packing of more than k²/2 + rk/4 triangles for sufficiently large k. In a complete graph on 2k vertices take three disjoint groups of size t = floor(2k/3) and pack t² triangles across them by cyclic addition. Inside each group repeat once to get a further 3 floor(t/3)² triangles in total. This gives (16/27 + o(1))k². Deleting the missing J_W pairs costs at most kd(b−1) members per block. The resulting packings across all blocks already exceed |C|/2.

For arbitrary multiplicity replace each vertex by m independent clones and each edge by a complete bipartite graph on the two clone classes. All original edges lie in triangles, so each new edge has at least m triangles. Choosing one clone per vertex uniformly and independently restricts any cover to a cover of the original graph of expected size its cost divided by m². Hence the lifted C is optimal. For equality every restriction must be the unique optimum C. Every lifted edge occurs in some restriction, proving uniqueness in the lift. The price obstruction scales by m², and the packing scales by m² by cyclic addition within each lifted triangle.

The only impossibility proved is simultaneous representation with red triangles excluded. The unrestricted assignment question and Tuza's conjecture remain open here.
