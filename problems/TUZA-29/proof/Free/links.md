# Exterior links and simultaneous blocking of pages

TUZA-29, 2026-12-13. Ordinary mathematics, no kernel check. The last section gives the unresolved step. All graphs are finite and simple. A packing uses pairwise disjoint edge sets of triangles. The rim of a triangle centered at a vertex is its opposite edge.

## Simultaneous switches for a deleted edge

Let $ab\in E(G)$ and $H=G-ab$. Assume $\tau(G)=\tau(H)+1$. Fix a minimum triangle cover $C$ of $H$, and write $S=E(H)\setminus C$. A tip $x$ is unpaid if $ax,bx\in S$. Their set $I$ is nonempty, since otherwise $C$ would cover $G$. The edges of $H$ among $I$ all lie in $C$ because the common retained neighbor $a$ would give a retained triangle.

For any vertex $v$ consider its exterior link $J_v$ with vertex set $N_H(v)$ and edges those pairs in $S$ with both ends in that neighborhood. The set $D_v=\{y:vy\in S\}$ is a maximum independent set in $J_v$. Indeed, replacing the retained spokes by the spokes to any independent set does not create a triangle, and $S$ is maximum triangle-free. Call a vertex compulsory in a graph if every maximum independent set contains it.

When $v\in I$, the truncated link $J'_v=J_v-I$ still has $D_v$ as a maximum independent set. Any simultaneous choices of maximum independent sets in these truncated links, with all edges among $I$ kept covered, give another maximum triangle-free set of $H$. A triangle with two tips in $I$ stays covered, and the single-tip constraints are precisely the link constraints. Therefore some $x\in I$ has both $a,b$ compulsory in $J'_x$. Otherwise each tip could choose a maximum independent set omitting at least one of $a,b$, paying all the $ab$-pages at no extra cost. In the truncated link the neighborhoods of $a,b$ are disjoint since every common neighbor belongs to $I$.

If $C$ is selected to minimize $|I|$ over all minimum covers, **each** $x\in I$ has $a,b$ compulsory even in $J_x$. Changing only the $x$-spokes cannot change any other tip's status. This stronger choice is used below.

## A two-root Hall calculation

Let $J$ have maximum independent set $D$ with both $a,b$ compulsory. Take any set $R\subseteq V(J)\setminus D$. Choose a maximal matching $M_0$ in $J[R]$, and let $W$ be the remaining vertices of $R$. Every $Z\subseteq W$ is independent. Replacing $D\cap N_J(Z)$ by $Z$ in $D$ proves
\[
 |N_J(Z)\cap D|\ge |Z|,
\]
with a strict inequality whenever this neighborhood contains $a$ or $b$. Thus the bipartite graph from $W$ to $D\setminus\{a,b\}$ admits a matching missing at most one member of $W$, by Hall's theorem with one extra universal vertex.

In case no such matching saturates $W$, take an inclusion-minimal deficient $Z$. It has exactly $|Z|-1$ neighbors in $D\setminus\{a,b\}$ and sees both $a$ and $b$. The graph induced by $Z$ and those $|Z|-1$ neighbors is connected. Otherwise the proper subsets supplied by the components satisfy Hall's bound and summing contradicts deficiency. Consequently there is an alternating path
\[
 a,z_1,y_1,z_2,\dots,y_{t-1},z_t,b,\qquad
 z_i\in Z,\ y_i\in D\setminus\{a,b\}.
\]
The case $t=1$ is allowed. A shortest such path is induced in the bipartite graph on $Z\cup D$.

## Simultaneous page blocking

**Theorem.** Suppose $G$ is $K_4$-free, $H=G-ab$, and $\tau(G)=\tau(H)+1$. Choose $C$ minimizing unpaid tips as above. For every unpaid $x$, one of these conclusions holds.

