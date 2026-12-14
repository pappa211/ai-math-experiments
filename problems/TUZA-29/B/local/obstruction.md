# Bounded replacements can require almost three purchases per packed triangle

Private ordinary proof, 14 December 2026 UTC. This is an obstruction to a proof strategy for Tuza. The graphs below satisfy Tuza and have explicitly certified true optima on the packing side.

## Statement

Fix positive integers r,d and ε>0. There exists a finite simple graph with no four-clique, with every edge in at least d triangles, and an edge-disjoint packing P of size p>0 such that

    ν(G) = 3p/2,            (3−ε)p < τ(G) ≤ 3p.

No packing losing at most r members of P is larger. In fact no sequence of replacements, each losing at most r current members and never reducing size, can reach a larger packing. Here losing means counting the old triangles missing from the resulting packing. The purchases counted by τ are unrestricted. Every edge set of a maximal packing is a cover, so three is the best possible limiting cost with this local hypothesis.

There is also a two-layer example. For every positive r and ε>0 there is a four-clique-free graph with a set D of distinct triangles that splits into two packings. No such set losing at most r members of D, even with arbitrary recoloring of all retained members, can be larger or different at the same size. Yet τ(G) > (3/2−ε)|D|. This variant requires only one incident triangle per edge. We give an exact packing optimum for it as well.

## The incidence system

Choose g=max(3,r). We use a simple 3-uniform system of blocks in which every ground point is in exactly s blocks, and the bipartite incidence graph has girth greater than max(12,2g). We may take s arbitrarily large and divisible by any fixed constant.

For completeness, start from the bipartite graph with parts of sizes 3 and s, all possible edges present. Block nodes have degree three and ground nodes degree s. To increase the girth of a finite graph L, use vertices (v,z) for v in L and z in the binary vector space with basis its edges. Above uv connect (u,z) to (v,z+e_uv). Degrees are preserved and a simple cycle projects to a closed walk with no immediate reversal, including at the cyclic join. A walk of that kind of length at most the old girth would have to be a simple cycle of the old girth, since a shorter cycle would otherwise appear. But then the sheet coordinate has changed. Iteration gives the required girth. Taking a connected component preserves all degrees. Distinct blocks then meet in at most one point.

Replace each ground point v by ℓ copies, where ℓ=d in the first assertion and ℓ=2 in the second. Each block gives all edges of the complete tripartite graph with its three groups of ℓ copies. Call these old edges. Each block has 3ℓ² old edges and can partition them into ℓ² triangles by imposing i+j+k=0 modulo ℓ on the three copy indices. The union of these partitions is P. If there are b blocks and n ground points, then ns=3b and p=bℓ². In the two-layer version let D be the set of all old triangles in the blocks, partitioned by i+j+k=0 or 1 modulo 2. Thus |D|=2p.

## Additional edges

Cyclically orient the three pairs within each block on the unexpanded points. At a point v, the 2ℓs neighboring copies are grouped into s classes, each containing the copies of the two other points of an incident block. For each class one of those two points is the outgoing neighbor at v. We choose a simple graph L_v on the 2ℓs copies. Its edges will be added as chords. It has the following properties.

1. It uses distinct classes at the endpoints of any edge and at most one edge per unordered pair of classes. The graph projected on the s classes has girth greater than g.
2. The largest independent set of L_v has size less than ηs, where η>0 is any prescribed constant, with ℓ and g fixed.
3. On the s classes there are ℓ² edge-disjoint perfect matchings indexed by ordered pairs (i,j) of copy indices. For each matched pair of classes in matching (i,j), L_v contains a chord between the j-th copies of their outgoing neighbors.

To arrange 3, take a finite ℓ²-regular bipartite graph of girth greater than g with its edges partitioned into perfect matchings. The construction above starting from the complete bipartite graph with both parts of size ℓ² works, since the cyclic perfect matchings lift. For degree one use just an edge. Choose s to be a large multiple of the order of this fixed graph, and use disjoint copies on the s classes. These compulsory chords have bounded projected degree.

For 1 and 2, independently add candidate chords on the 2ℓs endpoints with probability s^(−1+1/(2g)), excluding the compulsory edges. For fixed η small enough, the expected number of independent sets of size at least ηs/2 in the resulting graph tends to zero. Indeed the union bound over at most 2^(2ℓs) subsets includes a factor at most exp(−Ω(s^(1+1/(2g)))) for any such set without a compulsory edge. Larger η can be replaced by a smaller one.

Temporarily allow loops and parallel edges on projection, treating them as cycles of lengths one and two. A projected cycle of length at most g using k≥1 candidate edges has O(s^k) possible specifications including the endpoints inside classes, with constants depending on ℓ,g. Choose a starting class after each candidate step, use the bounded degree for stretches of compulsory steps, and use the bounded class size for the candidate endpoints. Its k distinct candidates must all occur. The expected total number of these short cycles is O(s^(1/2)). There are no compulsory short cycles. With positive probability the independence bound holds and there are fewer than ηs/2 such cycles. Remove a candidate edge from each still present cycle. Deleting one edge raises independence by at most one, so all three properties hold. This construction can be used at every point with any required ordering of its classes.

