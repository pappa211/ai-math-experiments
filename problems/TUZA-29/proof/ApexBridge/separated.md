# One active edge absent from the old graph

TUZA-29 working note, 14 December 2026. Ordinary conditional reductions and exploratory checks. No general proof or counterexample.

Let F and A be finite simple graphs on the same vertices, with A triangle-free. Allow A to contain pairs absent from F. Write

    p(F,A) = max over matchings M of A of |M| + ν(F−M),
    t = τ(F),    b = vc(A).

The old graph contributes triangle cover and edge-disjoint triangle packing. The active graph contributes ordinary vertex cover and matching. Call the assertion t+b≤2p the separated bound. It implies Tuza even if one requires A⊆F. Indeed choose a vertex x of G, put F=G−x and take for A the edges on N(x) that remain after an optimum old cover. This A is triangle-free. The old purchases plus spokes to an A-cover suffice, and the active matching extends through x alongside its old packing. See also ../../B/aug/initial.md.

## A sufficient strictness test

Call a pair tight if t+b=2p. A free edge is an edge of A absent from F. Suppose that whenever every smaller pair satisfies the separated bound, a triangle-free A with every edge critical for vertex cover and with a free edge cannot be tight. Size here is lexicographic in number of vertices, number of old edges, number of active edges. This would imply the separated bound for arbitrary triangle-free A and hence Tuza.

Indeed, choose a least strict failure. An empty A would contradict the pivot argument applied to F itself on one fewer vertex. Deleting any active edge only from A gives t+b=2p+1 and criticality of that edge. For e=uv in A, the pair (F−e,A−u−v) has rank at most p−1 by appending e. Keep isolated vertices if necessary. Its cost must drop by at least three, forcing both a drop of one in t and two in b. Thus e was present in F. Now (F−e,A) has cost 2p and rank p by minimality and monotonicity. It is the forbidden tight case, with e free. This proof does not require every other active edge still to lie on an old triangle.

## A disjoint obstruction and the seven-cycle

Assume a graph R satisfies τ(R)=2ν(R)=2h and has four distinct vertices 0,1,2,6. Suppose 12 and 60 are edges that no maximum triangle packing avoids together, and 01 and 26 are absent. Add fresh vertices 3,4,5 and exactly the sides of triangles 234 and 456. Call this old graph F. The two displayed triangles are all the new ones. In particular 26 is absent, so the common vertex 4 completes no extra triangle between the old endpoints. Therefore t=2h+2 and ν(F)=h+2.

Let A be the cycle 01234560. Its edge 01 is free and all other edges are old. Its vertex cover number is four, and deleting any edge gives a path with vertex cover number three. Each active matching hits each new triangle on at most one edge. Those hits each cost a full unit of old rank. Among the remaining active edges 01,12,60 a matching can take at most one unless it takes the two blockers, in which event it loses at least one old packing member of R. Thus p≤h+3. Using 01 and an old maximum attains equality, so t+b=2p. This construction violates the proposed strict conclusion if such an R exists and the smaller pairs satisfy the separated bound. It does not violate the separated bound itself.

The longer cycle avoids a closure issue with a five-cycle construction. Adding a triangle through a missing old pair can also complete triangles at its other common neighbors.

## Incident blockers

Suppose R is tight as above and ab,ac block all maximum packings, with b,c nonadjacent. If b,c lie in different components of R[N(a)], split a into two nonadjacent vertices, assigning each component wholly to one copy and separating b,c. All triangles and shared sides are preserved bijectively. The two marked edges are now disjoint with the required missing cross pairs, so the preceding construction applies. The case with a path between b,c in the link remains.

Here is a limitation on using R as an attached piece with just these incident edges as contacts. Assume each single marked edge is avoidable in a maximum of R and R minus both edges satisfies Tuza. Then the two edges can be bought together in an optimum. Removing them drops rank to at most h−1, so the residual costs at most 2h−2, and restoring both costs two. Single avoidance itself follows from Tuza after each single deletion.

More generally let F contain R, let F₀ be F with all edges of R deleted, assume every old triangle outside R touching an edge of R meets a marked edge, and suppose A meets E(R) only on those two edges. Then

    τ(F) = 2h + τ(F₀),        p(F,A) ≥ h + p(F₀,A).

For cost, the lower bound follows from the two edge-disjoint old pieces and the upper bound from buying both marked edges optimally in R. For packing, any chosen active matching uses at most one of the marks. Append an R maximum avoiding it. Thus if the smaller separated bound holds, tightness in this construction already requires tightness of (F₀,A) with exactly the same active graph. In particular a gadget attached only through these incident ports cannot create the first tight example with a free critical edge. This argument leaves open additional active edges of R and old contacts not covered by the two marks.

## Exploratory tests

Run from the campaign root in a disposable copy. Compile the executables beside the matching sources with clang++ -std=c++17 -O3.

    python3 -B proof/ApexBridge/inputs.py | proof/ApexBridge/active
    python3 -B proof/ApexBridge/inputs.py 145295 30000 | proof/ApexBridge/active
    python3 -B proof/ApexBridge/inputs.py | proof/ApexBridge/tight
    python3 -B proof/ApexBridge/inputs.py | proof/ApexBridge/tight all
    python3 -B proof/ApexBridge/inputs.py 24674 40000 | proof/ApexBridge/tight

For a fixed old graph F, active.cpp seeks a violation with A⊆F. For each candidate rank ceiling k it asks for vc(A)≥2k−t+1. Each set of n−(2k−t+1)+1 vertices must contain a chosen edge. Branch on the first present member of a currently unhit demand, preventing triangles and testing rank at each step. For rank one need only test newly created matchings and recurse on triangle packings in the remaining old edges. The old cover calculation branches on the three purchases of an uncovered triangle. The executable reported no violation on the 1,252 nonempty graphs of the NetworkX atlas through seven vertices or 25,895 sampled graphs of orders 8 through 11 and at most 29 edges.

The variant tight.cpp starts with a specified absent active edge e and seeks vc(A)≥2k−t with rank ≤k. It also requires some demand to be hit only by e. Then the cover number equals the target, and one can shrink A to a cover-critical core keeping e. The default requires every other chosen edge to be triangle-supported in F. The argument “all” allows any other edges. Both modes found no example in the same atlas, and the default found none in 34,633 sampled graphs. A further random run in unrestricted mode reached the time limit before completion and gives no additional result. These are unreviewed exploratory computations. There is no reduction to any finite range.
