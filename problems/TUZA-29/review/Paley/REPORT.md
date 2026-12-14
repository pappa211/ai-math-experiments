# Independent Paley review

**Verdict.** The stated family theorem is correct. The three assigned arguments pass, including their constants. The finite certificates also pass an independent reimplementation. None of these statements resolves unrestricted Tuza.

## Independence and checks

I froze the statement-first proof and independent witnesses in [FROZEN.md](FROZEN.md), [preproof.json](preproof.json) and [check_preproof.py](check_preproof.py), with [hashes](frozen.sha256), before reading the three proofs. My search used the four cyclic edge lengths for covers and base packings, then an exact-cover search on projected doubled triangle multiplicities. Its six resulting packings differ in organization from the supplied 38 witnesses. The frozen checker uses only the standard library. It reconstructs the graph from squares mod 17, checks all 1880 closed length-five step words and exhausts all 2958 pair patterns retaining the base labels while quotienting by clone permutations. The compact proof of its local bound works up to m/14.

After reading the arguments, I wrote [check_author.py](check_author.py) directly against the two supplied JSON files. It imports neither the author verifier nor the search procedures. Both of the following commands passed from the campaign root using the campaign environment.

    python3 review/Paley/check_preproof.py
    python3 review/Paley/check_author.py

## Review of the three proofs

* **resilient-obstruction.md.** The length weights annihilate every base triangle and the full graph. The five-step weight-zero multisets, reduced by rotation, are exactly the three given. None has a signed sum divisible by 17. Even degrees and the edge count modulo three exclude every leave smaller than eight. Every listed one-copy witness is a packing of 20 triangles avoiding the normalized edge, and the union of its possible leaves over the 30 witnesses includes all 68 edges. The eight two-copy witnesses are valid packings of 88 triangles with the prescribed missing edges. In particular the special four-edge omission handles both adjacency patterns for two lifts of the same edge. All other pairs either fit in one copy or require two copies only at a common projected endpoint. A base edge has exactly one incident progression centered at either endpoint and a third centered elsewhere. Consequently the outer doubling blocks exhaust precisely the edges outside the embedded hole. Independent relabelings do not change this. The two-triangle extension argument respects all clone constraints, including a shared vertex with conflicting midpoint roles and a pair inside one Latin block. The deletion consequences follow by restricting a cover containing the deleted set, or extending the prescribed packing and removing it. The link after a matching deletion has independence number at most 3m+5, as claimed.
* **eligible-obstruction.md.** The base link and all three triangle types through a normalized edge are as stated. The odd-incidence argument for excluding 23 edges is valid since the incidence matrix is square, its image is invariant under a transitive triangle action and a vertex star supplies a nonzero kernel vector. The displayed cut gives 10 and 14 internal edges, contains the triangle on 14, 15, 16, and covers every triangle. Uniformly sampling a transversal transfers the lower bound without assuming the cover is constant across clone blocks. The displayed 16 triangles are edge-disjoint. The adjusted link and exterior-payment arguments give the claimed 487/240 factor for h≤m/24.
* **center-obstruction.md.** Direct incidence tests confirm all links of the icosahedral graph are 5-cycles and all 24 edges used by the eight displayed triangles are distinct. For each omitted packed exterior edge, discarding triangles with another packed exterior edge leaves at least 2m−3h demands on purchased edges outside the packed exterior set. Each such purchased edge serves at most 2h demands. This justifies F≥r, and the Paley substitution only improves the inequality. The red-endpoint deletion step is valid even for red-red edges. The proof charges all allowed exterior purchases and its final coefficient is exactly 1561/775.

For m=8,16 the original center hypothesis is vacuous for nonempty packings. The unbounded family makes the obstruction to fixed-center reductions substantive.

## An optional stronger Paley bound

Combining the author’s exterior-edge argument with a refinement of the independent link calculation gives the following for all positive integers m. In the author’s notation, if 1≤h≤m/8, then

    F + Y + I ≥ (2721/1357) r + (2897/1357) s + 3t > 2|P|.

Indeed, the independent sets of the cubic base link have size at most three by the connected nonbipartite argument in eligible-obstruction.md. A triple must then be maximal and has five neighbors. Two distinct vertices have different neighborhoods by the explicit cyclic adjacency (the neighborhood of i is i+{−1,1,4} mod 8, and a set of size three has no nonzero period mod 8). Thus two independent vertices have at least four neighbors. Singletons have three. In every case the neighborhood size is at least 5/3 times the independent set size.

Use the red and blue samples A and B of eligible-obstruction.md. For each sampled edge touching red and avoiding blue, add one endpoint to the blue set, possibly recoloring a red vertex. If e such edges occur then at least A−e red vertices remain and their entire neighborhood is blue. Hence 3(B+e)≥5(A−e). If distinct link classes i and j lose h_i and h_j vertices respectively to centers, a specified exterior edge between them has inclusion probability

    1/[(m−h_i)(m−h_j)] ≤ 1/[m(m−h)],

since h_i+h_j≤h. Summing expectations in all links and using the original notation for X,F,Y gives

    3Y ≥ 5(1−h/m)X − (8h/m)F ≥ (35/8)X − F,
    59Y ≥ 70(r+s) − 8F.

The exterior bound still yields F≥r because 3m−3h≥2h. Also I≥s+3t−Y/23 because h/(3m−h)≤1/23. Substitution gives

    F+Y+I ≥ s+3t + (1540/1357)(r+s) + (1181/1357)F,

as claimed. This strengthens the admissible center count, while the authors’ original larger cost factor at their smaller threshold remains valid.

## Scope

A universally available ordinary payment for such a bounded-center packing is impossible even with the listed eligibility, connectivity, clique, resilience and extension hypotheses. The family has slack (64m²−16)/3. It does not exhibit the numerical conditions of a minimal strict counterexample, and it leaves open arguments using those conditions, larger packing supports, or the slack of the residual graph.
