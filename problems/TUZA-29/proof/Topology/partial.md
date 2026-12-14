# Partial pivots and a distribution test

Exploration on 14 December 2026. Ordinary arguments only. These tests leave the general step unresolved.

For each point v let J be its link graph, with vertices the other endpoints of supported spokes at v and edges the opposite pairs of triples at v. A fan P at v is a nonempty matching M in J with v adjoined to each edge. Let S(P) be its 3|M| pair resources. The residual H−S(P) drops precisely the members using any of these pairs. We seek a fan with

    τ(H) ≤ 2|M|+τ(H−S(P)).

If every nonempty family admitted such a fan, induction would prove the inequality. The plane obstruction to deleting the whole link does not apply here. The graph obstruction in apex.md applies only at one prescribed point.

## Criticality and link expansion

Failure of every fan descends to any subfamily at unchanged cover cost. Every surviving fan has a smaller or equal residual cost there. Hence a minimal failure is critical for deletion of individual members, and one can take a single component under shared pairs. A one-member fan must lose exactly three units of cover cost, so every member has all three pairs together in an optimum.

At every point v, every nonempty independent set I of J satisfies |N(I)|>|I|. Otherwise choose an inclusion-minimal nonempty independent failure. A singleton has one neighbor if it fails, and the corresponding matching saturates its neighborhood. For a larger failure every nonempty proper subset has strictly more neighbors than members, so |N(I)|=|I| and ordinary Hall gives a matching from I onto N(I). Every link edge touching a matched endpoint then meets N(I). Buying the spokes to N(I) and all matching bases covers every member lost by this fan. That would be a successful test.

## A sufficient obstruction

For a pair set S write

    f(S) = |S| + τ(H−S) − τ(H)
         = min_C (|C|−τ(H)+|S∖C|),

minimized over covers of H. This follows by buying S first. Failure at a fan means f(S(P))<|M|. At a point v the following stronger hypothesis would imply failure of all its partial fans.

* There is a probability distribution on minimum covers of H in which every member through v has more than two of its pairs paid in expectation.

Indeed summing over any fan gives an optimum paying more than 2|M| of its disjoint resources, sufficient for the strict inequality. The same obstruction persists when independently cloning points by any positive equal multiplicity m and putting all cross triples above each old member. Optima lift by paying all clone pairs over each old purchase. The cost m²τ(H) is best possible by independently sampling one clone per point and taking expectations. The lifted distribution therefore works for each clone of v.

For this distribution to exist every link vertex has degree at least three. For a spoke va of purchase probability p, minimality demands at least one member vab paid only at va whenever va is bought. For each neighbor b the sum of the two probabilities of omitting vb and ab is strictly less than p by the distribution condition. Hence the probability of that member being paid only at va is less than p/2. At least three neighbors are necessary.

In fact a cubic link is impossible. Write n for its order, p for the expected fraction of bought spokes. In each sampled optimum all bought spokes require private witnesses through v. Each such witness uses an unpaid opposite spoke, available to at most three witnesses, and an unpaid rim edge, available to only one. Thus p≤3(1−p) and there are at least np unpaid rim edges in expectation. Counting unpaid pairs over the 3n/2 members through v and applying the strict distribution condition gives 3n(1−p)+np<3n/2, contradicting p≤3/4.

## Private rainbow proposal

The alternate approach of taking a minimum cover and requiring half its size many pairwise compatible members paid exactly once is false. In a cone over 2r+1 leaves, r≥3, all triples are the apex and two leaves. A cover omitting s spokes must buy all s choose 2 rims among those leaves. The optimum is 2r and all optima omit one or two spokes. Every singly paid member uses at least one omitted spoke, so such members pack at most twice. The actual maximum size is r, attained by pairing leaves. This example concerns arbitrary families only.

## Remaining issues

The distribution hypothesis is stronger than failure of partial fans. There is no proved implication from the separate cover minima for different fans to one distribution. Strict expansion also does not provide a joint choice of paid bases and omitted spokes. A proof or a counterexample to the general partial test is still needed.