## All graph triangles and all local exchanges

Old edges run between copies of distinct ground points at distance two in the incidence graph. A chord runs between points at distance four, by a path through the two classes and their common ground point v. This path is unique by the girth bound. Thus no chord duplicates another center's chord or an old edge, and no two copies of the same point are adjacent.

For a triangle in the new graph take the three indicated paths in the incidence graph. Their union has at most twelve edges, hence is a tree. In this tree the three ground endpoints have paths to their median of lengths determined by their pair distances.

- Distances 2,2,2 give one block and an old triangle.
- Distances 2,2,4 give one chord and two old edges. The median is an endpoint of the triangle, at the ground center of the chord. Every copy of that center works.
- Distances 2,4,4 give arm lengths 1,1,3. The two chord paths use the same two blocks and center, contrary to one chord per pair of classes.
- Distances 4,4,4 give arm lengths 2,2,2. Three classes at one ground center form a forbidden projected three-cycle.

Consequently each chord lies in exactly ℓ triangles with pairwise nonadjacent third points. Each old edge lies in at least ℓ triangles. A four-clique could not use a chord and cannot lie in the old graph either, since all old triangles sharing a side are in one tripartite block.

Project each chord to the unordered pair of blocks defining it. This gives a simple graph on the blocks, since two blocks meet in at most one ground point. It has girth greater than g. A projected cycle of length at most g either lies at one center, forbidden by 1, or gives a closed incidence walk of length at most 2g. For the latter compress each maximal consecutive run at one center to a single two-step passage between its end blocks. The compressed walk has no immediate reversal since adjacent runs use different centers and its remaining blocks are distinct. This contradicts the incidence girth.

In any packing, each chord can occur at most once. If there are chord triangles, regard them as edges of the block graph. Each touched block loses at least one of its ℓ² possible old triangles, since a chord triangle uses one old edge in it. If at most r original members were lost, at most r blocks are touched, so the chord graph there is a forest. Its number of edges is strictly less than its number of touched blocks. Therefore such a change reduces the size. Any equal-size replacement without chords still partitions the old edges blockwise. The same argument can then be repeated indefinitely.

In the two-layer version a new member uses one chord, which could occur in two layers. To ensure a single occurrence bound we use the modification below for this version. Take the same incidence construction with **six** points per block instead of three and no copies. Inside each block place an octahedral graph, the complete tripartite graph with three groups of size two. There are again twelve old edges, four in a single layer's triangle count and eight distinct faces split by parity. Each class of neighbors at a ground center consists of the four adjacent points of the block. Orient the octahedral edges to give each point two outgoing neighbors, by cyclic orientation on the three groups. Use the chord construction with class size four and two prescribed perfect matchings per center, connecting its first and second outgoing neighbors respectively. Its projected degree, girth and independence arguments are identical. Now each chord has exactly one possible triangle. The median argument for old triangles needs only that all old edges in a triangle come from one block. At a block touched by a chord, at least one of the eight original members must disappear, since its old contact edge originally belonged to two members. This holds even under arbitrary recoloring. The same strict forest bound therefore applies to D. In this modification the incidence identity is ns=6b, |D|=8b and p=4b.

## Exact packing and lower bound on purchases

In the first version, for every ground point v and every i,j, take the chord from each pair of classes in matching (i,j), together with the i-th copy of v. These triangles use every old edge once by the outgoing orientation, and every chosen chord just once. In the modified version use the two prescribed matchings and the single center in exactly the same way. Thus ν≥3p/2. Every triangle uses at least two old edges, so equality holds.

Let U be the number of old edges left unpaid by any cover, and let q_v count its purchased chords centered at v. At the i-th copy of v, the unpaid old neighbors induce at most q_v edges in L_v, since any chord between two of them must be paid. A graph of independence number α with at most q edges has at most ℓα+q/ℓ vertices. Delete vertices of current degree at least ℓ, at most q/ℓ times. What remains can be colored with at most ℓ colors by the greedy algorithm. Thus over the ℓ copies of v the number of unpaid incidences is less than ℓ²ηs+q_v. Summing gives

    2U < nℓ²ηs + ∑ q_v = 3ηp + ∑ q_v.

Every cover costs 3p−U+∑q_v > (3−3η/2)p. For the modified version use one copy per point and the same estimate with ℓ=1, ns=6b=3p/2, which only improves the bound. Choose η sufficiently small in both. Buying all old edges gives the stated upper bound.

## Relevance

This excludes every fixed-size improving exchange test as a justification for paying only two edges per member of the resulting packing, including for graphs of arbitrarily large minimum triangle multiplicity. The two-layer result separately excludes bounded recoloring improvements as a justification for paying one edge per retained member. The global improving packing in each construction is explicit. The examples identify where a positive approach must use nonlocal choices, without excluding an argument based on true maxima.
