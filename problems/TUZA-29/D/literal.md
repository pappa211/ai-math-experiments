# Complete blocks behind an arbitrary set of removed edges

**Ordinary proof candidate for independent review.** This version repairs the initial argument. In a four-clique with one side lacking exterior pages, two corners can lie outside the boundary. Counting a triangle at the boundary works only for the other blocks. The initial numerical estimate using R(15r) is withdrawn. Sections 2 and 3 below treat this extra case.

Let G fail ordinary Tuza on finite simple graphs and satisfy it on every proper edge-subgraph. Write k=ν(G). Two conclusions hold uniformly over G.

1. For every F⊆E(G), the number of edge-sharing triangle components of G−F with physical support a four-clique or five-clique is **o(|F|²)** as |F| grows.
2. For **any** edge-disjoint family of four- and five-cliques in G, even allowing shared vertices and further triangles across the blocks, put p=b₄+2b₅ with bᵢ the number of i-cliques in the family. Then **k−p=ω(√k)** as k grows.

The first statement concerns physical edge deletions. A vertex deletion cannot be silently treated as a single edge. The second does not require that the chosen blocks be components after a specified deletion.

## 1. The boundary

Write m=|F| and W for the endpoints of F, so |W|≤2m. The literal clique components in statement 1 are called blocks. Every triangle on a block edge that is not internal to it has a spoke in F. Hence the base of every such exterior page meets W.

The block sides with no exterior page form a matching. For five-cliques this is the TUZA-28 five-clique boundary lemma. For a four, every face xyz lies in some minimum G cover in its entirety since restoring the three sides above a cover of G−E(xyz) costs at most 3+2(k−1)=2k+1 and strictness forces equality. If xy,xz carry no exterior pages, keep yz and buy its opposite edge now in place of xy,xz. This still covers every triangle and saves one. Thus at most two corners of a block are outside W.

Whenever a collection of blocks has a triangle per block on a prescribed set U, their number is o(|U|²) as |U| grows, and at most |U|² at every order. Indeed take only the three chosen edges per block. In the graph of these edges there is no further triangle since any such triangle in G−F sharing a block edge belongs to that block. Apply the qualitative triangle removal lemma. At most |U|² edge-disjoint triangles are o(|U|³), while their destruction needs one edge per triangle. In particular there are o(m²) blocks with at least three corners in W. Every remaining block is a four with corners u,v∈W and x,y outside W. These exceptional blocks use distinct edges uv, so there are at most 2m² of them.

## 2. Sparse incidences left by a large exceptional family

Suppose along a sequence m→∞ there are at least c m² exceptional blocks for a fixed 0<c≤1. Set γ=c/1000. Discard any block with either u or v of F-degree exceeding γm. There are at most 2/γ such vertices, each in at most 2m exceptional blocks by the distinct uv edges, so this removes Oγ(m) blocks.

Discard also every block having an outside vertex that occurs in more than γm exceptional blocks, counted before discards. There are at most 4m/γ such outside vertices. Set U to be their union with W. Every block discarded by this second rule contributes a triangle in U, so this costs oγ(m²). We keep at least (c/2)m² blocks at large m.

In each remaining block plan to buy uv and xy. This pays every internal face and every exterior page on either of those edges. Call ux,uy,vx,vy its cross sides. An exterior page on a cross side ux has tip z with uz∈F. Indeed x is outside W, so xz cannot be in F. The tip z is in W. Call uz the cause, and xz the other leg. For each incidence of a cause with a remaining block retain one such page witnessing it. One page may be under consideration by two blocks. It touches at most two remaining blocks, each in a single cross side. Its cause belongs to none of them.

Repeatedly peel any incident cause having fewer than L=⌈200γm⌉ remaining blocks, discarding all blocks incident with that cause. This costs less than 200γm² blocks since a cause is peeled only once. The surviving family is nonempty. Every cause of any cross-side exterior page of any surviving block is still present, even if that particular page was not the representative. At each such cause keep L representatives for different surviving blocks and call these options. If there are no causes, the argument below uses the empty choice.

## 3. A simultaneous packing and cover payment

Options from two distinct causes conflict if they use the same other leg, or touch a common surviving block in any role. A fixed leg xz with x outside W occurs as other leg in at most 2γm options. Indeed each requires a cross side at x of a surviving block and for each of these sides the leg determines the cause and page. A given surviving block has at most 2(deg_F(u)+deg_F(v))≤4γm options as primary block by its four cross sides. It occurs as a secondary block in at most 8γm options since each of the four cross sides can be the other leg in at most 2γm options. Thus an option conflicts with at most 26γm options.

Choose one option per cause uniformly and independently. The event of picking a prescribed conflicting pair has probability 1/L². It is independent of all events on disjoint variables and has at most 52γm L neighbors in this dependency graph. For sufficiently large m,

    exp(1)(52γm L + 1)/L² < 1.

The symmetric Lovász local lemma gives a conflict-free choice. Here and throughout, selecting one representative per cause is only a packing choice. Buying the cause pays all other exterior pages having that cause.

Delete the six edges of every surviving block, every surviving cause, and the other leg of its chosen option. Write h for the number of surviving blocks and t for the number of surviving causes. The deleted edges carry at least h+t disjoint triangles. The t selected pages have distinct causes and other legs and cannot collide on a block. Each block is used on at most one edge, which an internal triangle can avoid. Buy the two planned opposite edges per surviving block, every cause, and every chosen other leg. This costs at most 2h+2t edges. All triangles lost on deletion are hit. Those meeting a deleted nonblock edge meet an actual purchase. For those meeting a deleted block edge, internal triangles and exterior pages on uv,xy meet a planned opposite edge, while every exterior page on a cross side meets a surviving cause. This includes pages meeting a second block. Restoring these purchases above a Tuza cover of the proper remainder yields a cover of G costing at most 2k, a contradiction. This proves statement 1.

## 4. Arbitrary complete subgraphs

For statement 2 label every edge of each given block by one common label unique to the block. Give every edge in no block its own new label. An external triangle lies wholly in no given block. Every such triangle uses at most one edge per block since two sides in a clique force all three sides there. Choose an inclusion-maximal family of external triangles mutually disjoint in labels. These can be packed together with p internal triangles. In each block at most one edge must be avoided. In a four take a face missing one endpoint. In a five labelled 1,2,3,4,5 where 12 is forbidden take 134 and 235. Thus the external family has size at most r=k−p.

Delete every edge with any of the at most 3r used labels. At most 30r edges are deleted. All but at most 3r blocks survive as literal components since every external triangle has a used label by maximality. If r stayed bounded, the surviving blocks would number O(1) by the distinct W edges in section 1, forcing k bounded. As k grows, r grows and statement 1 gives at most o(r²) surviving blocks, including the case of a bounded deletion. Hence k=r+p≤7r+o(r²), proving statement 2.

## Inputs and scope

The [five-clique boundary input](../BACKGROUND.md) is an inherited TUZA-28 result. The triangle removal input is the qualitative version used in that campaign's scaled book proof (Fox, Annals of Mathematics 2011, DOI 10.4007/annals.2011.174.1.17). Section 3 adapts the physical cause selection of the earlier TUZA-28 arbitrary-boundary argument. The earlier result also handles removing one apex and gives better bounds at small deletion degrees. This proof improves the quadratic scale for an arbitrary concentrated edge deletion without an extra apex. No historical priority or full Tuza theorem is asserted.
