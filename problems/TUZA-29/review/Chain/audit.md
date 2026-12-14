# Chain audit, 14 December 2026

I reviewed `proof/MixedLower/chain.md` ([historical version of proof/MixedLower/chain.md](../../history/REVISIONS.md)) after saving the independent statement-only pass. I find the construction valid as an ordinary existence proof, including uniqueness, the strict fractional gap, the positive residual test and the multiplicity extension. I found two wording points below. This review is independent argument checking, without formal verification or any claim about priority.

## Triangle types and packing

Parity gives either one or three purchases. A triangle on three blocks is impossible. In a triangle on two blocks the two external edges lie in the same slot because each vertex has a unique slot for that block pair. Two like-type external edges cannot close since their outer endpoints have the same shore in that slot. Thus every external triangle is a purchase-low transition with a designated high edge. At line 147 one can qualify the deletion explanation by “between the same two blocks”. For lows going to different blocks the block index graph already rules out a triangle.

The largest-index shift in each positive difference is recoverable because that difference exceeds the preceding shift. The smaller shift is then unique, and opposite signs do not collide modulo N. This proves the common-neighbor condition. At an ordinary right auxiliary vertex all edges have its single layer. At a U vertex the only original forward step is from k to k+1. At a left center, a usable pair of right endpoints must have a common left neighbor that realizes the designation. Two right auxiliary groups have at most one common left group by the shift property in a layer, and only a shared main group is possible across layers. A right auxiliary group sees at most one main group. Opposite-shore U groups see two adjacent two-element subsets of the four main groups, with exactly one common element. Hence every usable right high pair has only one center group and one layer. For a left high pair with a right auxiliary center, the two left groups cannot both be main, and the nonmain one fixes the layer. The shift property again gives uniqueness. Replacing a low endpoint by its reserve only restricts incidences.

The prefix surplus is δ for every k from 0 to n−1. Every represented prefix purchase beyond prefix low capacity must use its own boundary's forward pair. High capacity on the four ordinary main pairs gives n(δ−h) ≤ 4m², hence h ≥ .96δ. Reserve lows restore at most .005δ.

An independent dual certificate uses weights 0 on B and 1/2 on S, with an additional 1/(2n) on each ordinary consecutive main high pair of each surviving gadget. Give layer-k purchases weight k/(2n), original layer-j lows weight (n−j)/(2n), and reserve lows weight 1/2. Each mixed triangle has weight at least 1, including forward steps. Same-layer cancellation and the main shift by one layer give a cost beyond |S|/2 per surviving gadget of at most

    (Q − δ + 4m²/n + .005δ)/2 = (Q − .955δ)/2.

The construction therefore avoids the constant-purchase-weight obstruction in the first pass. The total deficit in twice the fractional packing versus |C| is at least (.175−o(1))δ bG by the .78 core count.

## Local cover under switching

R is fixed before m. Choose ρ, ζ, e in the stated order, and take 1/u ≤ e. The rounding works simultaneously for all possible proportions as u divides m. The gap in each ordinary group is at most 3e times its size, and ρ(ζ/1000−e) ≥ 3e. A padded fraction slightly above one is harmless. Every pairing has an ordinary center and at most one reserve low endpoint. Ordered bit classes keep lows disjoint.

* In the small-right case the larger proportion permits padding. Each main high pair has expected load ≤ (nλ/4)b/a < 1/16, and an auxiliary pair sees ≤ b/(da). These two types of left pairs are disjoint.
* In the small-left case the right side admits padding. Uniform injections at each left center and layer cost ≤ a/(db) per right high pair. The first-layer omission has a switched left endpoint since α ≤ a < .05(1+2e) < .051. The two possible right bits partition the real U₀ vertices.
* In the comparable case both true proportions exceed ζ/1000. At lines 79–81 I would use “cyclic lists” instead of “four-cycles”. A step with a reserve tail can have a missing high edge. The rule needs only steps with ordinary purchase tails, and those always exist, including with a reserve successor. Flag a list when a present step edge is bought. Each bought edge is aligned with probability 1/(am). Each flagged list loses at most bu real layer-zero purchases. The expected charge is ≤ λb/a ≤ .2 per bought main edge. Conditional on the lists and flags the uniform auxiliary or combined injections cost ≤ a/(db) ≤ .04 per bought right pair. A main low used by a combined injection has a flagged left position, while a forward low has an unflagged left position. No low is reused.
* The skipped class requires both bits switched. A purchased active high edge costs at most .2 per class, hence at most .8 overall. After discarding pairings with bought highs, all surviving triangles have disjoint purchase and low choices. High-edge reuse in this cover argument is valid.

## Uniform placement

Keep F/m fixed and large enough for the groups. With L the maximum number of relevant groups on one side including reserves, it suffices to take m ≥ 8000LR/(ρλe²) for regularity, since the probability of any group failure at a fixed slot is at most 8Ls/(ρλme²). Include the required divisibility and take m large enough that d²m²−F > Δ on both sides. All constants thus precede K.

For a given vertex the probability of at least two partner repeats is O(b⁴/K²) by sequential conditional bounds. The union bound is O(b⁵/K)=o(1). The repeated pairs form a matching and each occurs twice. Thus at most 4bK slots are lost globally, a vanishing fraction because F/b tends to zero. Per block the multiset-to-union correction is at most K pairs and changes W by at most 2Ks. The rounding error of the number of perfect matchings is below K edges. Consequently the hole difference equals ΔG+O(K) uniformly.

