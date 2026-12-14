# A linear lower bound on the number of centers in a local reduction

TUZA-29. Ordinary mathematics, 2026-12-13. This is an obstruction to a proposed proof method. The example satisfies Tuza with slack.

For a packing $P$ in $G$, let $\mathcal L(P)$ be all triangles having an edge in common with a member of $P$. A set of centers is any set of **vertices** meeting every member of $P$ in at least one vertex. No restriction is imposed on which edges a cover of $\mathcal L(P)$ may buy.

**Theorem.** For every positive integer $m$, let $G$ be the independent $m$-blowup of the icosahedral graph. If $P$ is nonempty and admits a set of centers of size at most $m/13$, then
\[
                     \tau(\mathcal L(P)) \ \ge\ \frac{1561}{775}|P| \ >\ 2|P|.
\]
Consequently no reduction using a nonempty packing on a bounded number of centers and an ordinary cover of all losses at cost twice that packing can work in every graph. This includes every three-terminal reduction of that form, even one permitted arbitrary rim, spoke, base and exterior payments. The obstruction applies as well to deleting any larger edge set, since the lost family then only increases.

## The graph and its ordinary bound

For clarity take poles $u,v$, top and bottom 5-cycles $a_i,b_i$ indexed modulo 5, spokes $ua_i,vb_i$ and edges $a_i b_i,a_{i+1}b_i$. Replace every vertex by $m$ pairwise nonadjacent copies and every edge by a complete bipartite graph between its two classes. The graph has $30m^2$ edges, all vertex links are independent $m$-blowups of a 5-cycle, and every edge is in exactly $2m$ triangles. These facts follow directly by inspecting the neighbor lists. In particular it is four-clique-free.

For a direct bound, the following eight base triangles are edge-disjoint.
\[
 ua_0a_1,\ ua_2a_3,\ a_3a_4b_3,\ a_4a_0b_4,\
 a_1b_0b_1,\ a_2b_1b_2,\ vb_2b_3,\ vb_4b_0.
\]
Each yields $m^2$ edge-disjoint triangles by labeling the copies modulo $m$ and using $(i,j,i+j)$ in its three classes. A random bipartition covers all triangles by its internal edges at expected cost $15m^2$. Therefore $\tau(G)\le15m^2<16m^2\le 2\nu(G)$.

## Cost by edge class

Fix a center set $C$ of size $h$, where $1\le h\le m/13$. Let $r,s,t$ count the members of $P$ using exactly one, two and three centers, respectively. Fix an arbitrary cover of $\mathcal L(P)$ and write $F,Y,I$ for its numbers of purchased edges having zero, one and two endpoints in $C$, respectively. Edges having exactly one endpoint in $C$ are called spokes. Write $X$ for the number of **unbought** spokes belonging to the packing. There are $2(r+s)$ packed spokes, so
\[
                              X\ge 2(r+s)-Y.                         \tag{1}
\]

First, $I\ge s+3t-Y/25$. Each unbought packed edge internal to $C$ has at least $2m-h$ triangles with exterior third vertex. Each of them must be covered by a purchased spoke. A purchased spoke can serve at most $h$ such demands, giving
\[
                 (2m-h)(s+3t-I)\le hY.
\]

Second, $F\ge r$. Let $R$ be the set of $r$ exterior edges used in $P$. At any exterior vertex the degree in $R$ is at most $h$, since each incident packed exterior edge belongs to a triangle with its own distinct spoke from that vertex. For each omitted edge $yz\in R$, at least $2m-h$ triangles have third vertex outside $C$. At most $2h$ of these use another edge of $R$. Every remaining triangle needs a purchased exterior edge outside $R$. Each such edge can pay at most $2h$ demands, by the degree bound on $R$ at its two ends. Thus the number of purchased exterior edges outside $R$ is at least the number of omitted members of $R$, proving $F\ge r$.

## A link estimate

At each $c\in C$, restrict the link of $c$ to the exterior vertices. Each of its five classes has size between $m-h$ and $m$. Mark a vertex red if its spoke is unbought and packed, and blue if its spoke is purchased, leaving all others blank. Their counts are $X_c,Y_c$. Let $F_c$ count purchased exterior edges inside this link. We have $\sum_c X_c=X,\ \sum_c Y_c=Y$ and $\sum_c F_c\le hF$.

Choose independently one uniformly random vertex from each of the five classes. This gives a 5-cycle. An edge on that cycle with a red endpoint and no blue endpoint must have been purchased. Indeed, its triangle at $c$ contains a packed spoke and neither spoke is purchased. Let $e$ count these edges. Removing from the red set only the red endpoints of these $e$ edges removes at most $2e$ vertices. The remaining red set is independent and all its neighbors are blue. A nonempty independent set on a 5-cycle is either one vertex with two neighbors or two vertices with three neighbors. Therefore, using $A,B$ for the sampled red and blue counts,
\[
                           B\ge \frac32 A-3e.
\]
Since $\mathbb E B\le Y_c/(m-h)$, $\mathbb E A\ge X_c/m$ and $\mathbb E e\le F_c/(m-h)^2$, this gives
\[
 Y_c\ge\frac{3(m-h)}{2m}X_c-\frac{3F_c}{m-h}.
\]
After summing and using $h\le m/13$,
\[
 Y\ge\frac{18}{13}X-\frac14 F
 \quad\Longrightarrow\quad
 Y\ge\frac{36}{31}(r+s)-\frac{13}{124}F
\]
by (1).

## Finish

The complete cost satisfies
\[
\begin{aligned}
 F+Y+I
 &\ge s+3t+F+\frac{24}{25}Y\\
 &\ge s+3t+\frac{697}{775}F+\frac{864}{775}(r+s)\\
 &\ge \frac{1561}{775}r+\frac{1639}{775}s+3t.
\end{aligned}
\]
This proves the theorem.

The result does not contradict the conditional saturation statement for a minimal counterexample. It prevents a *universal* local payment lemma even on the well-structured four-clique-free family above. To use such a construction in a critical graph one would need an additional global property of that graph or a proof that can exploit slack in a large residual.
