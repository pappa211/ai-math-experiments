# Binary interactions when diamonds share tips

Ordinary proposition for checking, 14 December 2026. Uses the diamond approach of C/C6-proof.md and C/C7-proof.md. No unconditional solution is asserted.

Let G be finite, simple and K4-free. Let k be the triangle packing number. Take k edge-disjoint blocks, each a triangle (singleton) or two triangles sharing a spine edge (diamond). The two vertices off a diamond's spine are its tips, and the other four edges its wings. There are p singletons and q diamonds. Assume

* every contact uses a wing (automatic if q is maximum over k-block families),
* no diamond tip is in a singleton,
* the q pairs of tips are distinct and make a triangle-free simple graph J.

A contact uses just one singleton edge and avoids every spine. Let p0 count singletons without contacts. Form F from all singleton edges by removing every edge used in some contact. Write t for the cost to hit triangles using three edges of F on singleton blocks having contacts (the p0 blocks are ignored).

**Proposition.** Then τ(G)≤q+2p+p0+t. In particular Tuza holds if p0+t≤q. There is no restriction on reusing tips in different diamonds other than the two displayed assumptions. This handles two-wing contacts, absent from the disjoint-tip case of C7. The bound does not handle all triangles on three singleton sides within the baseline price.

## Preliminaries

A singleton can meet a diamond in at most one vertex. Two vertices of a diamond are joined by a block edge except for its two tips, which are nonadjacent. A triangle avoiding spines meets at most one wing of any given diamond. If it had no singleton edge then each diamond could supply a page avoiding it and the triangle could be appended. For a collection of triangles avoiding the spines, one can choose a page per diamond avoiding all of them if no two use wings on opposite pages of the same diamond. Call this orientation compatibility.

If q is maximum, a contact with no wing would thicken its singleton to a further diamond. By the first hypothesis every contact xyd on singleton side xy has its tip d among the diamond tips, hence outside all singletons. With c the remaining singleton vertex, cd is absent by K4-freeness. In a triangle on two singleton sides, its third edge cannot be a wing because all three vertices belong to singletons.

If two contacts use different sides of one singleton, their tips are distinct by the missing-edge fact. The contacts are edge-disjoint and must require opposite pages in a common diamond, or we could replace that singleton by two triangles and orient the diamonds. This common diamond meets the singleton only at the shared endpoint of the two contact sides. Its tips are precisely the two contact tips. Three contact sides would therefore give a triangle in J, impossible. For a singleton with two contact sides, called double, the diamond just identified has one spine endpoint at the common vertex of these sides.

Buy all q spines, all three edges at the p0 blocks and both contact sides at every double. For a singleton with exactly one contact side, called single in the rest of this proof, buy that side xy, call it the base and fix one witness contact xyd. Let c be its center, so the two remaining spokes are xc,yc, named for endpoints x and y of the base. We will retain one spoke per single and buy the other.

## Binary conflicts

Consider an uncovered triangle having two singleton sides and one outside edge. Its two owners meet at the shared endpoint v of those sides. Suppose one owner is double with retained edge uv and third vertex a. Fix any contact on the neighboring owner. Choose the double's contact on au if the neighboring contact contains v, and on av otherwise.

The chosen contacts avoid each other. Their singleton vertices are disjoint, so their legs cannot coincide or use opposite wings at the same spindle. A conflict at distinct spindles cannot involve a. Indeed the relevant diamond at a has as tips the double's two contact tips, one adjacent to v. The neighboring owner cannot contain the other spindle, since v distinct from that spindle is adjacent to a and would then be adjacent to both spindles and a tip, forming a K4. The other leg of the chosen contact is at v or u. If at v, any opposite spindle in the neighboring owner is impossible, since the owner would then contain the spine as a packed side. If at u, then v belongs to the neighboring contact, so v is adjacent to its tip. The opposite spindle in that owner cannot equal v because uv is packed. Thus v would be adjacent to both spindles and one tip, again impossible. Replace the two owners by their chosen contacts and append the uncovered triangle. Its outside edge avoids every wing and both contacts since it joins singleton vertices. The packing grows, a contradiction.