* $G$ contains a five-wheel with hub $x$ and rim containing $ab$.
* There is a packing $P$ in $G-E(abx)$ meeting every triangle of $H$ on $ax$ or $bx$. Each triangle of $P$ is centered at one of $x,a,b$ and has its rim in $S$.

Here a five-wheel has a rim cycle on five distinct vertices. In a $K_4$-free graph this rim has no chords because the hub is universal on it. No claim that the alternatives are exclusive is needed.

**Proof.** Put $A=N_H(a)\cap N_H(x)$ and $B=N_H(b)\cap N_H(x)$. They are disjoint, since a common member completes $abx$ to a $K_4$ in $G$. Neither $A$ nor $B$ contains an edge of $G$ since its endpoints with the two defining vertices would be a $K_4$.

At $x$ take $J=J_x$, $D=D_x$, and
\[
 R=\{z\in A\cup B:xz\in C\}.
\]
Use the two-root calculation. If Hall fails after $M_0$, the path starts with $z_1\in A$ and ends with $z_t\in B$. For some consecutive pair $z_i\in A,\ z_{i+1}\in B$ its intervening $y_i$ supplies the rim $a,z_i,y_i,z_{i+1},b,a$ in $G$, all five vertices adjacent to $x$. In particular the edges $az_i,bz_{i+1}$ are available in $G$ by membership in $A,B$ even if they were not retained. This proves the first conclusion.

Otherwise $M_0$ and the Hall matching give a matching inside $J_x-\{a,b\}$ saturating $R$. Its triangles at $x$ meet all pages whose spoke $xz$ is in $C$.

At $a$ put $Y=A\setminus R$. For each $z\in Y$, we have $xz\in S$ and $az\in C$ since $ax\in S$. The set $Y$ is independent in $J_a$ and lies outside $D_a$. For nonempty $Z\subseteq Y$, the neighborhood $N_{J_a}(Z)\cap D_a$ contains $x$ and has size **strictly greater** than $|Z|$. Indeed, smaller size contradicts maximum cardinality, and equality lets us replace this neighborhood by $Z$ at $a$. This pays tip $x$, while no added tip can become unpaid because no $z\in A$ is adjacent to $b$ in $G$. That adjacency would complete a $K_4$ with $a,x$. Therefore there is a matching of $Y$ to $D_a\setminus\{x\}$ in $J_a$. Its triangles at $a$ meet all the remaining $ax$-pages. Interchanging $a,b$ gives the same construction for $B\setminus R$.

Every triangle constructed has exactly one center among $x,a,b$. Within one center the matching condition proves disjointness. Between centers only the rims could coincide. A common rim at $x,a$ would have both ends in $A$, impossible. Likewise for $x,b$. A common rim at $a,b$ would contain a member of $A$ adjacent to $b$, also impossible. Thus the union is the desired packing. $\square$

The construction has $|P|=|A|+|B|-|M_0|$, so choosing $M_0$ maximum in $J_x[R]$ minimizes this count for the construction. Every chosen triangle has one or two spokes in $C$ and the rim in $S$.

## Relation to Tuza

In an edge-minimal strict failure $G$ with $\nu(G)=k$, we have $\tau(G)=2k+1$, $\tau(H)=2k$ and $\nu(H)=k$ by the one-edge deletion bound. A maximum $H$-packing cannot avoid $ax,bx$ since $abx$ could be appended in $G$. Thus in the second conclusion the constructed packing cannot extend to a maximum packing of $H$. In particular
\[
 \nu(H-E(P))\le k-|P|-1,\qquad
 \tau(H-E(P))\le 2k-2|P|-2.
\]
Indeed, every $ax$- or $bx$-page is already blocked by $P$. Restoring the $3|P|$ sides costs at most that much, so $|P|\ge2$. If $|P|=2$, equality throughout forces a minimum cover of $H$ containing all six edges of $P$. These observations do not prove that a blocking packing extends, and they do not exclude the wheel case. A proof that one such packing extends, combined with a treatment of wheels and graphs containing $K_4$, would give the inequality.
