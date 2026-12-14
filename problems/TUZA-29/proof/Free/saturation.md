# Blocking every page of a prescribed triangle in the four-clique-free case

TUZA-29. Ordinary argument, 2026-12-13. No kernel check. The only conjectural hypothesis is the hypothetical edge-minimal strict failure. No equality classification is used.

## Statement

Let $G$ be an edge-minimal graph with $\tau(G)>2\nu(G)$, and fix a triangle $T$ with terminals $a,b,c$. Suppose no edge of $T$ belongs to a four-clique in $G$. This local hypothesis suffices throughout.

There is a packing $P$ of triangles in $G-E(T)$ meeting every other triangle on the edges of $T$. All members of $P$ have exactly one terminal. In particular $T$ is an isolated triangle component of $G-E(P)$.

One can separately require either that $P$ avoid any one prescribed spoke or that it use both spokes of any prescribed page. The choices of $P$ can differ. A spoke means an edge from a terminal to an exterior vertex, and a page is a triangle other than $T$ sharing a side with $T$.

The useful primitive is a balanced reduction. If deleting an edge set $D$ destroys triangles all met by at most $2p$ edges, and $D$ contains all edges of a nonempty packing of size $p$, then the proper residual satisfies Tuza. Its packing can be enlarged by $p$, and its cover extended by the indicated edges, a contradiction.

## A physical graph of spokes

Each exterior vertex is adjacent to at most two terminals. When there are two it is a tip, supporting one page. Let $Z_0$ be the set of all tips and let $B_z$ denote the two adjacent terminals of tip $z$. Tips of the same type $B_z$ are nonadjacent, since otherwise the corresponding base belongs to a four-clique.

Form a graph $J$ with one vertex for every spoke $cz$, including the spokes to exterior vertices with only one terminal neighbor. Two spokes $cz,cy$ at the same center are adjacent when $zy$ is an edge of $G$. This edge of $J$ represents the triangle $czy$ with rim $zy$. A matching in $J$ is a physical packing because a rim $zy$ cannot occur at two centers. Two such centers with $z,y$ would make a four-clique on a base of $T$.

The mandatory vertices of $J$ are the two spokes of each page. Their induced graph is bipartite. At each center they belong to the two possible types containing the center, with no edge inside a type. Adjoin one optional dummy vertex for every tip, adjacent exactly to the two spokes of that tip. A matching saturating the mandatory vertices in this enlarged graph will use at least one real spoke of each page in a real matching edge. After discarding dummy edges it therefore gives the required $P$.

## The matching criterion

For a graph with a distinguished set $D$ inducing a bipartite graph, a matching saturating $D$ exists if every independent $X\subseteq D$ has $|N(X)|\ge |X|$. Here the neighborhood is the union of open neighborhoods.

Indeed, for arbitrary $Y\subseteq D$, the subset $X=Y\setminus N(Y)$ is independent and its neighborhood misses $Y$. Thus $|N(Y)|\ge |Y\setminus X|+|N(X)|\ge |Y|$. By ordinary Hall there is an injection mapping each vertex of $D$ to a neighbor. Its arcs form paths ending at optional vertices and directed cycles inside $D$. All cycles have even length by bipartiteness, including length two. Taking alternate edges, starting at the initial mandatory vertex in each path, saturates $D$.

## Strict expansion on tips

For an independent set $Z$ of tips in $G$, let $X_Z$ be their $2|Z|$ spokes and put $N_Z=N_J(X_Z)$. The set $X_Z$ is independent in $J$ and all $N_Z$ spokes end outside $Z$. Conversely if $X_Z$ is independent in $J$, then $Z$ is independent in $G$ because any two tip types have a common terminal.

