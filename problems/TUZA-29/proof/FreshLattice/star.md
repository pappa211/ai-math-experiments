# One split star and a weighted question

Working note. No claim of proof of this inequality.

Fix a vertex $x$ of a finite graph, and let $R=G-x$ and $J=G[N_G(x)]$. For a total order on $V(J)$ form the bipartite graph $D$ on two copies of $V(J)$ with edge $u_L v_R$ for each link edge $uv$ where $u<v$. These edges have distinct labels, namely the original link edges. Only the spokes of $x$ are split. All other physical edges keep a single resource, including each rim $uv$. Write $\mu$ for matching number and delete specified labels from $D$ as needed.

Consider the following assertion for at least one choice of $x$ and order whenever $G$ contains a triangle. Preferably require $x$ to lie in a triangle.

\[
   \min_{C\ \mathrm{triangle\ cover\ of}\ R} (|C|+\mu(D-C))
   \ \le\
   \max_{P\ \mathrm{triangle\ packing\ of}\ R} (2|P|+\mu(D-E(P))).
\]

The left hand side is the minimum cost of covering with split spokes. After choosing all nonspoke purchases $C$, the extra cost is ordinary vertex cover of the residual bipartite graph, equal to matching by König. Forgetting the split can only decrease cost. For the right hand side, the link edges of any matching in $D$ form a disjoint union of directed paths because both indegree and outdegree are at most one and the order prevents directed cycles. Taking alternate edges on each path gives at least half as many physical triangles through $x$, disjoint from $P$. Thus this assertion would imply Tuza immediately. The distinction from [ordered.md](ordered.md) is that every purchase outside $x$ is unsplit. That obstruction does not test the present inequality.

For fixed $P$ one may optimize the order so that the matching has the size of the largest linear forest in $J-E(P)$. Indeed order along each path. For fixed $C$ one may arrange the vertices of a minimum vertex cover of $J-C$ first, ensuring $\mu(D-C)=\mathrm{vc}(J-C)$. These orders need not agree. The weaker sufficient condition using $\tau(G)$ on the left and maximizing the right side over orders still has a direct graph interpretation.

One obstacle is the interchange of optimizations. For any one directed linear forest $L$ the minimum of $|C|+|L-C|$ over covers of $R$ is $|L|+\tau(R-L)$ by buying $L$ first. Even maximizing this over all orders and $L$ does not in general reach $\tau(G)$. A matching $M\subseteq L$ with $2|M|\ge|L|$ bounds that value above by $2|M|+\tau(R-M)$, and the latter full-vertex criterion fails at every vertex of the examples in [AverageFan](../AverageFan/graph.md). Thus one must use actual packing information on the right, or a different approach.
