# A chain obstruction to the mixed-only bound

Private ordinary draft, 14 December 2026.

**Claim.** There is a finite simple graph with a unique minimum triangle edge cover C in which every packing M of triangles not contained in C has
`2|M| < |C|`. Indeed the fractional packing version fails as well. In this example every triangle not contained in C uses exactly one edge of C.

The same example satisfies the mixed-plus-residual inequality and Tuza. The gap concerns only the mixed-only assertion.

## Overview

There are two kinds of blocks, I and J. Each block has two shores X,Y, of size K each, and is a complete graph with some holes. The present within-shore edges are core purchases B. The present across-shore edges are called high and form S. Between adjacent blocks we add external purchases P joining like shores and low edges L joining unlike shores. Set C = B ∪ P. All remaining edges run from X to Y, so C covers.

A triangle outside C means one with at least one edge outside C. Such a mixed triangle is either one core purchase with two high edges, or one external purchase with one low and one high. Write r for the maximum number of external mixed triangles in a packing. Counting high edges gives

    2|M| ≤ |S| + r.

We build many gadgets. Up to negligible terms each contributes at least .95δ to |P|−r and at most .8δ to |S|−|B|. The gadget uses a chain with n transitions. Passing all purchases to distinct low edges requires δ transitions across each successive boundary. All n boundaries draw on the same four sets of high edges. This obstructs packing. In contrast, to lower-bound the cover cost after any change of the core we can use transitions that share surviving high edges, provided their purchase and low edges are separately distinct.

## Fixed parameters and groups

Take n = 10000, λ = 1/100 and d = 10000. The main group size m is a sufficiently large multiple of 100, u = λm and δ = mu. The constants below, however large, are independent of the final block size K.

The auxiliary incidence graph has group indices g on the left, h on the right, in the cyclic group of order N. Join g to g+s for the 2d shifts `s = 4^l + (l mod 2)`, 1 ≤ l ≤ 2d. Take N even and larger than four times the largest shift. Even indices are on shore X and odd indices on Y. An even shift gives a purchase, an odd shift a low edge. Each index has d neighbors of each type. Two groups on either side have at most one common neighbor on the other. Indeed the positive differences of shifts are distinct, since the larger shift in any difference exceeds twice its predecessor, and there is no wrap-around coincidence.

Each gadget lies between a block of kind I on the left and one of kind J on the right. A group is a set of vertices in the indicated block on one shore. An edge between groups means the complete bipartite graph. Distinct groups are disjoint, except for explicit reuses of the same group.

* On the left take four main groups A₀,…,A₃ of size m, shores alternating starting at X. Repeat their names periodically, Aₖ = A_{k mod 4}.
* On the right take n groups U₀,…,U_{n−1} of size u, shores alternating starting at X.
* For 0 ≤ k < n place the purchases Aₖ Uₖ in layer k and the lows A_{k+1} Uₖ in layer k+1. Thus the last lows lie in layer n.
* In each layer k from 0 to n−1 take a fresh auxiliary incidence graph with group sizes m. Identify **one** left group of the correct shore with Aₖ. Make all other groups fresh. Insert its purchases and lows in this layer.

Let the number of purchases be Q = (nλ + ndN)m² = Rδ per gadget. There are Q original lows. The only purpose of the following reserves is to absorb small counting errors in switches. Fix a positive rational ρ so small that 2ρQ ≤ .005δ. For each group G give it a fresh reserve G* on the same shore of size ρ|G|. For every original low group pair G H insert the low pairs G* H and G H* in its layer. Take divisibility of m as needed. No reserve vertex has a purchase. There are at most .005δ reserve lows.

Pad the vertex sets with unused vertices to F vertices on each shore of each block per gadget, taking F a fixed integer multiple of m large enough. A gadget can be globally reversed, exchanging X and Y in both blocks.

## Which high edges are designated

Only pairs within a single gadget slot on one side are specified here. Delete all within-shore pairs of the slot. In particular there is no core purchase completing two low edges to a triangle.

On the left designate as high every pair of endpoints of a purchase and a low having a common right vertex. On the right designate as high the endpoint pairs of a purchase and a low with a common left vertex **in the same layer**. Include reserve lows in these rules. Delete all other across-shore pairs of the slot. Additional deletions in blocks will never remove designated high edges of a surviving gadget.

