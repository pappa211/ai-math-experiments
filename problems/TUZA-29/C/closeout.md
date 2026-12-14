# C. Frozen results and remaining gap

The unrestricted conjecture is **unresolved** in this assignment. No graph violating Tuza was found. The all-graph block assertion in first.md is still an unproved sufficient condition. All proofs here are ordinary arguments. There is no Lean certificate or external review.

## Frozen statements and proof dependencies

- C1 in common-tip.md is an all-graph lemma for an arbitrary subfamily of a fixed maximum packing admitting chosen private pages. It handles only the specified common-tip pair constraints. Its cycle conclusion and vertex-cover bound do not implicitly handle the other triangle types.
- C2 in C2-proof.md is the K4-free all-private theorem for any given maximum packing. Every packed owner must have a private page relative to that same packing. The restriction does not require that the pages be disjoint. Packed three-spoke triangles are included. The initial concern in the C1 paragraph of statement.md about mixed paid and free constraints was resolved for these hypotheses by the outgoing-direction argument in C2.
- C3 and C4 in C3-proof.md and C4-proof.md establish a packed-edge cover of size at most 2ν for an all-private maximum packing provided **no** size-ν edge-disjoint K3/K4 family in the graph has a K4 block. C3 also places a condition on complementary spokes, and C4 removes that condition. Read C4 with the preliminary, two-step and final forest arguments of C3. In the equal-outer-color promotion one must remove the controller of a paid color as well and insert its private page, as recorded in both files.
- C5 in C5-proof.md concerns a fixed family maximizing first its number of K3/K4 blocks and then its K4 count. Deleting all selected K4 supports must leave a K4-free graph and all remaining K3 owners must have private pages there. It permits K4 blocks and is distinct from C4.
- C6, C6a and C7 have the precise setting below. These are separate K4-free restrictions and do not assume a reduction from general graphs.

## Diamond setting

Let G be a finite simple **K4-free** graph. Choose ν pairwise edge-disjoint blocks, each a singleton triangle or a diamond (two triangles sharing their spine). Maximize the number q of diamonds among such families. An external triangle avoiding the selected spines is a contact if it uses exactly one singleton edge. A contact side of a singleton is an edge of that singleton occurring in at least one contact. Let p_i count singletons with exactly i contact sides for i=0,1,2,3. These are block-relative counts, distinct from private-page types under a fixed orientation. In particular q+Σp_i=ν.

C6 in C6-proof.md states that if p_0=p_1=0, there is an edge cover of the triangles drawn entirely from the block supports with size at most 2ν−9p_3/32. The selection uses the spine and one wing of each diamond, the two contact sides of each two-sided owner, and a variable number of sides of each three-sided owner. The count follows by expectation. The key available-side exclusion in part 2 holds regardless of p_0,p_1.

When other owners are present, selecting all three edges of each zero- and one-sided owner and using C6 on the others gives the immediate bound 2ν+p_0+p_1−9p_3/32. One can instead choose a random wing in each diamond independently with probability s, choosing none there otherwise. Each three-sided owner then contributes in expectation 3(1−s/4)²+2(s/4)³, by the same count. This gives an excess over 2ν of at most p_0+p_1−q(1−s)+p_3(1−3s/2+3s²/16+s³/32), for any 0≤s≤1. This numerical relaxation alone has no universal sign.

C6a in mixed-multi.md gives the exact necessary wing configurations for binary conflicts between a spoke of a one-sided owner and an available side of a multisided owner. It also excludes triples consisting of one such spoke and two multisided available sides. It does not discharge the wing configurations it identifies.

C7 in C7-proof.md states that if p_0=0 and every diamond tip belongs to no other block of the family, then a cover of size 2ν−q is obtained by taking all q spines and precisely two edges in each singleton. The tip condition includes other diamonds and singletons. Outside edges not belonging to blocks are allowed. The proof does not require simultaneous activation of all contacts and does not silently assume a private page in a single fixed packing.

## Comparison to the local baseline

The comparison uses the local TUZA-1–26 synthesis and the TUZA-20 and TUZA-21 dossiers. It is not a literature priority claim.

- TUZA-20's [book interface](../../TUZA-20/notes/prior_art_book_interface.md) explains the known book-cover construction. In a K4-free graph opposite tip edges are missing, so taking every singleton edge and every diamond spine costs 3ν−2q. C6 improves on that count when (ν−q)−q+9p_3/32 is positive. C7 saves exactly ν−q edges from that construction under its hypotheses. The active-page selection argument originates in that book framework. The present proof obligations are the additional endpoint exclusions and the global counts.
- TUZA-20's compulsory-gain rules are refuted by its C01/C02 controls. C2–C4 do not prescribe all gains. The reciprocal-pair and marked-spoke analysis makes coordinated choices and keeps all three-spoke triangles. The new scope does not assert arbitrary all-type-one sufficiency in graphs admitting a size-ν mixed family containing a K4. The archive's common-vertex packing result has different hypotheses, and no common vertex is required here.
- TUZA-21's Clebsch cone concerns private triangles relative to a minimum cover, whereas C1–C5 use private pages relative to a maximum packing. The cone satisfies the first block condition by taking all spokes. See controls.md and testfamily.py for the finite checks on the other archived obstructions. The tests are bounded controls only. The provisional mixed.py is an exploratory search over local identifications, not an exhaustive census or a proof.

## What is missing

A general solution would require a mechanism for actual mixed triangles in the presence of zero-private owners and, for the clique approach, unrestricted crossing triangles involving K4 blocks. The obstruction cannot be removed just by assuming an all-private packing exists. For example K_(2,2,2) has a decomposition into four triangles (take the parity-zero triples on the three binary parts). Every maximum packing uses all twelve edges. There are no private pages, the maximum diamond count is zero, and all four singletons have no contacts. This graph satisfies Tuza but lies outside the activation hypotheses.

In the diamond approach, choosing orientations independently for different one-sided owners is invalid. Opposite demands on a common diamond and a controller's private page conflicting at a different diamond can prevent the suggested simultaneous augmentations. The unrestricted cases with shared tips, one-sided interactions, and uncovered triangles involving zero-contact owners remain unproved. The additional binary-only ideas discussed in working messages have not been promoted to the frozen results. No argument here justifies replacing an arbitrary graph by a K4-free graph with these properties.
