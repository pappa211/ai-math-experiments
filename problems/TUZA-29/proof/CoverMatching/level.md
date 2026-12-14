# A failure of the single-level inequality for the partner-price proof

Ordinary argument, 14 December 2026. The notation p, r, y, h, a refers to [partners.md](partners.md). This construction concerns a step in that proposed proof, not the integrated inequality. It even admits the desired two-layer assignment.

At t>0 set S={c in C with a_c>2t and a_c−r_c>t}. The proposed pointwise inequality is
\[
 |\{c\in S:r_c\le t\}|+\tfrac12|\{c\in S:r_c>t\}|
 \le |\{u\in U:r_u>t\}|+\tfrac12|\{u\in U:r_u\le t<p_u\}|.
\]
We give K4-free graphs with minimum C and feasible laminar prices for which this fails throughout 0<t<1/4. The positive odd sets are disjoint. No claim is made about prices optimal for the weighted b-matching program. In particular, the odd sets include inactive filler resources, and the graph has many private choices.

## A local pattern

Use five cyclic indices i. The 21 points are o, five points i, and three fresh x_i,y_i,z_i per index. At i form five high spokes from i to the successive points of the path
\[
     o,\ x_i,\ y_i,\ z_i,\ i+1.
\]
Include its four consecutive path edges, called low. Indices on points i are taken modulo five. The 25 high and 20 low edges are distinct. The triangles are the four consecutive-spoke triangles for each i and the five triangles o,i,i+1. This follows by inspecting neighbors of the fresh points and then the wheel on the remaining six. There is no K4.

If all low edges must be kept, a triangle-free selection of high edges is an independent set on each five-spoke path. The only way to get three is to take its first, middle and last spokes. Consecutive paths cannot both do so because of the triangle o,i,i+1. Hence only twelve high edges are possible across the five paths, below 25/2. This shows how an odd cycle returns even though the forbidden pairs of high resources form a forest of paths.

We need a slightly stronger local estimate. Give o capacity 2, every i capacity 3, and each fresh point capacity 1, totaling 32. For every subset of points P and every triangle-free edge set D on P in the pattern,
\[
                     |D|\le\sum_{v\in P} b_v
\]
where b_v denotes these local capacities. To see this, let s_i indicate whether i is present, k_i count present fresh points at i, and a_i indicate whether the spoke io belongs to D. On the path at i there are m≤1+k_i+s_{i+1} present points. With no center i present there are at most k_i+s_{i+1} edges from this group. With i present, let B be the path positions with spokes chosen. Every path edge inside B must be omitted. Thus the path edges plus spokes number at most
\[
    \max(0,m-1)+|B|-|E(\mathrm{path}[B])|.
\]
The last difference counts components of runs of B. It is at most two unless the first, middle and last spokes alone are chosen. That exception requires a_i=1 and a_{i+1}=0 by the wheel triangle. In both center cases the group therefore contributes at most k_i+s_{i+1}+2s_i plus the indicator of this transition. There are at most two 1-to-0 transitions in a cyclic bit sequence of length five, and none if o is absent. Summing proves the estimate.

## Many copies and private choices

For arbitrarily large N take a 21-uniform hypergraph on N points with B copies, B at least a positive constant times N^(5/4), such that two blocks intersect in at most one point and no three blocks meet cyclically in three distinct points. For example independently retain each 21-set with probability N^(-20+1/4). The expected number of blocks has this order, while the expected numbers of pairs with intersection of size at least two and triples meeting cyclically in three distinct points are respectively O(N^(1/2)) and O(N^(3/4)), by specifying the intersections and remaining points. Delete one block from each bad configuration. The expectation of the size minus the two bad counts gives the claimed existence.

Put an arbitrary copy of the pattern on each block. Every triangle on these original points lies within a block by the intersection restrictions. At each point v let b_v now denote the sum of its local capacities. Write E_0 for the set of original edges. The preceding bound gives
\[
   |D[P]|\le\sum_{v\in P}b_v
\]
for every triangle-free subset D of E_0 and every P of original points. Also ∑ b_v=32B.

Let L be the ceiling of 100 log N with natural logarithm. At each v create m_v=b_v+200L fresh tips. Join each tip p to v, and independently in each block containing v choose uniformly one original edge vw at v in that block and join p to w. All the choices for different tips and blocks are independent. The edge vp is called a slot at v. No two chosen neighbors w at a given tip are adjacent, since they come from different blocks meeting at v. Thus the only new triangles are the prescribed p,v,w, and the graph remains K4-free.

