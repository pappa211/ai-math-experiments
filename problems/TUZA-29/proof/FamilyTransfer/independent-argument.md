# Conditional transfer from critical tight components

Independent first argument, before looking at other notes, 2026-12-14 UTC.

For a finite simple triple family F, a packing consists of triples sharing no pair, and a cover is a set of pairs meeting every triple. Write nu and tau for their optimum sizes. The shadow is the set of pairs occurring in triples of F. Components below are pair-disjoint subfamilies, so their packing and covering numbers add.

Assume every nonempty critical tight H (tau = 2 nu, deleting any triple lowers tau) is a union of pair-disjoint components of the following forms.

1. The cone on 2r+1 leaves (r >= 1) with apex o, consisting of all oab for distinct leaves a,b.
2. All triples on five points except two triples with exactly one common point.

Take a least-cardinality counterexample F to tau <= 2 nu. Set k = nu(F) >= 1. For any T in F,
2k < tau(F) <= 1 + tau(F-T) <= 1 + 2 nu(F-T) <= 1 + 2k.
Thus tau(F-T) = 2k and tau(F) = 2k+1. Choose H inside F-T minimal with tau(H) = 2k. By least-cardinality choice of F, H satisfies tau(H) <= 2 nu(H), hence nu(H) = k. It is nonempty, critical and tight.

For any X in F but outside H, every maximum packing of H must use some pair of X. Since component packings combine independently, some component C admits no maximum packing avoiding the pairs of X.

For a cone C, a maximum packing is any near-perfect matching of the leaves, with the apex adjoined. If X contains o, it has at most one leaf since X is not in C. Leave that leaf exposed, if any. If X omits o, only pairs among its leaves matter. With at most two leaves one can avoid their pair by leaving one exposed. With three leaves and r >= 2, leave one exposed, match the other two to distinct leaves outside X, and pair off the remaining leaves. Thus the only obstruction is X equal to the full set of three leaves when r = 1.

For a component C on five points write its omissions as zab and zcd. A packing has size at most two, since three pairwise compatible triples would have union of size at least 9 - 3 = 6. The packings {zac,zbd} and {zad,zbc} each have size two. To avoid a prescribed pair containing z, use {abc,zad} if the pair is zb or zc, and {bcd,zac} if the pair is zd (for za one may use {acd,zbc}). To avoid a prescribed pair not containing z, at least one of the first two displayed packings works. Hence X must lie entirely within the five points, since otherwise at most one of its pairs belongs to C.

Complete the three-leaf cones to all triples on their four points and the five-point components to all triples on their five points. Leave the larger cones unchanged. The preceding argument proves this union contains F. For four and five points, partition into parts of sizes 2+2 and 2+3 respectively and take all pairs within parts. The resulting covers have size 2 and 4 respectively. For larger cones take every spoke except one, at cost 2r. These covers total 2k, a contradiction.

In particular apply the family inequality to all triangles of any finite simple graph. The cover may discard pairs outside the graph, and the packing agrees with edge-disjoint triangle packing.

The only classification consequence actually required in this argument is the following extension property. Define B(H) by all triples X on the ambient ground set such that every maximum packing of H uses a pair of X. It suffices to prove tau(B(H)) <= 2 nu(H) for nonempty critical tight H. More weakly it suffices to cover H plus any subfamily of B(H) whose simultaneous addition does not increase nu, at that same cost. The condition on B(H) alone may be too strong if some simultaneous additions increase nu.
