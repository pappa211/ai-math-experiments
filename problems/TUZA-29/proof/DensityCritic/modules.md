# Three-contact modules

TUZA-29 • 14 December 2026 • exploratory

Let a graph J have exactly three marked edges S. Assume these are the only edges on which any triangle outside J can meet J, so each other edge of J is used exclusively in J triangles. Write J−B for deletion of edges B. Consider modules with

    ν(J−B) = r for every proper subset B of S,
    ν(J−S) = r−1.

These give a constraint on the collection X of packed exterior triangles. In an assemblage with edge-disjoint modules, where every triangle belongs either to one of the modules or to the exterior list, the packing number is exactly the sum of module ranks r_i plus the maximum number of exterior triangles packable using at most two marked edges per module. Indeed, for each module whose three labels are used one loses one unit internally. Deleting one exterior triangle using an affected label per violating module restores all the constraints at no greater loss. The converse is immediate by the signature.

The five-clique with the three spokes of a star or with three sides of a triangle marked is an example of rank two. It contributes ten edges at the cost of two units of rank before the exterior packing is included. For the density goal m>4ν+μ the gain available to pay for the exterior packing is only two per such module, plus any new exterior edges not in the modules.

A stronger module test asks for more than two units of gain. In any whole graph with all triangles purchasable in full, for every triangle T of J some B⊆S containing the marked edges of T must satisfy

    τ(J−B) = |T∖B| + τ(J−(B∪T)).

In fact a whole-graph optimum buying T uses some subset B of marked edges. Once they are bought the remaining purchases in J must be optimal for J−B, since all edges to which the exterior was entitled remain bought. Also every unmarked edge must be on at least two J triangles when all edges of the whole graph are on at least two triangles.

**Diagnostic.** module.cpp enumerates graph cases with one triangle component, every edge supported, at most three edges of multiplicity one, the rank signature above, and m−4r≥3. On seven, eight and nine vertices no case passed even the displayed cover test for every triangle. The later tests in the program were thus never required. This does not test modules with different signatures or give a finite reduction.

The source generates seven-point bases using NetworkX's atlas. A graph on at most seven vertices can be padded by isolated vertices. The eight- and nine-point extensions use new vertices of smallest and second-smallest degrees, with degree at least two as required in supported simple graphs without isolates. The last two may be ordered arbitrarily in case of degree ties. This supplements the base trials, not replacing them. Packing uses the recursion that a chosen edge is unused or used in one incident triangle. Covering branches on the three edges of any remaining triangle. Labels 0 through 8 are used, with pairs in colex order.

Run from the campaign directory,.

    python3 proof/DensityCritic/atlas.py > proof/DensityCritic/atlas7
    clang++ -std=c++17 -O3 proof/DensityCritic/module.cpp -o proof/DensityCritic/module
    proof/DensityCritic/module 0 3 <proof/DensityCritic/atlas7
    proof/DensityCritic/module 1 3 <proof/DensityCritic/atlas7
    proof/DensityCritic/module 2 3 <proof/DensityCritic/atlas7

The first five stage counts report graph seeds, passing a greedy rank check and support checks, passing the actual rank limit, marked triples passing the signature, and those passing the cover test. A first nine-point job without the degree ordering timed out. The separate optimized jobs are the ones recorded here. No independent computational certification.