At a right vertex in Uₖ the only possible transition from a purchase to an original low is from Aₖ Uₖ to A_{k+1} Uₖ. At any other right vertex all transitions are within one layer. At a left vertex all usable transitions are likewise within one layer. To see the last assertion, only a main group can combine several layers. A right auxiliary group has only one layer and sees at most one main group. Two right auxiliary groups in distinct layers meeting at a main group have no other common left group. The same uniqueness holds for an auxiliary group and a U group sharing a main group. For two U groups, a purchase at one and a low at the other sharing a left group force the indices to differ by one modulo four. Thus they have only one common main group. Reserve endpoints have only a subset of the corresponding low incidences. These observations rule out an unintended designation.

We record a stronger uniqueness for later counting. A designated right high pair in the same-layer rule can be used at a single left group in a single layer. For two auxiliary endpoints within one layer this uses the common-neighbor property of the incidence graph. When a U endpoint occurs, the preceding argument applies. For a left high pair used at a right auxiliary center the center group is also unique. Two auxiliary layers on the left have at most one group in common. Such a pair never joins two main groups. The same proofs apply with one endpoint replaced by its reserve.

## Mixed packing deficit

Ignore the triangles using reserve lows for the moment. In the remaining external part of a packing let h be the number of unrepresented purchases. For each 0 ≤ k < n, layers 0 through k contain δ more purchases than original lows. Thus at least δ−h packed transitions leave this prefix. They go from Aₖ Uₖ to A_{k+1} Uₖ, using high pairs in Aₖ A_{k+1}. Summing over k gives

    n(δ−h) ≤ 4m²,       h ≥ .96δ.

Adding back the reserve lows leaves at least .955δ unrepresented. This counting also works for fractional packings with unit capacities.

## The local cover estimate

For each vertex in a block there is a bit indicating whether it switches shores in a new cut. A high edge is active when its endpoints have the same bit. Some active high edges may be bought. Write D for their number among the designated pairs of the gadget. We seek a lower bound on the number of purchases and lows bought in any cover, given these bought high edges.

Use the following constants in this order. Choose 0 < ζ < .001 with 4Rζ < .001. Choose a rational e > 0 so small that e < ρζ/100000 and e < ζ/100000. Increase m with the necessary divisibility. For each of the two blocks specify a proportion s between 0 and 1/2. The supplied proportion for bit 1 is s and for bit 0 is 1−s. Call a placement regular for these bits when in every nonpadding group, reserves included, each bit fraction differs from its supplied proportion by at most e. Denote the two proportions for bit 1 by s_I,s_J.

Partition purchases by their ordered pair of endpoint bits. For one class let α,β be the supplied proportions for its left and right bits respectively and put a=α+e, b=β+e. In a regular placement the number of vertices of that bit in any ordinary group of size t is at most a·t on the left or b·t on the right. We may round a,b upwards to multiples of 1/u, using another e of error. In what follows use these rounded values, with a≤α+2e and b≤β+2e. Whenever α ≥ ζ/1000 we can pad each ordinary left group of size t restricted to the specified bit to exactly a·t vertices using its reserve of that bit, since ρ(α−e)≥3e. The same holds for β on the right. Use a consistent choice of padded vertices in repeated main groups. A padded vertex from a reserve can supply a low, with the ordinary opposite endpoint. Any putative purchase at a reserve vertex is simply omitted.

We construct pairings of purchases with lows in this class. Each pairing uses a designated active high edge to give a triangle. Purchase and low edges are each used at most once, but a high edge may be reused. Among the pairs constructed below, only those using a bought active high edge need be discarded. The classes use disjoint purchase and low sets, because the two bits of a low paired in this way equal the ordered bits of its purchase.

We use the following elementary rule. At a center vertex, if there are at least as many available low neighbors as purchase neighbors to be paired and every corresponding high pair is designated, assign a uniform random injection of the purchase neighbors into the low neighbors. A fixed possible high pair is then used with probability at most the reciprocal of the low count at that center. The pairs in this application have a specified purchase endpoint and low endpoint at the center.

**Very small classes.** If max(α,β)<ζ, skip this class entirely. It necessarily consists of purchases with both endpoints switched.

In the following cases assume max(α,β)≥ζ.

