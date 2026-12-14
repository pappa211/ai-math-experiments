# Layer investigation checkpoint

The prescribed two-layer assertion and the weaker existence assertion remain open. The ordinary argument in reduction.md is unreviewed.

The diagnostic pair.cpp tests a possible way around the three-face and four-face obstructions. It starts by checking unbought p with deletion cost loss one, screening for any that cannot be avoided entirely. It records when both layers are forced to use p. Among doubly screened pairs losing only one unit of cost together it checks whether a layer assignment avoids p in layer one and q in layer two. A search that stops at these screens would not by itself exhaust all two-port obstructions, since avoiding p alone may still require both layers to use q. Build the executable from pair.cpp and run from the campaign root.

    clang++ -O3 -std=c++17 proof/LayersAttack/pair.cpp -o proof/LayersAttack/pair
    proof/LayersAttack/pair 6 0
    proof/LayersAttack/pair 7 100000
    proof/LayersAttack/pair 8 25000

The six-point test uses all critical families. The remaining two sample critical families by deleting dispensable members in random order, using the default seed. Observed stdout follows.

    n=6 critical=28212 covers=943602 forcedpairs=51540 disjoint=0 adjfail=0 dup=0 calls=52986312
    n=7 critical=99677 covers=20563253 forcedpairs=73332545 disjoint=0 adjfail=0 dup=0 calls=2236400257
    n=8 critical=24985 covers=17567831 forcedpairs=55906405 disjoint=0 adjfail=0 dup=0 calls=2894357351

No unconditional conclusion is based on these tests. A further possible line is to use that a fixed assignment can have its layers independently swapped on each connected component of the conflict graph. Thus in the extension problem each leg pair must either include a doubly used leg or connect two opposite occurrences in the same component. In the all-private case the projected selected edges on unpurchased resources form paths and even cycles. This latter form of blocking requires the two legs to be the endpoints of one even-length path. The symmetric difference of the path labels is then exactly the missing label, as point sets. This blockage creates an odd closed trail or an odd cycle somewhere in the graph formed by those labels together with the missing label. Saturated legs and nonprivate members remain uncontrolled.