Before union the across-hole count is at most (J₀−Δ)G. Dropping the factor K/(K−1) on the same-shore contribution gives

    E[W_multiset]/G ≥ 2s(1−s)Δ − (J₀−Δ/2)(p−q)².

Thus C₁=J₀ suffices. The examined statistics on slots and multiset matchings depend only on switched positions. The transposition bounds can be taken as 4F for W, 2 for the irregular count, u for the first-layer sum and 2Q for the global Z. For t switched vertices, GΣs = bt/(2F). All concentration margins are fixed positive multiples of bt, using O(bt) random positions. The sum of (4bK exp(−cb))^t over positive t tends to zero even with an extra polynomial factor for separate block estimates. Repetitions cost o(Gs) uniformly. Slot reversal gives the stated first-layer mean. Truncating heavily switched blocks leaves the relevant Z sum unchanged because newly included slots have no switches at one endpoint. Independence gives the advertised 4ζQ bound. These checks include singleton switch sets and all adaptive choices of the final cover.

## Optimality, residual and scope

The shortest odd cycle argument gives bipartiteness after peeling. A removed vertex costs v/10−1/4 against the quadratic budget, averaging at least K/10−.2 ≥ K/11. The imbalance estimate follows by completing a square. The coefficient 1/11−1/38−1/20 is positive, absorbing O(b) lost holes per removed vertex. The term .01K² dominates J₀G. Every counted active designated high edge on a retained gadget belongs to D′, with no duplication across gadgets. The payments for removed vertices and imbalanced blocks are strict because bQ=o(K) and QG=o(K²). The remaining switch slack per δGs is at least 1.36−1.002−.006=.352 for small-s left blocks and .06−.006=.054 otherwise. Equality forces h=s=D′=0. Then an omitted external purchase costs one distinct original low under the bijection plus at least one additional reserve low overall, so equality forces C.

The Y-pair construction leaves all X edges intact and loses at most one triangle per hole. Thus 2|M|+τ(C∖E(M)) ≥ 2b(5K²/4−O(bK)), while |C|=2b(K²+O(bK)). In particular the residual test has asymptotic surplus at least (1/4−o(1))|C|. Adding the explicit cyclic packing on three parts of X proves Tuza directly. Removing triangle-free edges preserves all triangle constraints. In the clone construction every transversal must give exactly C at equality, every cloned edge occurs on some transversal, and the lifted packing uses exactly the full blow-up of its edge set. Thus residual scaling and uniqueness both hold.

For arbitrary graphs, the residual assertion for some minimum cover and mixed packing would imply Tuza by applying induction to the proper edge subgraph C∖E(M) and adjoining its packing. For graphs with triangles C is proper since a cover can omit any one edge from the full edge set. Conversely a graph violating the residual assertion alone need not violate Tuza, because many disjoint pure triangles can exist even at small residual cover cost. In the odd case each mixed triangle hits just one C-edge, so the residual test is exactly that every triangle-free subset of the remaining C has size at most |M|. The chain defeats the stronger mixed-only approach even with a unique optimum, arbitrarily high triangle multiplicity, and fractional packings. It supplies no negative evidence against that residual test or against unrestricted Tuza.

## Revision checked

The revised draft (SHA-256 071aee9efe8b3ea6c79447dcb713876d8b189426613edc4fc80ea5d35d96faa7) resolves both wording points and includes the dual certificate. I checked the new sharpness claim against the bounded-price inequality in `proof/CoverMatching/cut.md`. For n divisible by four and at least 10000 take d=n and b/a ≥ 25/n in the comparable case. Then both rounded proportions are at least 25ζ/n, so the true ones exceed ζ/n, and e < ρζ/(100n) suffices for padding. Below the new ratio the forward load is < λ·25/4 = 1/16. At or above it the auxiliary load is ≤ n/(25d)=.04. The purchase deficit after reserves is at least (1−400/n−.005)δ ≥ .955δ. All concentration and placement constants can depend on the fixed n. Hence a fixed ε enlargement of the exterior price bound really does fail.

## Stability over near-optimal covers

Fix a sufficiently large base from this construction after the optional deletion, let q=|C|, and let g=q/2−ν*ₘᵢₓ(C)>0. For any t-fold blow-up write C↑ for the lift and let C′ be an arbitrary cover of size t²q+Δ. A uniformly random transversal has expected cover excess Δ/t². By uniqueness and integrality its restriction disagrees with C with probability at most Δ/t². The expected number of omitted base purchases on the transversal is at most q times that probability. Hence

    |C↑∖C′| ≤ qΔ,            |C′∖C↑| ≤ (q+1)Δ.

Every triangle newly mixed under C′ was pure under C↑ and uses an omitted purchase. Unit capacities and projection give ν*ₘᵢₓ(C′) ≤ t²(q/2−g)+qΔ. Thus for any fixed η < g/q² every cover of cost at most (1+η)t²q still fails the mixed-only target, uniformly in t. Here two-purchase triangles under C′ are allowed.

The positive residual test is also stable. Write r>0 for the base surplus of the Y-pair packing. Lift that packing and discard triangles that have become pure under C′. Each discarded triangle used two formerly unbought edges, so the decrease in twice the packing size is at most (q+1)Δ. The residual triangle cover number drops by at most qΔ, since deletion of one edge drops it by at most one. Allowing Δ for the increased target gives a residual surplus of at least t²r−(2q+2)Δ. Both conclusions hold at once by also taking η < r/(q(2q+2)). These constants may depend on the single fixed base.
