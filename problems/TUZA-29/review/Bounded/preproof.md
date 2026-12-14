# Independent checks from the statement

I recorded these tests before reading either proof file.

Let m(G) be the maximum size of a triangle-free edge set. For a packing of p triangles with union of edges D, the claimed loss equals 3p minus [m(G) − m(G−D)]. Thus the required conclusion means an optimal triangle-free set can avoid D with a loss of at most floor(83p/100). Equivalently one can extend D to an edge cover hitting the triangles with size at most τ(G) + floor(83p/100). In particular, for p=1 every individual permitted triangle must be wholly in some minimum cover, possibly different covers for different triangles. Having a separate extension for each triangle would be insufficient. More generally, when p=2 the loss must be ≥5.

For X={x}, the triangles through x in F correspond to edges of the triangle-free graph H on its neighbors, and the tested packings are exactly matchings in H. For any extension, writing R=G−x and B for a triangle edge cover of R, the optimization is

τ(G) = min_B [|B| + vc(H−B)],

where vc denotes ordinary vertex cover. After removing the triangles of a matching M the analogous terms use R−M and H−V(M). A simple attack is to force every boundary edge in H via external books. This kills every triangle through x in a cheapest outside cover, giving τ(G)=τ(R), so the drop is at most |M|. If no external triangle uses any edge in H, a minimum cover containing all three edges of a triangle through x is impossible by redundancy of its opposite edge. A successful construction needs a coupled outside optimization while retaining many compulsory spokes. A plausible source of robust spoke losses is a dense triangle-free link with small independence number, but a bound on its independence ratio alone has additive error that cannot handle p=1.

For X of size >1, triangles with two or three vertices in X have fewer or no edges in R. They require a separate argument, even though all the cross-edges in the packing are disjoint. In particular, a triangle wholly in X cannot gain any cover loss directly from the outside part. Also, high triangle multiplicity is required for new gadget edges as well as for original edges incident to X. I will test these points against the proposed formulas.