**Right proportion very small compared with left.** If b<a/400, pad left groups and do all pairings at right centers. At each right auxiliary vertex use its d left low groups, padded to am each. By uniqueness, the expected load on a designated high pair from these assignments is at most bm/(dam). At each vertex in Uₖ pair the purchases forward to the padded A_{k+1} low group. The expected load on a high pair from these assignments is at most

    (n/4) bu/(am) < 1/16.

Here the four unordered consecutive main group pairs are distinct. All purchases in the class are paired.

**Left proportion very small compared with right.** If a<.05b, pad right groups. At each left group in each layer do all its pairings there, by uniform injection at each center. At Aₖ for k≥1 include the purchases to Uₖ and the lows to U_{k−1} with its auxiliary purchases and lows. The auxiliary degree counts agree, and these two U groups have the same padded size. At A₀ in layer zero omit the purchases to U₀, and use only the auxiliary neighbors. The expected load per right high pair is at most am/(dbm), by the uniqueness above. The only loss is the actual number of purchases of this class in A₀ U₀. Necessarily the left bit is 1 and s_I < .051.

**Comparable proportions.** In the remaining case b≥a/400 and a≥.05b. Both sides can be padded, since min(a,b)≥ζ/400 and 2e<ζ/1000. Take uniform independent orderings of the four padded A groups of size am. Corresponding entries give am cyclic lists of four vertices, each list reused periodically along the chain. These are lists of positions only. A step from a reserve vertex has no purchase to handle and needs no high edge. For a step from an ordinary vertex to the next entry, the high pair is designated by the original purchase and an original or reserve low. Flag a list if any high pair required at such a step is bought. The expected number flagged is at most the number of bought active high edges among these four group pairs, including the padded vertices, divided by am. This follows by the probability 1/(am) that the endpoints of any one such pair have the same position.

For every unflagged position, pair its real main purchases forward at each Uₖ vertex of the prescribed bit, using the low to the next entry of that position. There is no bought high edge on these assignments. A step whose purchase endpoint would be a reserve has no purchase to pair, so it needs no high edge. At each real left main vertex in a flagged position do the within-layer pairing of the previous case, using its U neighbors for k≥1 and omitting the first layer main purchases. At each unflagged real left main vertex pair only its auxiliary purchases to auxiliary lows within that layer. At all other left centers use the auxiliary rule too. These operations are disjoint on the lows. In particular the within-layer main lows are at flagged positions and the forward lows at unflagged positions. The expected cost of omitted first-layer purchases is at most

    bu/(am) ≤ .2

times the number of bought active high edges on the padded main pairs. Conditionally on the choices of positions and flags, each right high pair has expected load at most am/(dbm) ≤ .04 in the within-layer rule.

In each of the four cases the expected charge to an individual bought active high pair, including the flagged-list estimate, is at most .2. The sum over four classes is at most .8. The prescribed omissions from the small-left case, summed over the two possible right bits, are bounded by u times the number of switched vertices in A₀ if s_I<.051, and zero otherwise. Consequently any cover buys at least

    Q − .8D − u·|A₀ switched|·1{s_I<.051} − Z                       (1)

external edges in this gadget. Here Z counts its purchases with both endpoints switched if both s_I,s_J<ζ, and is zero otherwise. Indeed each paired triangle whose high edge is not bought requires a distinct purchase or low edge. Taking expectations proves (1). In particular high repetition along an intact chain is legitimate for this lower bound.

## Blocks and random placement

Take K a large multiple of 2F and put b = floor(K^{1/10}). This b denotes the number of blocks of each kind from now on. The block index graph is the complete bipartite graph on the b blocks of kind I and the b blocks of kind J. Between two adjacent blocks put K/F gadget slots. Each uses F vertices on each shore of each of the two blocks, partitioning the shores for that block pair. Reverse exactly half the gadgets between each pair. On each block shore for each neighbor use an independent uniform random permutation to fill the slots. There are

    G = bK/F slots incident to each block,       bG slots in all.

The core holes on each block are initially a multiset. For each slot take all J₀ = F(F−1) same-shore pairs as holes and the D₀ undesignated across-shore pairs as holes. The integer D₀ can depend on the kind of block. Use the targets

    Δ_I = .72δ,       Δ_J = .06δ.

For either kind J₀−D₀ > Δ. Indeed this difference is the number of designated pairs minus F. Already one auxiliary center group designates d²m² pairs between its ordinary purchase and low neighbors, and F grows linearly in m. Add

    floor((J₀−D₀−Δ)b/F)

