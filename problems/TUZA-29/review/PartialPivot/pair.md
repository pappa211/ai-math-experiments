# Two prescribed neighborhoods still need not force a fan

Independent extension, 14 December 2026. This uses the simultaneous realization of [core.md](../../proof/PartialPivot/core.md). A fan passes if deleting its k triangles' edges drops the triangle transversal number by at most 2k.

## Which regular links pass the one-link test?

Let J be connected, triangle-free and d-regular with d ≥ 3. Let M be a nonempty matching, k its size, P its endpoints, R the edges other than M touching P. Here b(M)=vc(R).

Then b(M) ≤ k **if and only if M is perfect and J−M is bipartite**. In fact, let a vertex cover of R of size at most k use x vertices of P and y other vertices. Each of the 2k−x uncovered vertices of P has d−1 edges to this cover, so

    (d−1)(2k−x) ≤ (d−1)x + dy ≤ (d−1)x + d(k−x).

Consequently (d−2)k ≤ (d−2)x, so x=k, y=0, and the inequalities are equalities. Every remaining incidence at a covered vertex of P goes to an uncovered vertex of P. Thus there is no edge from P to its complement, and connectivity makes M perfect. The cover and its complement give the required bipartition. Conversely the smaller part of a bipartition suffices.

For d=3, existence of such M is equivalent to a proper 3-edge-coloring. Removing one color gives even cycles and conversely one can alternate two colors on those cycles.

## Preserving another vertex's entire neighborhood

Let F be a graph in which every link is d-regular of girth at least five, with d ≥ 3. Fix two distinct vertices v,u and put X={v,u}. Allow arbitrary extensions containing F as an induced subgraph and preserving both neighborhoods as in core.md. For every fan based at v, with notation J=F[N(v)], M,k,P,R as above, the simultaneous worst drop from core.md equals

    k + vc(R).

By symmetry this holds also at u, in the **same** extension. No connectivity or nonbipartiteness assumption is needed for this statement.

We prove this by giving D for the lower bound in core.md. The one-link result gives the upper bound. Write L=F[N(u)], W=N(u)∩N(v). Denote by A the edges incident to v or u, and by B the other edges. In every case specify H ⊆ B and use D=B∖H. The only uncovered triangles needing payment are pages at v or u and, if adjacent, triangles vuz for z∈W. All q and h below refer to the definitions in core.md. In particular h permits additional purchases among H.

### Adjacent v,u

W is independent since J is triangle-free. For z∈W, choose a neighbor l(z) of z in L other than v. All l(z) lie outside W, and no two coincide since L contains no 4-cycle. No edge of B lies in both links. Hence h(D)=q(D) since each extra purchase from H can be replaced by one spoke of the unique relevant pivot, at the same cost or less.

If u is matched, say uw∈M, put H=(R−u) ∪ {w l(w)}, where R−u denotes removal of the vertex and its incident edges. If u is unmatched put W₀=W∖P and H=R−u together with z l(z) for all z∈W₀. In either case H is triangle-free, since its added edges are leaves outside J. It avoids S∩B. Write t for the number of added edges.

In a full cover using D, if vu is bought then the cost in A is at least

    1 + vc(R−u) + t ≥ vc(R) + t.

Indeed the added edges force t distinct purchases at u. If vu is unbought then for each z∈W with uz∈R one must buy vz or uz. The bought spokes at v already cover R−u. Counting the extra uz purchases as if they were vz therefore gives a cover of R. None of these extra uz can be a purchase for one of the added edges, since uw∈M in the matched case and uz misses P for z∈W₀ in the unmatched case. Thus again h(D) ≥ vc(R)+t.

In the matched case t=1, |S∩B|=k−1 and q_S(D)=0. The extra page uses uw, all pages on R−u touch deleted spokes, and vu is deleted. In the unmatched case |S∩B|=k and q_S(D)≤t by buying all uz for z∈W₀. These handle the extra pages and every surviving vuz. Both cases give the desired bound.

### Nonadjacent v,u

The overlap F[W] is a matching, allowing isolated vertices. Otherwise for some z∈W with distinct neighbors a,b in W the link of z contains the 4-cycle v,a,u,b,v. Let R₀=R∩E(F[W]) have size t. For each e∈R₀ choose one endpoint z_e and a neighbor l_e of z_e in L outside W, with the l_e distinct. To see this, a subcollection of j edges gives 2j endpoints, each with d−1 neighbors outside W. The total number of distinct such neighbors is at least 2j(d−1)/d ≥ j. Apply Hall's theorem with the edges as the left side.

Take H=R ∪ {z_e l_e : e∈R₀}. This is triangle-free since the added edges are leaves outside J. It avoids S∩B, whose size is k. In the residual buy uz_e for all e∈R₀. This pays both the added pages and the shared pages, while all pages at v are covered or deleted. Thus q_S(D)≤t.

For h(D), consider any extra purchases in H. Those in R, together with the purchases of v-spokes, cost at least vc(R). Each such rim purchase could be replaced by a spoke for purposes of covering the v-pages alone. The t triangles u z_e l_e are edge-disjoint and avoid all those purchases, so at least t more are needed. Hence h(D)≥vc(R)+t as required.

## Consequence

Take F to be the graph of disjoint pairs on seven points in [exterior.md](../../proof/PartialPivot/exterior.md). Its links are Petersen graphs, which are cubic and triangle-free. They have no 4-cycle since any two different pairs among five points have at most one common disjoint pair. By the verified Petersen table, for any prescribed pair of pivots in F, there exists one extension preserving their full neighborhoods and F as an induced graph in which **every** nonempty fan centered at either pivot fails. The extension is four-clique-free because each fresh path square is, and the marked edges are isolated before adding paths. Padding all non-A edges as in exterior.md preserves this and gives every edge multiplicity at least three. The realization can be made to satisfy Tuza, for instance by adding one disjoint balanced complete tripartite component of sufficiently large order.

In F itself each one-triangle fan passes. The result only rules out forcing a passing fan at either of two frozen pivots by their full links and arbitrary induced information away from them. It does not rule out a passing fan at some vertex of every graph. The adversarial extension depends on the pair.
