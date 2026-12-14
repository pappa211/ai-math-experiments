# Joining a projected matching complex with internal choices

Private, working note, 14 December 2026. This is an open route with several controls, not a Tuza proof. Homological estimates here are conditional.

## Split and internal triangles

Fix a vertex cut. Write E for all internal graph edges, W for all crossing graph edges. Every split triangle has one internal color and two W sides. Its projection to W is an edge of a simple graph L with that color. Let A⊆E be the active colors, and Z=E−A. Write ν_in(S) for the triangle packing number using only internal edges of S, and analogously τ_in. The projection makes no assertion about triangles wholly within E. Write L[S] for its edges colored in S, including all occurrences. For t=τ(G) one has
    t=min_{U⊆A} |U|+τ_in(E−U)+vc(L[A−U]).
Here vc denotes the ordinary vertex-cover size of a graph. The upper bound is a cover by purchase of U, an internal cover and a crossing cover. Conversely split a minimum cover into active purchases U and other purchases. The inactive ones must cover all internal triangles outside U, and the crossing purchases cover L[A−U].

Let M be the simplicial complex of edge subsets of L with maximum degree two and no odd cycle. Such a set is a disjoint union of paths and even cycles, and at least half its edges can be selected as a matching. If its colors are distinct, the projected edges represent actual graph triangles and the chosen matching is an edge-disjoint triangle packing. L is triangle-free when G is four-clique-free. Three pairwise incident physical crossing edges have a common endpoint, and closing all three pairs requires a four-clique in G.

## A stronger hereditary dummy complex

For a subset S of supplied colors put
    r(S)= max_{T⊆S} |T|+2ν_in(E−T)
        = max_{P packing on E} 2|P|+|S−E(P)|.
For any internal packing take every supplied color outside its support, and conversely for any T take an internal packing avoiding T to get the equality. In particular r is monotone and each added label raises its value by at most one. Its sublevel complex
    D={ S⊆A : |S−E(P)|≤t−1−2|P| for every internal packing P }
is Alexander dual to
    C={ B⊆A : r(A−B)≥t }.
The empty and void cases are interpreted by the displayed formulas.

Give every active color one dummy vertex of C. If one can select one vertex of each color as a face of the abstract join M*C, the projection gives a rainbow path and even-cycle system with set S of colors while A−S∈C. Keep just the projected rows outside a maximizing internal packing P. One retains a rainbow path and even-cycle system. Taking a matching and adjoining P gives a packing of at least t/2. Conversely a projection with color set S and r(S)≥t has such a joined face. This shows why the max-over-subsets envelope is legitimate. The hereditary hull of an initial test requiring |S|+2ν_in(E−S)≥t and the same for all supersets is more restrictive. Likewise, testing |S|+τ_in(E−S)≥t leaves a known obstacle at all single-vertex cuts by proof/AverageFan/graph.md.

Let η be the smallest i+1 for nonzero reduced homology in dimension i over a fixed field, and infinity for acyclic complexes. By the usual homological topological Hall sufficient condition, it would be enough that for every R⊆A
    η(M on projected edges of colors R) + η(C restricted to R) ≥ |R|.
For nontrivial restrictions whose dual is a nonvoid complex, Alexander duality translates this to requiring that
    D_R={S⊆R : S∪(A−R)∈D}
have no nonzero reduced homology of dimension η(M[R])−1 or higher. For a single pivot x this L is simply G[N(x)] with unique labels, and all internal triangles are on G−x. If G is four-clique-free, an internal triangle uses at most one such active label, since two would imply all three and then a four-clique.

## Controls

1. In the octahedron K_{2,2,2}, cut into two full triangles. Every edge lies in two triangles, and there are eight triangles. Four purchases between any two parts show τ=4. All six internal colors are active. L is a six-cycle, so vc(L)=3. For a proposed older dummy complex requiring all triangle-free subsets of omitted colors to have size at most |A|−τ=2, the complex has every pair and only the two old triangles as larger faces. Its η is two. Thus replacing η(M) by vc(L) in that older test would fail on the full label set. The actual M is a simplex, resolving this particular example.
2. Take a triangular prism R and add a universal vertex x. Here τ=5. To see the upper bound, buy three spokes and two old edges. At the two old three-sets numbered 1,2,3 and 1',2',3', leave unpaid spokes to 1,2,3', and buy edge 12 and any one edge of the other triangle. For a lower bound, at most two spokes are bought in any cover of cost four since both old triangles need purchases. Leaving at least four spokes unbought requires all prism edges between those four endpoints. If they have counts 3+1 or 2+2, this includes either three triangle edges and one matching edge, or two triangle edges and at least one matching edge. Either case exceeds the remaining budget at cost four. Leaving five vertices demands even more, namely at least the three edges on one side, one on the other and two matching edges. Leaving all six demands nine.
   The two old triangles already pack and use all six old nonmatching labels. The complex D is exactly the join of the two boundaries of triangles on these two triples. A matching label cannot occur in D by the full old packing. Selecting all of one triple fails its inequality from the other old triangle. These restrictions also suffice for every packing, including the empty one. Thus D has nonzero H₃. An exploratory binary homology check reports η(M(prism))=4, so this sufficient topological test fails for the prescribed pivot. However, choosing just one matching label and using the two old triangles gives r=5. This is an obstruction to a criterion, not to the numerical inequality.

## Experiments and scope

Source enhanced.py imports flags.py and computes the indicated complexes over the field with two elements. Its predecessor join.py uses instead the down-closure of the cheap witnesses in the unmaximized test. Run, from the campaign root, e.g.
    python3 proof/GlobalAperture/enhanced.py all
    python3 proof/GlobalAperture/enhanced.py tf
Cases with more than twelve active colors are omitted, and the search only considers restrictions of size at least three. It relies on a comparison with vc before computing η(M), so in graphs with four-cliques the reporting can miss additional failures where η(M)<vc. These runs are exploratory only. No conclusion for K4-free graphs has been established.
