# Independent mechanism 1. Witness matchings

First formulation recorded before reading project materials on 2026-12-14.

Let H be a maximum-cardinality spanning triangle-free subgraph of G and C = E(G) \\ E(H). The witness graph W_H has vertices E(H), with an edge between xu and xv if uv belongs to C. Color the edge by uv. The color classes are nonempty matchings. Let r(H) denote the largest size of a rainbow matching. The corresponding triangles are pairwise edge-disjoint since colors lie outside H.

Decisive claim to test. At least one maximum H has 2r(H) >= |C|. A positive answer implies Tuza by |C| = tau and r(H) <= nu.

Consider a maximum H chosen to maximize r(H), then a largest rainbow matching M. Every unused color has every witness incident to V(M). If there are more unused than used colors, seek either an augmentation of M or an exchange in H. Specifically, for D a subset of E(H), take unused colors whose witness sets are hit by D. Such colors can all be added to H - D if they create no triangles with two or three added edges. Charge unused colors to matched witnesses, exploiting that a successful exchange with |D| colors can alter the extremal H, while more than |D| colors contradict maximal cardinality. The first checks are to stress the decisive claim and the stronger universal-H variant on small graphs.

After checking prior work, the conjectured strengthening already fails for the cone over the Clebsch graph (see proof/Lift/idea.md). Moreover proof/MixedLower/chain.md supplies an obstruction also allowing triangles with two purchases and fractional weights. I abandoned the claim.

# Link formulation

Take any x and put R = G−x, J = G[N(x)] on d neighbors. A packing in R is denoted P and a triangle cover in R by C. Then

    ν(G) = max_P |P| + μ(J−E(P)),
    τ(G) = min_C |C| + vc(J−C).

Each matching in the first residual link can be packed at x, and all neighbors of x whose spokes are bought form a vertex cover in the second. These statements give the converses by splitting any packing or cover. For fixed R, t=ν(G)−ν(R), and q=d−2t, a strict failure requires

    α(J−C) < q−(2ν(R)−|C|)

for every C.

Take P attaining the first display and among ties choose one maximizing μ(J−E(P)). For each maximum matching M in J−E(P), the set U of its exposed vertices is independent in all of J. Indeed any edge of J[U] must be used by P. Remove its packed triangle and add the edge to M, contradicting the tie break. Moreover for every M-alternating augmenting path in J at least two different members of P are hit. If only one is hit, removing it allows increasing M along the path, again a contradiction. In particular if R satisfies Tuza and G fails, then |P|<ν(R) for all P with this tie break, since otherwise U contains q vertices and contradicts the cover inequality for an optimum C. This does not exclude a maximum packing in R attaining the first display without the tie break.

For general X⊆E(J), let π(X)=ν(R)−ν(R−X), γ(X)=τ(R)−τ(R−X) and δ=2ν(R)−τ(R). Hereditary Tuza in R gives γ(X)≥2π(X)−δ. If M is a matching, t≥|M|−π(M). The desired conclusion becomes

    min_X [|X|−γ(X)+vc(J−X)] ≤ 2 max_M (|M|−π(M)) + δ.

Both optimizations are exact by buying X before covering the remaining graph and by packing M before optimizing the remaining graph. Using just one matching X=M and the pointwise lower bound on γ recovers only the known sufficient test vc(J−M)≤|M|. This can fail, e.g. at a Petersen link. Additional control of changes between the two optimizing sets remains essential.
