# Independent local audit of the three-unit jump

**PASS on the stated finite assertions.** The design in [design.md](design.md) was frozen before inspecting the proposed proof (SHA-256 2c51f0a8d2b1ba8a3dc81167ee9449696d52422d6760fd47ff79ebd91847dd47). I subsequently read the proof and used its positive witnesses. The [checker](independent.cpp) reconstructs the input, uses different cover and subfamily algorithms, and checks all witnesses used. This is an AI computational audit. The native compiler and machine arithmetic are trusted. No Lean formalization, independent human review, or publication is implied.

## Checks

* The eight seeds generate 66 triples. Each vertex in a packing uses at most eight pairs and contributes at most four incidences, so the packing has at most 13 triples. The complement of a packing of size 13 has six edges on ten vertices with all degrees odd. Therefore it is a three-star and three disjoint edges on the other six vertices. I enumerated the 12,600 possible complements and decomposed the remaining edges by branching on a pair of minimum multiplicity. This gave exactly the 3,183 distinct packings in the certificate.
* For the 55-member J retaining only triples through 9 that also contain 0 or 1, and all triples avoiding 9, none of the 3,183 packings survives. I also checked the supplied packing of size 12 in J.
* Split the vertices into 0 through 4 and 5 through 9. Fix the set X of unchosen cross pairs. Each mixed triple with both cross pairs in X forces its internal pair. All other mixed triples are already covered. For each side precompute the least size of a superset of each 10-bit mask covering all triples internal to that side, by dynamic programming over supersets. Minimize 25 − |X| plus those two costs for the forced masks over all 2^25 sets X. This gives τ(H) = 20, τ(J) = 17 and τ(H minus g) = 19 for each of the eight generators g. Every single deletion is a translate of one of these cases.
* For the universal bound suppose a bad subfamily has packing number at most 12 and cost at least 18. Normalize its omitted members to have lexicographically greatest omission word on the 025 orbit. This gives 60 patterns. At each search node choose a packing of size 13 avoiding all omitted members. Split on the **first** undecided member of that packing to be omitted, retaining each earlier one. If no member of the packing is undecided, it is wholly retained and the node is impossible.
* For each supplied set of at most 17 pairs the checker computes its residue, the triples missed. A bad subfamily must retain some member of every residue. When all but one member of a residue of size three or four are omitted the last member is forced retained. Larger residues are checked opportunistically for full containment in the omission set. When no packing survives, the program demands an explicit cover residue contained in the omissions, allowing cyclic rotation of the witnesses. The search therefore cannot pass on the absence of a packing alone. The reduction in the number of undecided members at every split proves termination. The entire [run](audit.log) used 5,579,425 recursive calls, 13,650,177 attempted omissions, and 58,287 direct terminal lookups allowing rotations.

The first trial [initial.log](initial.log) stopped after the cost and witness tests with exit 1. It required the original lists to prune every branch immediately even after changing symmetry orbit. The original generator learns covers in a selected 014 orientation. The completed version explicitly tests rotated witnesses at terminal nodes. A rotated witness is valid because the cycle acts on H. No exhaustive list of cover residues is assumed.

## Assessment of the supplied proof

The packing and cover pruning, branching, and cyclic symmetry arguments in rotate.cpp are sound for this input. The checker alone reads H from the certificate and verifies closure under rotation. The exact equality with the stated union of orbits is checked separately by sharp.py and by the independent checker here. For an entirely self-contained replay of the named family use either the pair of supplied checks or the independent checker. The elementary argument bounding the packing number of J is valid, including the disjoint-base-pair requirement for two triples through 9.

The example refutes the unrestricted assertion that one can lower the packing number by one at a cover loss of at most two. The slack 2ν − τ is six. All 45 pairs occur, so a graph containing all these triples as triangles on these vertices also contains the other 54 triangles of the complete graph. The example leaves both the tight-family version and ordinary graph Tuza open.

## Historical replay from the campaign root

    c++ -O3 -Wall -Wextra -std=c++17 review/JumpControl/independent.cpp -o review/JumpControl/independent
    review/JumpControl/independent < proof/JumpControl/10725.cert

The original check succeeded. The following digests refer to distributed files. The command examples in the [guide](../../proof/JumpControl/README.md) have been adapted. Its original digest is omitted.

    ca7ac408667c8a649bde3a0fe1036c82f7cb06a7c4df1fbeb908ae4edab6bd9f  proof/JumpControl/10725.cert
    50175bc829bca18fafe882d998e9db6cd0ecae3315e4159c87ee90dcdb04684d  proof/JumpControl/rotate.cpp
    fb28b4cf6d59df9f34d3c5403784092852e2f4431cc7a2e4ac16c0b1bd538d55  proof/JumpControl/sharp.py
    65000f1d78b368fd41cedd82a2dde732161b1e9e187d69b13de524a9316e27c1  proof/JumpControl/check_subfamily.py
    e5acc4cc31181afef854345b19e7034dc1a6e90b20f148a5669bc056af84019a  review/JumpControl/independent.cpp
    2adead099c1e46fb9bfba53f7e7f26bdde26633db1ec395f4003b0818f8cb467  review/JumpControl/audit.log
