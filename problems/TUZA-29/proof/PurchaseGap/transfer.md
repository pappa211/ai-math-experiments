# Reducing general private-base prescriptions to simultaneous maxima

Ordinary argument. No unrestricted inequality is proved here.

For a maximum packing P of k triangles let B be its edge union. A private page is an external triangle meeting B on one side, called its base. Let F(P) be the set of such bases. Call a packed owner exceptional if more than one of its sides belongs to F(P). An exceptional owner abc has a unique free tip x such that ax,bx,cx are all outside B and form the other edges of a four-clique. Indeed two private pages on two different bases must have the same tip, else both can replace the owner. This also proves uniqueness and the occurrence of pages on all three bases.

For any L outside B let F(P,L) count as bases only those with at least one private page avoiding L. Consider the following assertions for ordinary graphs, with four-cliques allowed.

* (S) For any P without exceptional owners, a cover of size at most 2k contains F(P).
* (W) For any P and any L outside B hitting the three free spokes of every exceptional owner, a cover of size at most 2k contains F(P,L).
* (J) For any two maximum packings P and Q without exceptional owners, a cover of size at most 2k contains F(P)∪F(Q).

The prescription in (W) is supported by packed edges but the other purchases may lie anywhere. Assertion (W) implies unrestricted Tuza by taking all free edges as L. It implies (S) by taking L empty when no owner is exceptional. Below is a very restricted instance of (J) still sufficient for (W). Unrestricted (J) is false.

## A seven-point graph with a shared packed side

Let H have edge set

    01 02 03 04 05 06 15 16 25 26 34 36 45 56.

Use the maximum packings

    P₀ = {015,034,256},       Q₀ = {016,034,256}.

The triangles of H are exactly the four faces on each of 0156 and 0256, together with 034,036,045. A packing using at most one of the last three has size at most three by the two four-cliques. If two are used they must be 036,045, and only 156,256 remain, sharing 56. Thus both displayed packings are maximum. Inspection gives

    F(P₀) = {01,03,26},       F(Q₀) = {01,04,25}.

In particular neither has an exceptional owner. The union has size five. It misses both 056 and 156. Every cover containing the union therefore uses at least six edges other than 34, which is the side shared by the two packings at which H will be attached. This charge is exact, by adding 56.

## The reduction

Start from G,P,L in (W). For each edge in L glue a separate H by identifying 34 with this edge. All other vertices are fresh. Every triangle is old or lies in exactly one attached H, since the only old vertices adjacent to vertices private to a copy are the ends of its gluing edge. Extend P separately by all the P₀ and all the Q₀, obtaining P′ and Q′. They are maximum, of size k+3|L|, by the partition of triangles into old and new and by disjointness from the old P on L.

For an old triangle the number of packed contacts is its old number plus its number of L sides, in either extended packing. Since P is maximum, every old triangle already has a contact in B. It follows that the old private pages are exactly those avoiding L, and no old triangle creates a private page on an attached owner. A new triangle has precisely its within-copy packed contacts, since L is disjoint from B and the copies are edge-disjoint. Thus neither extended packing has an exceptional owner. Their jointly prescribed sides are F(P,L) together with the five specified edges in every copy.

If (J) holds just for these pairs, restrict the resulting cover to G. There were at least 6|L| purchases outside G, so the restriction costs at most 2k and contains F(P,L). Conversely any witness to (W) extends to a cover of the enlarged graph meeting the joint prescription by adding those five sides and 56 per copy. Thus (W) is equivalent to this specific paired test. The packings differ only on independent single-owner swaps, all of them in copies of the same seven-point graph and all swaps entirely away from their gluing edges.

More generally, for ordinary Tuza alone, it suffices to prescribe just the five edges per attached graph in this test. Conversely if Tuza holds, those particular five-edge prescriptions can be met by extending an ordinary cover. Consequently that still weaker test is exactly equivalent to Tuza.

## Two failed strengthenings

1. In K₅ on a,b,c,d,e take P={abc,ade} and Q={abd,ace}. Both are maximum since three triangles would leave a single edge, impossible by even degrees. F(P)={bc,de} and F(Q)={bd,ce}. Neither has an exceptional owner. Their union has four sides and misses abe. This disproves (J).
2. Even independent single-owner swaps are insufficient as a general hypothesis. Start with the four-clique 0123, with face 123 packed in both choices. Attach a separate K₅ at each of 01 and 02. Within each attachment use the pair A={abc,ade}, B={abc,cde} with gluing edge ad. Assign A to the first attachment in P and to the second in Q, using B in the remaining places. Both packings have size five and are maximum by the triangle partition. The two changes of a single owner occur in separate attachments, and can be made independently while remaining maximum. Inside an attachment F(A)={bc,de} and F(B)={ab,de}, unchanged by the gluing. These force at least four purchases outside ad, since ace remains uncovered. On the original owner P has only private base 23 and Q only 13. No original triangle has a private base in an attachment because every such triangle meets 123. Neither packing has an exceptional owner, yet a cover containing all the prescribed sides costs at least 4+4+3=11. The two adjacent original bases do not cover all four original faces. Ordinary cost is at most ten by separate covers.

These examples explain the role of a genuinely shared packed gluing side. The tests do not refute a statement requiring the graph itself to be four-clique-free.

## Computational provenance

The script gadget.py suggested H. Both the reduction and the examples above use only the hand checks given here. The script weak.py probes (W). Both are exploratory and their lack of other examples gives no general conclusion.
