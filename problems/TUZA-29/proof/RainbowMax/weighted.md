# Weighted packing at contact degrees two and three

Ordinary proof for TUZA-29, 14 December 2026. Uses the private witnesses of [C2](../../C/C2-proof.md) and a weight that distinguishes contacts from all other triangles. This remains a restricted result.

**Theorem.** Let G be a finite simple four-clique-free graph, with edges partitioned into W and U, such that every triangle has at least two W sides. Call a triangle with exactly two W sides a contact, and call its U side its color. Assume the following.

* Each W side is in two or three contacts.
* Each used color belongs to exactly two contacts.
* $|W|\ge 3\nu(G)$.

Then $\tau(G)\le 2\nu(G)$. There is no restriction on the number of triangles lying entirely on W. In particular, W can be the union of the sides of a no-private maximum packing.

## The weighted choice

Give contacts weight two and pure triangles (on W) weight one. Choose an edge-disjoint packing T of maximum total weight, breaking ties toward **more** contacts. Let t be the number of contacts of T and q the number of pure members, and put $s=t+q$, $k=\nu(G)$. The members of T are called owners. A free side is a graph edge belonging to no owner. Let X be the free W sides. Then
\[
                 |X|=|W|-2t-3q\ \ge\ t+3(k-s).
\]
Every contact has at least one side belonging to a contact owner. Otherwise it could replace at most two pure members, improving the weight or the tie break. Thus a contact hitting a pure member hits only one such member unless its color is represented on a contact owner and both its W sides are on pure members.

An exterior contact is private when just one of its sides is in T. Its one owner is a contact owner. Every contact owner with such a witness will be called active. The shared side is its base. All private contacts at an owner use the same base. Indeed two private contacts on different bases could replace the owner, since they are disjoint. If they met, they would give a four-clique together with the owner. More generally, three triangles pairwise sharing three different sides would form three faces of a four-clique. A pure exterior triangle meeting T only in one side of an active owner must use its base as well, by the same exchange of weight two for at least three.

An active owner is rich if it has two private contacts. Such an owner has a W base. No owner has more than two private contacts. Let r count rich owners, j count owners with one private contact on a W base, and l count owners with one private contact on a U base. The b remaining contact owners are bare. Thus
\[
                  t=r+j+l+b,\qquad p=2r+j+l
\]
where p is the total number of private contacts.

For a contact owner the other contact on its own color is its mate. Let c count the mates with neither W side in X. Let f count the sides in X lying in three contacts. The count
\[
                    p=2|X|+f-t+c                                             \tag{1}
\]
is exact. A contact meeting X and using no represented color has exactly one side in X and is private on its other W side. A mate meeting X contributes one incidence with X, plus one further incidence precisely if private on the color. These are all incidences with X. It follows that
\[
                    r-b=p-t\ge 6(k-s)+f+c.                                    \tag{2}
\]

## Bare colors and pure demands

Buy all three sides of every pure member, both W sides of each bare owner, and the base of every active owner. At each bare owner omit its color if the mate has already been hit by these purchases. Let $b_0$ count these omissions and buy every other bare color. Thus no surviving triangle can use any side of a pure or a bare owner.

An unbought nonbase side of an active owner is called a spoke. A bare owner whose color was bought and whose mate has a side in X will be called exposed. That mate has exactly one side in X, since two would make it private. Its other W side is a spoke of some active owner A.

Call a contact using a side of a pure member a demand, counting one incidence for each pure member hit. Each pure member supplies at least six demands. We claim
\[
                     6q\le 5b_0+6c+j+h,                                      \tag{3}
\]
where h of the j single-private W-base owners have their witness color used by a demand. For these h owners the color cannot be used by any other private contact, as a demand is not private.

First consider demands on represented colors. All with neither W side in X are among the c mates and contribute at most $2c$ incidences. A demand on a represented color with a side in X cannot be the mate of an active owner. Otherwise that owner has a private contact on a different base. Its private contact is disjoint from the mate by the four-clique exclusion, so switch the owner to that contact and replace the pure member by the demand, increasing weight. Thus such a demand is the mate of a bare owner counted in $b_0$.

Every demand on an unrepresented color uses one W side of a contact owner. If that owner is active, this side must be its base. Otherwise use a private contact at that owner and insert the demand in place of the pure member. The private contact and the demand are disjoint by the same four-clique exclusion. A W base at a rich owner is saturated by the owner and two private contacts, and a W base at one of the j owners supports at most one demand. This accounts for at most j.

A bare owner can support at most four such demands through its two W sides. The $b_0$ owners therefore supply at most $5b_0$ demands in total including the represented-color demands counted above. Bare owners outside this set whose mates miss X supply at most $4c$ through their W sides. Together with at most $2c$ demands on represented colors whose mates miss X this costs at most $6c$.

