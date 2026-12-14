# Tight branches without a tree hypothesis

Use the assumptions and canonical blocks in TREE.md, but allow arbitrary maximum packings M. Take T in M, with G, Q, A(Q) defined by the components after removing T as in that note. Every such component meets T, although some may meet T at more than one vertex. Rank additivity and the same cover estimate show that at most one A(Q) is non-tight.

Every tight A(Q) is a union of rank-one blocks on four vertices. Each packed member is zxy, where z is a corner of T, x,y are outside T, and the fourth vertex w belongs to a different packed component after removing T and is outside T. Each block contains zxy, wxy and at least one of zxw and zyw. No exterior member uses xy. Every one of zx,zy,wx,wy has an exterior contact.

## Proof

For any block K of A(Q), its shadow is complete on its vertices. At most one vertex of K belongs to T since no side of T survives in G. All vertices of K except possibly one are represented by the packed members of K. A member exterior to K using one of its sides cannot belong to another block of A(Q), by disjointness of the block shadows. It must either meet a side of T or meet a packed side of another component. In the first case its common side with K contains the T-corner of K. In the second it contains the possible unrepresented vertex of K in that other component.

Thus contacts are through at most two vertices. Two distinct ones can occur only when they are the T-corner z in Q and an unrepresented vertex w in another component outside T.

A cone of rank at least two has at least five leaves. Two leaves can be chosen outside these contact vertices. Their pair has multiplicity one, a contradiction.

For a five-vertex block K, all five vertices are represented, so contacts are only through its T-corner z. Write T = zab and consider two distinct-index pages zai,zbj. They can be combined with a packing of size k−3 outside K and T. Start with M without those three members. To avoid ai or bj if necessary, replace the full packing of any auxiliary block of A(Q) containing that side by a maximum packing avoiding the side. Every canonical block admits avoidance of one arbitrary side. The two loose sides cannot be in the same auxiliary block, since such a block would contain both a and b and hence ab. Any conflict with ai or bj must be inside A(Q), since i,j are in Q. All replacements remain compatible with the rest of M because a member of A(Q) meets neither T nor any packed side in the other components. This gives a packing of size k−1 outside K. The five-vertex argument in TREE.md now applies unchanged, ruling out K.

For a rank-one block K both contact vertices must occur by the rank-additivity and blocker arguments in TREE.md. They are z,w as above. The pair xy has no exterior contact, so multiplicity at least two gives exactly the two members zxy and wxy on it. The absence of a two-side cover of the neighborhood of each of those members gives the four exterior contacts, just as in TREE.md. ∎

## Consequences

If Q meets T at just one corner, its packed triples all have that same corner. Their other vertices are distinct and low in M. If Q meets T in two or three corners, every packed triple is centered at one of them. In particular, whenever M without T is connected and nonempty, its unique part must be non-tight, since no other component could contain the required fourth vertex.