For every nonempty independent $Z$,
\[
                         |N_Z|\ \ge\ |Z|+1.                 \tag{1}
\]
If this fails, choose an inclusion-minimal failure $Z$, set $s=|Z|$, and let $t$ be its number of distinct types. For each represented type select one tip and pack its original page. These pages have distinct bases and distinct tips. For each of the remaining $s-t$ tips choose a distinct neighboring physical slot in $N_Z$, using Hall on tips versus slots. All nonempty subsets of these remaining tips are proper subsets of $Z$, so the choice exists. Each slot $cy$ assigned to $z$ gives a triangle $czy$. These triangles have distinct tip spokes and distinct slot spokes. Their rims $zy$ are distinct since precisely one endpoint is in $Z$. Together with the pages this gives a packing of size $s$.

Delete $X_Z$, the slots in $N_Z$, the $t$ represented bases, and the $s-t$ chosen rims. All lost triangles are covered by the latter three sets. In fact a lost triangle meeting $X_Z$ either is the tip's page or uses a neighboring slot. The cost is
\[
 |N_Z|+t+(s-t)\ \le\ 2s.
\]
This is a balanced reduction, proving (1).

Now an independent set $X$ of mandatory vertices contains both spokes for some set $Z$ of tips and a single spoke for $l$ other tips. There are exactly $|Z|+l$ dummy neighbors and at least $|Z|$ real neighbors by (1), enough for $|X|=2|Z|+l$. The matching criterion proves the main statement.

## Optional prescriptions

To force both spokes of a particular page, remove its dummy. When $Z\ne\varnothing$, the extra neighbor in (1) pays for this. When $Z$ is empty, only a single selection from that page can cause a missing dummy, and it has a real neighbor. Indeed every graph edge lies in at least two triangles in an edge-minimal strict failure. To see this, single-edge deletion gives $\tau(G)=2\nu(G)+1$. If an edge lies in just one triangle, deleting the other two edges preserves packing number by the cover lower bound, but does not contradict uniqueness by itself. Instead note that the graph with the unique triangle's **three** edges deleted has packing at most $\nu(G)-1$ and cover at most $2\nu(G)-2$. Restoring just the other two edges covers every lost triangle, a contradiction. A triangle-free edge can be deleted without affecting the optima. For the spoke's second triangle the third vertex is exterior, since there is no four-clique on $T$.

To avoid any nonmandatory spoke, delete that vertex from $J$. The extra neighbor in (1) again suffices. To avoid a mandatory spoke $u$ of tip $z$, remove $u$ and its dummy and leave its mate $v$ mandatory. Suppose an independent set $X$ now fails the matching criterion. It must contain $v$. Let $Z$ be the tips whose two spokes are in $X$, $s=|Z|$, and $L=N_J(X_Z\cup\{v\})$ before removing $u$. Counting dummy neighbors in the failed criterion gives $|L\setminus\{u\}|\le s$. If $s=0$, $v$ has a real neighbor different from $u$, impossible. By (1), $|L|=s+1$ and $u\in L$.

Let $t$ be the number of types in $Z\cup\{z\}$. Pack one page per type, always choosing $z$ for its type. Match the remaining $s+1-t$ tips of $Z$ to slots in $N_Z\setminus\{u\}$ using (1). No chosen slot ends at $z$, since $v$ is independent from $X_Z$ and $u$ was excluded. The resulting triangles and pages give a packing of size $s+1$. Delete $X_Z\cup\{v\}$, all slots in $L$, the $t$ bases, and the $s+1-t$ chosen rims. The latter three sets cover all losses by the same argument and cost
\[
                   (s+1)+t+(s+1-t)=2(s+1).
\]
The resulting balanced reduction proves the prescription.

## Boundary of this argument

Writing $k=\nu(G)$ and $p=|P|$, the residual $G-E(P)$ is a disjoint union in triangle support of the isolated $T$ and the graph with all of $P,T$ deleted. Thus it has cover at most $2(k-p)-1$ and the construction implies $p\ge2$ by paying all $3p$ deleted edges. No conclusion that $P$ can be extended to a maximum packing avoiding $T$ follows. In fact all its completions in $G-E(T)$ necessarily face the same compatibility issue. The construction alone does not exclude a minimal failure.