Finally suppose a demand F on an unrepresented color uses a W side of an exposed bare owner B. Write M for the mate of B. It uses a spoke of A and an X side. For any private contact P of A, the two contacts M and P are disjoint by the four-clique exclusion. The contacts M and F are disjoint since M uses the color of B, a spoke of A and a free side, whereas F uses a pure member's side, a W side of B and an unrepresented color. The only possible collision of P and F is on the color of F. Otherwise replace A, B and the pure member by P, M and F, increasing the weight from five to six. Thus **every** private contact of A uses the color of F. The color occurs twice and F is not private. It follows that A is one of the h owners, and its sole private contact determines F uniquely. This pays at most h more demands, proving (3).

## The remaining spoke pairs

For each active owner choose a private contact. Write the owner as $xya$, its base as $xy$, and its witness as $xyd$. Its center a is nonadjacent to its tip d. Direct its spokes $ax,ay$ from the center toward the base. The witness legs $xd,yd$ are free.

Two intersecting owners meet at only one vertex, and neither witness tip belongs to the other owner. Indeed, the edge from the shared point to that tip would be either absent or free, although it must be packed. Thus their witnesses can share an edge only when their shared vertex is on both bases and their tips are the same. Also, in a triangle using two packed spokes, any free third side avoids the witnesses of both owners, because its opposite endpoints belong to the corresponding intersecting owners.

Any unpaid triangle uses two or three spokes of distinct active owners. The cases of zero and one packed side are excluded by maximal weight and base uniqueness. Replace each of these owners by its chosen witness and try to append the unpaid triangle. The weight would increase. Thus two witnesses coincide on a leg. Both corresponding spokes point to their common vertex. There is at most one such pair, since a triangle has at most three directed spokes. Consequently this pair is fixed independently of the choices of witnesses. In particular its owners are both singly private, since changing one of two tips would destroy the required coincidence.

Call these two spokes paired, and call a spoke involved if it occurs in any such pair. An owner with two involved spokes is double. We need the following restriction only at owners counted by j.

**Claim.** At a double owner counted by j, two witnessing triangles on opposite spokes cannot both have free closing sides. Neither witnessing triangle can have a closing spoke directed away from this owner's center. Here the closing side is the third side after the paired spokes.

Write the double owner as $S=xya$ with base $xy$, and take its two witnessing triangles $xab,yac$. The other paired owners are $T'=xzb$ and $R=ywc$, with bases $xz,yw$ and the same tip d as S. The centers $a,b,c$ are nonadjacent to d, and $x,y,z,w$ are neighbors of d. The latter four are distinct by packing, with $z=w$ excluded by the four-clique on $x,y,z,d$. The centers are distinct as well, since $b=c$ would give a four-clique on $x,y,a,b$.

Each of $ab,ac$ is free or a spoke of another active owner. Let L contain these additional owners, without repetitions. Suppose both sides are free or one closing side is a spoke directed away from a, in the latter case naming that side $ab$. Remove S, $T'$, R and L. Insert
\[
                    xab,\ yac,\ xzd,\ ywd,
\]
and a private contact for each owner in L. The first four triangles are mutually edge-disjoint. Each witness for L avoids d, since its base contains a nonneighbor of d. Its packed base is distinct from all the other packed sides used, and the free legs of $xzd,ywd$ contain d. Two distinct owners in L have disjoint witnesses, because they meet at a and one has center a. In the mixed case with one free closing side and one packed closing spoke, the latter is directed away from a by the choice of cases. Its witness omits a, so cannot use the free closing side. Thus all insertions are compatible. At least one of $xab,yac$ is a contact because one of S's spokes is a color. The inserted weight is at least $3+4+2|L|$, against $6+2|L|$ removed. This proves the claim.

## Counting the remaining purchases

Group the involved spokes by their corresponding physical witness leg. A spoke $ax$ belongs to the group for $xd$, whether x is the first or second endpoint of that physical leg in any fixed ordering. Paired spokes lie in one group. Every group on a free U leg has size at most two, with both owners among the j, since a witness with a U base has two W legs. Each of the j owners has just one spoke whose witness leg is in U. Moreover h of them cannot have this spoke involved, since their witness color is already shared with a demand. There are at most $(j-h)/2$ groups on U legs.

Let e count the U-leg groups in which both owners are double. Such a group gives a pair, since each involved spoke has a partner. The closing side of its witnessing triangle must be free. Indeed if it were a spoke, its direction would violate the claim at one of the two double owners. At least one paired spoke lies in W. Its owner's opposite spoke is in U and is also involved. The claim forces its witnessing triangle to have a packed closing side. This triangle is therefore the owner's mate, with both W sides packed. It contributes to c, and is not a demand because all its sides lie on active contact owners. Distinct such groups give distinct mates because each of the j owners can participate in just one U-leg group. Thus the estimate (3) sharpens to
\[
                      6q\le 5b_0+6(c-e)+j+h.                                \tag{4}
\]
Indeed the represented-color demands missing X and the bare owners whose mates miss X are both counted by c after discarding these e mates, in their respective bounds of $2(c-e)$ and $4(c-e)$.

