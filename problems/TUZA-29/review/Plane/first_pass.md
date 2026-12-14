# TUZA-29 independent plane review, statement only

I used the definitions and assertions in the assignment before seeing candidate proof paths or other project mathematics. This is an ordinary mathematical verification.

## Cover cost

A plane of order 3 has 13 points, 13 lines, four points per line and four lines per point. Each pair of points determines a unique line. A set with no three collinear has size at most four. Indeed five such points would determine only secants through each of the five, since each sees the other four on four distinct lines. From an outside point these lines would partition the five into pairs, impossible. A four-point example consists of the three coordinate points and [1,1,1] over the field of three elements.

For a cover of F let S consist of points p with vp omitted from the cover. The cover buys 13−|S| spokes and must buy all pairs inside S. The line triples have disjoint pair sets across lines. On one line, if s points lie in S, the minimum cost including the required pairs is 2, 2, 2, 3, 6 for s from 0 through 4. Two disjoint pairs cover all four triples and a single pair never suffices. Three required pairs on three points already suffice. This cost is 2+C(s,3). Thus
     
    τ(F) = 39 − max_S (|S| − number of collinear triples in S) = 35.

Deleting one point per forbidden triple leaves an admissible set with size at least the optimized expression, and any four-point example realizes 4. The same deletion argument applies to mixtures of forbidden pairs and triples.

## Full fans

For the apex v, the link is complete on 13 points. A matching I removes two triples for each edge on a line, with opposite edges together removing all four. The local costs for 0, 1, 2 matching edges are respectively 2, 1, 0. Thus τ(Q_v−I)=26−|I|, the maximum score is 32 and g_v=3.

For a plane point u one can maximize over maximal matchings. In general, adding one link edge loses at most one residual cover unit, since buying that edge covers everything additionally removed. The link consists of four disjoint triangles on the groups L−{u} for lines through u, joined to the universal vertex v. Every maximal matching matches v to some x, pairs the two other points y,z of x's group, and chooses one edge on each other group. Indeed, if v were free there would always be a free group point.

The residual has the nine full lines avoiding u plus the spoke triples on the 11 points excluding u and x, except for the four matching edges inside groups. Every remaining group triple vanished with its matching edge. For S among those 11 points with spokes unbought, the cost is

    11−|S| + 18 + (# triples in S on the nine lines)
                    + (# same-group pairs in S outside the matching).

Here x still occurs on the full lines. Their pair costs use the same local table as before. Group pairs lie outside all nine lines. The largest subset avoiding both kinds of forbidden sets has size four. Such a subset never takes three from one group and hence is an arc. To exhibit four, take y and z, take any p in a second group, then take q in a third group avoiding the lines yp and zp. They exclude at most two of the three choices. This yields the residual cost 29−4=25 for every maximal matching, score 10+25=35 and g_u=0.

## Partial fan

For P={uyz,vux} on the line L={u,x,y,z}, deleting all triples sharing a pair with P removes precisely the four line triples on L and the spoke triples involving u, x or the pair yz. In fact no pair inside L belongs to another plane line. There remain twelve full lines and the spoke triples on the 11 points excluding u,x except for yz. No extra group pair is required. Since only two points of L are eligible for unbought spokes the forbidden triples are precisely all collinear triples on those 11 points. The preceding y,z,p,q witness still applies. Therefore

    τ(F−N[P]) = 24+11−4 = 31,     2|P|+τ(F−N[P]) = 35.

## Gluing and implications

Use as blocks the lines of a plane of order 13, which exists by the same projective construction over the field of 13 elements. There are 183 blocks and points. The 14-regular bipartite incidence graph has a perfect matching by Hall's theorem, since any k lines have 14k incidences on at least k points. Mark the matched point as the apex of each block and install one F there. Every point now serves as apex once and ordinary point 13 times. Blocks meet in one point. Hence covers and packings split exactly by blocks, and at a fixed u the links of incident blocks are vertex-disjoint. Deleting a matching edge only affects its own block. Thus the maximum fan scores add over incident blocks, with all other blocks contributing their entire cover cost. Each g_u in the union is 3. A partial fan from an incident block with u ordinary still realizes equality because it removes nothing in any other block.

This obstructs the proposed full-fan step for arbitrary triple families. Neither F nor the union is a counterexample to the covering-packing inequality. In fact ν(F)=19. At most one plane triple can be packed on each line, and at most six spoke triples can be used. In an affine chart pair the infinity points for horizontal, vertical, slope 1 and slope −1 respectively with (0,0), (1,0), (2,0), (0,1). Pair (1,1) with (2,1) and (0,2) with (1,2). The six disjoint pairs lie on six distinct lines, so one plane triple per line can be chosen avoiding its designated pair, alongside the six spoke triples. Thus 2ν−τ=3 per block. Also any graph realizing the triples as its entire triangle family would need a clique on every block because all pairs appear. It would then contain noncollinear ordinary triples missing from F. Hence the obstruction does not directly disprove the analogous step on graph triangle families or resolve unrestricted Tuza.