For two singles, their contacts cannot be both edge-disjoint and orientation-compatible, by the same augmentation. The only possibilities are these.

1. A primary conflict at x occurs between xya and xzb with centers a,b, witnessed by xab with outside edge ab. Both bases contain x. The contact tips agree or are the two tips of a diamond with spindle x.
2. A secondary conflict has a common center a in both owners xya and uza. The contact tips are opposite tips of a diamond with spine xu. The problematic retained edges are ya,za. The exterior triangle yaz has outside edge yz.

Indeed a shared contact edge requires the common point to be a base endpoint of both, and the same holds for opposite wings at one spindle. For opposite wings at different spindles x,u the shared point v cannot be either spindle, as another singleton would contain both. It is adjacent to both spindles, hence to neither tip of the diamond by the K4 exclusion. Thus v is the center of both owners, as each base endpoint touches the relevant tip. Retaining both spokes at the spindle endpoints already gives a paid triangle through the spine. Retaining just one of the two spindle endpoints, say x, and the other base endpoint z would require xz and give a K4 on x,u,v,z. Only the second case listed above remains.

## Primary conflicts occur on at most one spoke per single

Suppose T=xya with center a and contact tip d has primary conflicts with S=xzb of tip e and R=ywc of tip f, via xab and yac. The centers a,b,c are distinct. In particular b=c would give a K4 on x,y,a,b. The two conflict triangles are edge-disjoint. Neither uses any base and the edges ab,ac are outside all blocks.

We claim the witnesses xze and ywf at S and R are disjoint and orientation-compatible. A shared leg requires z=w and e=f. If d=e=f then x,y,z form a triangle of neighbors of d, forbidden. Otherwise the two primary conflicts use two diamonds on the pair d,e. They are different as x,y are joined by a packed edge.

For opposite wings, e and f are distinct and joined in J. If neither equals d then d,e,f induce a triangle in J. So suppose f=d and e differs. The opposite demands must then come from the very diamond of the primary conflict at x. Its spindle pair is x,x'. The singleton R cannot contain x because T and R already meet at y. It cannot contain x' either. Indeed y is not x' by the packed edge xy. If w=x' then y is adjacent to both spindles and to d, giving a K4 with x,x',d. This rules out the obstruction, and the other case is symmetric.

Replace T,S,R by xab,yac,xze,ywf and orient the diamonds accordingly. The two witnesses avoid the two conflict triangles as their legs involve no second singleton vertex and the bases are distinct from all the spokes and outside edges used. This is an augmentation, a contradiction.

## Simultaneous choices

Build a graph on the singles having one edge for each secondary conflict. Mark each end with its spindle endpoint. At an owner there is at most one secondary conflict marked by each of its two base endpoints. Indeed its witness wing at that endpoint determines the diamond and opposite spindle, and the common center and opposite spindle determine a packed edge belonging to at most one other singleton. The graph has maximum degree two and can be oriented with indegree at most one by following paths and cycles. For each owner with an incoming edge retain its spoke at the marked spindle endpoint. For all other owners retain a spoke without a primary conflict, which exists by the preceding paragraph. Every secondary conflict is covered.

If a primary conflict at x were still missed, both owners retained their x-spokes under incoming secondary conflicts. Their wings at x belong to the same diamond, since the primary conflict uses identical wings or opposite wings there. Thus the two distinct centers are adjacent to both spindle endpoints of this diamond. The closing edge between these centers gives a K4, impossible.

This covers all binary interactions. All one-singleton triangles are hit and all internal singleton triangles are hit. The only remaining triangles lie within the indicated F restriction. Buying a minimum cover there completes the count.

## Limits

The assumption that every contact uses a wing is guaranteed if q is maximum. The proof requires this assumption even though a maximum is otherwise unnecessary. No oracle, computation, or prior classification is being assumed. The argument requires the extra triangle budget t when triple collisions remain.