Write a for the number of double owners among the j. Each has a spoke in one of the U-leg groups, so $a\le (j-h)/2+e$. The number of involved spokes is at most $2l+j+a$. A group on a free W leg has at most three members, and a group with three uses a side counted by f. Buy all but one spoke in each nonempty group. This hits every paired triangle, at cost at most
\[
                  l+(j+a)/2+f/2.
\]
Indeed an individual group of size d costs $d-1$, at most $d/2$ except for the extra half unit when $d=3$. This argument needs no restriction on the directed spokes of owners counted by l.

The full cost satisfies
\[
\begin{aligned}
 \tau(G)&\le 3q+3b-b_0+(r+j+l)+l+(j+a)/2+f/2\\
        &=2s+q-(r-b)-b_0-(j-a)/2+f/2\\
        &\le 2s+q-6(k-s)-c-b_0-f/2-(j+h)/4+e/2\\
        &\le 2s-6(k-s)-b_0/6-f/2-(j+h)/12-e/2\\
        &\le 2k.
\end{aligned}
\]
Here the second inequality uses (2) and the bound on a. The third uses (4).

The lower contact degree and the color multiplicity matter in (1) and (2). The upper contact degree controls the bare demands and the number of private contacts per owner. No reduction of arbitrary four-clique-free graphs to these hypotheses has been proved.

## Extension to arbitrary W degrees and a chosen low palette

Choose any edge set U in a four-clique-free graph G such that no triangle has two of its edges in U and each edge of U occurs in at most two triangles. Put $W=E(G)\setminus U$, $n=|W|$, $k=\nu(G)$ and let d(w) count contacts using $w\in W$. Define
\[
             \phi(d)=2-(2-d)_+-(d-3)_+ .
\]
Then
\[
             \tau(G)\le 2k +6k-\sum_{w\in W}\phi(d(w)).                       \tag{5}
\]
In particular $\sum\phi\ge6k$ suffices. Edges of degree zero contribute zero, and those of degrees one, two and three contribute one, two and two respectively. The criterion allows choosing only a subset of unused edges of a maximum packing, and also applies to palettes not defined by a packing.

Use the weighted choice and notation above, with the following changes. A rich owner can have more than two private contacts. Keep its W base. Put
\[
 y=\sum_{\text{rich }i}(p_i-2),\qquad
 f=\sum_{w\in X}(d(w)-2)_+,\qquad
 D_Y=\sum_{w\in Y}(2-d(w))_+
\]
where $p_i$ is the number of private contacts of i. Write Q for the W sides of pure owners and A for those of contact owners. Thus $X,Q,A$ partition W. Put
\[
             Z_A=\sum_{w\in A}(d(w)-3)_+ .
\]
Count a contact owner with no mate as one unit in c, in addition to counting actual mates missing X. A bare owner with no mate contributes to $b_0$ and does not have its color bought. The free incidence count is now
\[
 p=2|X|-D_X+f-t+c,\qquad
 r-b=2(n-3k)+6(k-s)-D_X+f+c-y.
\]
Indeed $|X|=n-3s+t$, and a missing mate contributes no incidence, just as a mate disjoint from X does. The identity $p-t=r-b+y$ gives the second formula.

In the demand count the lower bound becomes $6q-D_Q$. Each W side of a bare owner allows at most two demands plus its excess $(d(w)-3)_+$. A W base of a singly private owner allows at most one plus this excess. A rich base allows at most $d(w)-1-p_i=(d(w)-3)_+-(p_i-2)$ demands. The exchanges for active spokes and exposed bare owners are unchanged. All upper-bound excesses amount to at most $Z_A-y$. The proof concerning e exceptional groups still works with at most two occurrences per color. Hence
\[
              6q-D_Q\le 5b_0+6(c-e)+j+h+Z_A-y .
\]
A group of d involved spokes on a free W leg now costs at most $d/2+(d-2)_+/2$, so the same upper bound $l+(j+a)/2+f/2$ holds with the new f. We still have $a\le (j-h)/2+e$. Substituting yields
\[
 \begin{aligned}
 \tau(G)&\le 2s+q-(r-b)-b_0-(j-a)/2+f/2\\
 &\le 2k-2(n-3k)-8(k-s)+D_X+D_Q/6+(5y+Z_A)/6\\
 &\hspace{2em} -b_0/6-f/2-(j+h)/12-e/2.
 \end{aligned}
\]
Since $y\le Z_A$, bounding the positive terms by the corresponding totals over W gives (5). This estimate uses the contact multiplicity bound only on U. There is no proof that a palette of sufficient score exists in general.