independent uniform perfect matchings between the shores of each block to the multiset of across-shore holes. Use the union of the holes in the actual graph. The maximum hole degree is O(b), with constants allowed to depend on all fixed parameters. In particular there are O(bK) holes per block.

If any pair of distinct vertices in a slot on either block also belongs to a different slot on that block or is used in an added matching, discard **all external edges** of that gadget. Keep the core holes unchanged. This ensures that each surviving gadget has all its designated high edges, and that designated pairs of different surviving gadgets are disjoint.

For a fixed block call its sets of switched vertices on X,Y respectively T_X,T_Y. Write p=|T_X|/K, q=|T_Y|/K, s=(p+q)/2. Let W be the number of same-shore holes with different bits minus the number of across-shore holes with different bits. We will use the following properties, simultaneously for all choices of switched sets.

1. Only o(bG) gadgets were discarded for collisions. In each block the number of same-shore holes minus the number of across-shore holes equals ΔG+o(G). For some fixed C₁,

       W ≥ G[2s(1−s)Δ − C₁(p−q)² − .002δs].                   (2)

2. Whenever |p−q| ≤ e/2 and s≤1/2, the slots on this block failing regularity on its own side number at most `.002δ Gs/Q`.
3. In a block of kind I,

       Σ_slots u·|A₀ switched| ≤ 1.002δ Gs.                   (3)

4. Summed over the gadgets between blocks for which both fractions s are less than ζ, the total Z in (1) is at most

       .002δ G Σ_blocks s.                                    (4)

These bounds for switch costs may count all slots before collision deletions.

### Verification of the random choices

For a vertex in a block expose all other vertices in its slots, round by round over the b neighbors, and then its partners in the added matchings. There are O(b) exposures of single partners. Within a round partners are sampled without replacement on the prescribed shores. The conditional probability of repeating a previous partner is O(b/K). A union bound on pairs of exposure times bounds the probability of at least two repetitions at this vertex by O(b⁴/K²). Summing over 4bK vertices gives o(1). With high probability each vertex has at most one repetition. Consequently the change from the multiset of holes to its union has degree at most one at each vertex, and the number of discarded slots is O(bK)=o(bG). A repeated partner pair can affect at most two slots. This proves the hole count assertion, allowing the matching count rounding error of at most K in a block. The correction to W from repetitions is at most 2Ks.

Here is a uniform concentration observation specific to these placements. For fixed switch sets of total size t across any chosen blocks, we need expose only the positions of the switched vertices in their permutations, at most bt positions for the slot assignments. For a perfect matching we may equivalently use two independent permutations facing each other, so at most O(bt) positions in total suffice including these matchings. If transposing two positions changes a statistic by at most a fixed constant, each successive conditional-expectation difference is bounded by that constant. Indeed continuations after two possible choices are coupled by one transposition. The bounded differences inequality then gives probability at most 2 exp(−c bt) of an error exceeding any fixed positive constant times bt, with c>0 fixed. This also follows directly by bounding the conditional exponential moment of a mean-zero difference bounded by D in absolute value by exp(z²D²/2) at parameter z, multiplying the bounds and optimizing z. For t=0 the statistics used below are deterministic. For t>0 the number of choices of sets is at most (4bK)^t. Thus all the stated error estimates hold uniformly with probability tending to one. For separate single-block estimates we may also take a union bound over blocks.

In the multiset, a same-shore hole on X has probability 2p(1−p)K/(K−1) of different bits, and the corresponding formula holds on Y. An across-shore hole has probability p+q−2pq. The identities

    p(1−p)+q(1−q) = 2s(1−s) − (p−q)²/2,
    p+q−2pq = 2s(1−s) + (p−q)²/2

give (2) in expectation without the .002δs term for the multiset, with a fixed C₁, since the added matching count was rounded down. The concentration observation and the bound 2Ks for repetitions yield (2). Transpositions here affect only a bounded number of holes in one round.

For regularity, a bit-1 fraction in a group of size h has expectation p or q and variance at most 2s/h, by sampling without replacement. Under |p−q| ≤ e/2 the probability of differing from s by more than e is at most 8s/(he²). The number of groups is fixed independently of m and every nonpadding group, reserves included, has size at least ρλm. Choose m so large that the expected irregular-slot count is at most .001δ Gs/Q. Apply the same concentration observation to the number of such slots, changed by at most two in a transposition. The small fixed constants used to set ζ and e preceded this choice of m.