The choices may be fixed so that for every set D of original edges, the number of slots at v used by its choices of edges in D is at least min(b_v,d_D(v)). Here a slot is counted if at least one chosen edge vw lies in D. We justify the simultaneous assertion. In any block the degree is at most 10. A given edge at v is chosen by a given slot with probability at least 1/10. If X counts the slots choosing it, then
\[
  \Pr(X<10L)\le 2^{10L}(0.95)^{200L}<\exp(-3L).
\]
This follows by taking the expectation of 2^(-X). A union bound handles all incidences. Also for any L edges at v from distinct blocks, the chance that a specified L slots all miss all L edges is at most (9/10)^(L²). There are at most N(10N)^L(4N+200L)^L choices of point, edges and slots, since fewer than N blocks meet a point. The product tends to zero. Thus a nonempty D with fewer than 10L incidences at v is reached by at least 10L slots there, and when there are at least 10L incidences the set meets at least L distinct blocks and is reached by all but fewer than L slots. This proves the assertion, including the trivial case of no incidences.

For any triangle-free D, take P to consist of v with d_D(v)≥b_v. The total number of slots reached by D is at least
\[
     \sum_{v\in P} b_v +\sum_{v\notin P} d_D(v)
          \ \ge\ |D[P]|+|D\setminus D[P]|=|D|.
\]
Consequently E_0 is a minimum cover. It covers every triangle, and any other cover omits a triangle-free set D of original edges. Each slot reached by D provides a missed private triangle requiring one new purchase. Choosing one such triangle per slot gives disjoint sets of non-original edges, so at least |D| purchases are required.

## Prices

For each low edge add a disjoint fresh triangle, buying just one edge of it as its filler. Let C be E_0 plus these fillers. Additivity and the preceding proof show that C is minimum. In each five-spoke path assign resource prices p from left to right as
\[
  10,\quad 12,\quad 12.5,\quad 12,\quad 10.
\]
The four low edges have prices 3,1,1,3. For each low form W of three C resources consisting of the low, its filler and the adjacent spoke farther from the middle. Thus the four corresponding spokes are respectively at positions 0,1,3,4. Assign h_W equal to the price of the low, and give its filler price h_W+1. These sets are disjoint and have odd b-sum in the notation of partners.md. Each U slot has price 13 and all other U resources have price zero. Set y_v=p_v minus any h_W at v, so all y are nonnegative. The unique minimum in each W is its low edge, which is discounted to zero. All other r values equal p.

On the five high spokes assign label weights a respectively
\[
   10.5,\quad 12.25,\quad 12.75,\quad 12.25,\quad 10.5.
\]
Give low edges weight 1 and fillers weight zero. These are feasible dual prices as in partners.md. For a high-only wheel triangle each label has bound 10+10−6=14. On an outer consecutive-spoke triangle the bounds on the two high labels, in order from the outside, are 3+12−4=11 and 3+10=13. On an inner such triangle they are 1+12.5−1=12.5 and 1+12=13. The bounds on the low labels exceed 1. On a private triangle the sole original label has bound 13. Isolated filler triangles satisfy the zero bound.

Now for every 0<t<1/4 exactly the original labels are active, with 20B low and 25B high. The proposed left side is 32.5B. The right side is the number of slots, 32B+200NL, strictly smaller for sufficiently large N. This refutes the level inequality even in the presence of genuine cover minimality, rather than only the suggested way of choosing a point cut.

## Limitation

In fact for any subset S of original labels some point cut retains at least |S|/2 of them as crossing edges. Those edges form a triangle-free set and hence reach at least |S|/2 slots. By Hall's theorem on duplicated slots, every original label can be assigned a private triangle so each slot is used at most twice. The other non-original legs are unique per choice, and each triangle uses only its own original label. Put the two triangles at a repeated slot in opposite layers, and put the isolated filler triangles anywhere. This gives two genuine packings representing the entire cover. The construction thus blocks the pointwise argument but does not supply an obstruction to the underlying assignment, its fractional relaxation, or Tuza.

The local estimate above is an ordinary proof. The exploratory scripts load.py and obstruction.py are not inputs to it.
