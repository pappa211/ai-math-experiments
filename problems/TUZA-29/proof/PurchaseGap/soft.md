# A one-packing cover beyond four-clique-free graphs

Ordinary argument. This is a sufficient condition, not an unrestricted inequality. It extends the common-tip argument of [C2](../../C/C2-proof.md) and [its review](../../review/C2-comparison.md).

Let P be a maximum packing of k edge-disjoint triangles of a finite simple graph G. A free edge is outside the packing. For each packed owner choose another triangle using its base edge and two free edges. Write the owner as xya and its chosen page as xyd, with base xy, center a, and tip d. Require **ad absent** for every choice. Thus every owner has a private page, and every private page of this owner uses its base. Indeed a page on another side could replace this owner together with the chosen page unless the tips agree, which would force ad.

For each d form the graph L_d on the chosen bases having tip d. Assume

1. Each edge of L_d belongs to at most one triangle of L_d.
2. For each triangle in L_d the three corresponding centers do not form a triangle in G.

Then G has a triangle cover of size at most 2k containing every chosen base. It may include edges outside the packing. In particular it suffices under the page and nonadjacency hypotheses that every L_d is triangle-free. No ban on four-cliques elsewhere is required.

## Contacts and marks

Buy every base. Each unpaid triangle uses at least two packed sides, all of them spokes (nonbase sides) of distinct owners. For intersecting owners, a chosen tip of one cannot be a vertex of the other. Its adjacency to the shared point would have to be packed, whereas the tip is nonadjacent to the center and joined to either base endpoint by a free edge. Consequently chosen pages of intersecting owners can collide only when their owners' shared point is on both bases and the tips agree.

Switch the owners touched by an unpaid triangle to their chosen pages. A page avoids the unpaid triangle. In fact the only possible problem would be a free third side of the triangle, and using it in the page would put the tip in another owner. Thus some two of the pages must collide or one could append the triangle. Orient spokes for this argument toward their base endpoint. A collision can occur only at a common head of two spokes, and there is room for just one such pair among at most three spokes.

Accordingly each unpaid triangle has a designated pair of spokes xa,xb from owners xya,xzb with the same tip d. Its closing side is ab. If ab is free mark both xa,xb for this triangle. Otherwise ab is another spoke. Its center is one of a,b. Mark only the spoke of the designated pair at that center, for example xa when ab has center a. The marks refer to designated pairs only. Every triangle under consideration has at least one mark.

## Two contacts on opposite spokes

Consider a fixed owner I=xya with designated neighbors J=xzb, K=ywc giving unpaid triangles xab,yac. All three owners have tip d. The base vertices are neighbors of d and the centers are nonneighbors. We use these facts.

* If both contacts mark I, or if at least one contact marks I and both closing edges are packed, then b=c or z=w.
* If ab is packed with center b, and ac free, the same conclusion holds unless the chosen page on the owner of ab uses ac.

Indeed suppose b≠c and z≠w. The four base points x,y,z,w are distinct by packed disjointness and the assumptions. The closing sides ab and ac do not belong to I,J,K. Switch any owners of these sides to their chosen pages. In the first case of the first assertion every packed closing side has center a, so the replacement pages miss a and avoid either free closing side. In the other case of that assertion there is no free closing side to avoid. Distinct closing owners share a, which is the center of at least one of them, so their pages are disjoint. Count a common closing owner only once. In the second assertion the only possible conflict with a free closing side was explicitly excluded.

No closing page contains d, since it contains a base endpoint among a,b,c and these are nonneighbors of d. Its free legs thus miss the free legs of xzd and ywd. Its packed base is also disjoint in edges from these pages and from the two unpaid triangles. The four triangles

    xab, yac, xzd, ywd

are mutually edge-disjoint and can therefore replace I,J,K once the auxiliary switches have been made, a contradiction.

There is a further useful bound. **Whenever both spokes of I are marked, each is marked by just one triangle.** Fix the marking at ya with neighbor K. If there were two marking neighbors at xa, each must share z=w or b=c with K. Distinct neighbors at x have different centers and different other base endpoints by packed disjointness. Thus up to names these owners are

    I=xya, J=xzb, K=yzc, J′=xwc

with b≠c and z≠w. The triangles xab,yac are marked at I. Make the same switches on the closing sides ab,ac as above, with the same disjointness checks, and replace the four displayed owners by five triangles

    xab, yac, xzc, yzd, xwd.

Here xzc exists because xz,xc,zc were packed in J,J′,K respectively. Its sides are different from all other inserted sides. The two pages at d now use disjoint base endpoints. This contradiction proves the bound, with the sides interchanged for the other direction.

## Covering the marks

If an owner is marked on at most one spoke, that spoke pays all its marks. If marked on both with the same neighboring center b, the single edge ab pays both. Call an owner split if marked on both with **different** neighboring centers. Without split owners one more purchase per owner suffices, and this applies whenever all L_d are triangle-free.

For each split owner I use the notation above. By the first contact fact its two neighbors have the form J=xzb and K=yzc, so xy,xz,yz form a triangle of L_d. These three owners will be treated together. Their centers a,b,c are distinct, and bc is absent by hypothesis 2 since ab,ac are present. Consequently there is no designated contact between J,K. Neither J nor K can be split, since its own base lies in only this triangle of L_d by hypothesis 1. The groups of three so obtained are disjoint. For each owner outside the groups use the preceding single-purchase rule.

Inside a group first consider J, and the internal triangle xab. If J has no mark on zb, either buy xb when it is marked or cover xab at xa. This spends one unit and pays every mark of J. If J is marked on both spokes with the same neighboring center and xab marks J, buy the common closing side ab. This also suffices for every mark of J and xab.

The remaining case is that zb is marked but xab does not mark J. In particular ab is packed with center a. Every marking triangle at zb has the form zbu, with neighboring owner ztu of tip d. If bu were packed with center b, the first contact fact at J would give u=a or t=y. The first option contradicts the assigned center of ab, and the second would give owner K and closing side bc, impossible. Hence bu is free. The same exclusions hold, now because ab is packed and bc absent. The second contact fact at J then forces bu to occur on the chosen page of the owner of ab. This owner has center a and base containing b, so its chosen page has just one free leg through b. All these marks on zb therefore have the same free closing edge bu. If xb is also marked, J is not split, so these other marks use bu as well. Pay xab at xa, and record the single free edge bu for J. This is the only outstanding obligation of J.

Apply the symmetric procedure to K and yac. We have spent two units for this group of three, covering both marks of I and leaving at most one recorded free edge at each of J,K. A still-unpaid marking triangle on a recorded free edge marks **both** owners of its designated pair. Both must have recorded that same edge, since every other owner's marks are paid already. The two owners are different and each records at most one edge, so the distinct recorded edges still needed number at most half the number of records. There are at most two records per group. Thus one extra unit per group in aggregate suffices. This completes the cover within 2k.

## Limits

The argument allows some triangles among the selected bases sharing a tip. In particular an ordinary example outside four-clique-free graphs is a four-clique on x,y,z,d together with three fresh vertices a,b,c adjacent only to x,y, to x,z, and to y,z, respectively. Pack xya,xzb,yzc and choose the corresponding pages at d. Each triangle contains one of xy,xz,yz, so this packing is maximum and the hypotheses hold.

No proof is given when an owner lacks a private page, when every choice for an owner has a tip adjacent to its center, or when the two conditions on L_d fail. The four-clique-free result has a stricter numerical saving and keeps all purchases inside the packing. Neither strengthening is claimed here.
