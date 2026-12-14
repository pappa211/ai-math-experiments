# After a balanced-forest theorem

Ordinary argument. The proposed conditional theorem alone has not given me a proof of unrestricted Tuza. The gap is obtaining the forest, or obtaining savings on restoring the rest.

Let G be edge-minimal with τ>2ν, k=ν(G). For every nonempty edge set S we have 2k+1≤τ(G)≤|S|+2ν(G−S). Thus τ(G)=2k+1, every one-edge deletion is tight of rank k, and every two edges can be avoided simultaneously by a maximum packing. Deleting all three edges of any triangle gives a tight graph of rank k−1 by the same bound and appending that triangle.

Write a(G) for the largest induced forest order in the triangle conflict graph. Since any larger bipartition class is a packing, a≤2ν. The proposed theorem says a=2ν implies τ≤2ν. At a least strict counterexample it would therefore force **every one-edge deletion** to be tight with a<2ν by monotonicity of a. Proving that even one such deletion has a=2ν suffices. Proving the converse τ=2ν implies a=2ν in all smaller graphs satisfying Tuza would also suffice. The proposed theorem itself gives no such converse.

## Two obstacles to adjoining rows

1. No supergraph of G with a new triangle preserves rank k. Any new triangle uses at most two old edges, avoid both by a maximum, and append it. More generally assemble edge-disjoint copies of such G and of full four- or five-cliques. If a further triangle is not internal to a piece, rank exceeds the sum of the old ranks. Indeed every G piece can avoid its at most two demands. A clique piece has at most one demand, since two incident edges would already give an internal triangle. In a four-clique choose a face avoiding that edge. In a five-clique center two faces at a point off the edge and pair the other four points avoiding the edge.

2. Splitting a book over opposite edges of a four-clique loses a unit. Abstractly replace e in some of its pages by an opposite edge e′, and add the four internal faces of a new four-clique with e,e′ opposite. Assume all other clique edges are private to the gadget and all other row incidences unchanged. This is a conditional accounting identity, without asserting a simple graph realizes the operation. The rank becomes k+1. Any old packing uses at most one of the opposite edges and can add an avoiding internal face. Conversely using both requires omitting every internal face and dropping one of the two pages on projection. The new cost is exactly 2+τ(G−e), since the unaffected rows see no gadget edge, and buying both opposite edges covers all the rest. In the strict case this loses exactly one unit of τ−2ν. With separate gadgets at a set S the same proof gives rank k+|S| and cost 2|S|+τ(G−S). In particular any nonempty such simultaneous splitting loses the strict violation.

## If the balanced result has component savings

Suppose a maximum packing P of size k and a row-disjoint packing Q of size q together induce a forest. Hall matches Q into P, since otherwise some subset of Q replaces fewer members of P. Let U be the d=k−q unmatched P rows. Delete their physical edges **only if no Q row uses them**. More generally remove the Q rows hit by this deletion and keep the P rows matched to survivors, repeating to closure. A simpler sufficient test is to take any balanced subforest F with q matched pairs such that a packing U of k−q rows is disjoint in physical edges from all of F. The residual G−E(U) has rank q by appending U. If the balanced theorem saves c units there (for instance one per component of F), buying all 3(k−q) deleted edges gives τ(G)≤2k+(k−q)−c. Thus c≥k−q suffices.

The disjointness condition matters. The matching alone does not give it. In the path P₁–Q₁–P₂, whichever P row is unmatched touches Q₁. Deleting it also destroys that matched face. For a fixed matching, orient an arc from matched pair i to j when Qᵢ touches Pⱼ, allowing unmatched P rows as sinks. Exactly the pairs with no directed path to an unmatched P can survive together under deletion of all remaining P rows. This follows because retaining a pair forces each outneighbor to be retained, and taking every pair without such a path meets that requirement.

The exploratory script cuts.py concerns an unfinished, unrelated sparse control. It proves none of the above and is not needed for replay.