The expectation in (3) is δGs by reversal of half the slots, and the statistic has bounded change under a transposition. For (4) set the switched sets on blocks with s≥ζ to be empty. This does not change the relevant sum of Z. Each purchase between remaining blocks with fractions s_I,s_J has probability at most 4s_I s_J ≤ 4ζs_I of having both endpoints switched, by independence of the two placements. Thus the expected sum is at most 4ζQ G Σ s < .001δ G Σ s, where one may sum only over the remaining blocks. A transposition changes at most two slots' contributions, bounded by 2Q. The uniform concentration observation applied to these truncated switch sets proves (4). The simultaneous existence follows.

## Optimality of C

Fix a placement with the properties above. The block index graph contains no triangle. For any pair of adjacent blocks the slots partition the vertices, so two incident external edges between them are in the same slot. Thus the mixed triangles are precisely of the two types used in the counting argument. In particular two low edges incident at one vertex cannot form a triangle. When their other ends lie in distinct neighboring blocks, there is no edge between those blocks. When the other ends are in the same block, they occupy one shore of a single slot, where their pair was deleted.

Consider any other cover. In a block let F' be the graph of the core edges left unbought by this cover. It is triangle-free. Let S' be the high edges of this block. The additional core cost, relative to buying its core purchases, equals |S'|−|E(F')|.

Successively remove from F' a vertex of current degree at most 2v/5 where v is the current number of vertices, stopping when none remains. Write h for the number removed. The remaining graph is bipartite. Otherwise a shortest odd cycle has length ℓ≥5 and no chords. No outside vertex has three neighbors there, since consecutive cyclic gaps would be at least two and some odd gap of length at most ℓ−4 would give a shorter odd cycle. Thus the sum of degrees around the cycle is at most 2v, contradicting the degree bound. The empty remainder presents no problem.

At each removal the loss against the budget v²/4 is at least v/10−1/4. The average initial order over the removals is at least K+1/2, so the total loss is at least hK/11 for large K. Take a bipartition of the remainder, choosing its orientation so as to minimize the number of switches relative to the original shores. Mark the removed vertices unswitched. Thus s≤1/2. The remaining budget also pays the square of the half-imbalance in this bipartition and all missing crossing pairs. Before the removed vertices are omitted the half-imbalance has absolute value K|p−q|. Afterward it changes by at most h/2. Its square on the remainder is at least

    .05K²(p−q)² − h²/76 ≥ .05K²(p−q)² − hK/38,

by (x−y)² ≥ .05x²−y²/19 and h≤2K.

Let D' count the present high edges on remaining vertices that cross this bipartition and are bought by the alternative cover. The number of core holes crossing the extended bipartition is exactly the original number of across-shore holes plus W. Passing to the remaining vertices loses at most O(b)h of these holes. Adding these disjoint missing crossing pairs to D', and subtracting the original number of across-shore holes from the complete-graph budget, gives

    |S'|−|E(F')| ≥ hK/20 + .05K²(p−q)² + W + D'

for large K. Using (2) and G=o(K²), we obtain the lower bound

    hK/20 + .04K²(p−q)² + D' + G[2s(1−s)Δ − .002δs].             (5)

Now sum over blocks and pay for all possible savings on external edges.

* Any gadget containing a removed vertex can save at most Q. The vertex is in at most b gadgets, and bQ=o(K), so the first term of (5) pays for these.
* For a block with |p−q|>e/2, the second term pays for all QG external purchases incident to it for large K.
* Among the remaining gadgets, skipping all those irregular on either side costs at most .002δ G Σ s by property 2.
* Apply (1) to all other surviving gadgets. The charges .8D together are bounded by .8 Σ D' because the designated pairs are disjoint between surviving gadgets. The very small classes cost at most .002δ G Σ s by (4).
* By (3), the remaining first-layer losses cost at most 1.002δ Gs per block of kind I with s < .051. Other blocks have no such charge.

For a block of kind I with s < .051, `2s(1−s)Δ_I ≥ 1.36δs`. For all other blocks `2s(1−s)Δ ≥ .06δs`. These amounts pay the last charges and the .002δs error of (5). Thus every alternative cover costs at least |C|.

In fact equality requires h=0, s=0 and D'=0 in every block. The payment for a removed vertex is strictly below K/20, the switch estimates have strict slack for s>0, and at most .8 of each D' was used. Thus all high edges survive in the unbought core and every core purchase is bought, since the unbought graph is bipartite on the original shores. With all high edges available, pair each main purchase forward with a distinct original low at its U vertex. At each right auxiliary vertex pair its purchases bijectively to its original lows. These assignments can reuse high edges, all unbought. Any omitted purchases therefore require the same number of distinct original lows. If at least one purchase is omitted, it also requires an additional reserve low, by replacing the low endpoint of its assigned triangle by a reserve vertex of that group. That high pair was designated too. Equality thus forces precisely C.

## Conclusion and residual version

There are bG−o(bG) surviving gadgets. By the core counts,

    |S|−|B| = 2bK + (.72+.06)δ bG + o(bG) < .8δ bG

for large K. The external mixed deficit is at least .955δ(bG−o(bG)). Thus the high-edge count at the start gives the claimed strict inequality. The argument also applies to fractional mixed packings because all uses of packing constraints were sums of unit capacities.

The example passes the weaker residual criterion. In each block label both shores by integers modulo K. For each pair y,z on Y choose the triangle centered at y+z on X if all three edges exist. Before omissions the triangles are edge-disjoint, since addition gives a distinct center for each edge at a fixed y. Only O(bK) pairs per block need be omitted owing to core holes. The resulting mixed packing M contributes 2|M| at least K²−O(bK) per block. The residual purchases still include all present X pairs. These need a triangle cover of at least K²/4−O(bK) per block, since a triangle-free graph on K vertices has at most K²/4 edges. For that last bound, each edge has endpoint degree sum at most K, and summing and using Cauchy's inequality proves it. Meanwhile |C| is at most K²+O(bK) per block on average, including external purchases. This proves `2|M|+τ(C∖E(M))≥|C|` for this construction. Tuza itself also follows directly here by adding a packing on the remaining X pairs, for example by splitting X into three equal groups up to rounding and using cyclic addition to pack the cross triples, losing at most O(bK) triangles to holes.


## Arbitrarily high triangle multiplicity

First discard any edges lying in no triangle. This preserves all triangle families and the unique optimum. All core edges survive by the O(b) bound on missing degree. The removal step avoids any issue with unused reserve lows.

Replace each vertex by t independent clones and each edge by all t² edges between the corresponding groups. Every edge is in at least t triangles. Choosing one uniform clone per original vertex restricts any cover to a cover of the original graph, of expected size its cost divided by t². Thus the lifted C is minimum. Equality forces every restriction to equal C, and hence the lifted minimum is unique. Projecting a fractional mixed packing by summing over each base triangle and dividing by t² gives a feasible fractional mixed packing in the original graph. The strict failure of the mixed-only bound persists. A packing in the original graph lifts by cyclic addition in each triangle to t² times its size. The residual cover cost also scales by t² by the restriction argument, so the positive residual test persists as well.


## Sharpness of the half-price cutoff

In the [bounded price inequality](../CoverMatching/cut.md), the condition that prices outside C be at most 1/2 cannot be increased to 1/2+ε for any fixed ε>0, even for ordinary graphs.

Give each high edge price 1/2, increased by 1/(2n) on the four sets of main pairs A₀ A₁, A₁ A₂, A₂ A₃, A₃ A₀ in each surviving gadget. Core purchases cost zero. In layer k give external purchases price k/(2n) and original lows price (n−k)/(2n). Reserve lows cost 1/2. Every mixed triangle has price at least 1. For an ordinary same-layer transition the purchase and low sum to 1/2. For a forward transition their sum falls short by 1/(2n), paid by the increased main price.

In each gadget the external purchases and original lows together cost (Q−δ)/2 by the layer counts. Reserves add at most .005δ/2 and high price increases add 4m²/(2n). Thus the total over the graph is at most

    (|S| + |P| − .955δ · number of surviving gadgets)/2 < |C|/2.

For unbounded n take any multiple of four at least 10000, put d=n, and replace the ratio 1/400 by 25/n throughout the local estimate. Replace the padding threshold ζ/1000 by ζ/n, taking e < ρζ/(100n). In the comparable case both a,b are at least 25ζ/n. The right-small load stays below (n/4)λ·25/n = 1/16 and the comparable within-layer load is at most n/(25d) = .04. All other inequalities remain valid or improve, choosing the later parameters afresh for each fixed n. This makes the maximum price as close to 1/2 as desired.
