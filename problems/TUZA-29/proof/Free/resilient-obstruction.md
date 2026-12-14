# Two-edge resilience and arbitrary pair extension still permit the obstruction

TUZA-29, 2026-12-13. Ordinary proof with small explicit packing certificates. This continues eligible-obstruction.md, using its graphs $G_m$. No claim of a Tuza counterexample is made.

**Theorem.** For powers of two $m\ge8$, the independent $m$-blowup of the 17-vertex Paley graph has
\[
 \nu(G_m)=\frac{68m^2-8}{3},\qquad \tau(G_m)=24m^2.
\]
A maximum packing can avoid any two prescribed edges, and any two prescribed edge-disjoint triangles extend to a maximum packing. Every triangle lies entirely inside a minimum cover. No nonempty packing whose triangles can all be hit by at most $m/24$ vertices admits a cover of the triangles touching its edges at cost twice its size.

Only the packing assertions require new proofs. Vertices of the base graph are residues modulo 17. Base edge lengths up to sign are $1,2,4,8$. The 68 base triangles have unique representations
\[
                 (u,u+d,u+2d),\qquad d\in\{1,2,4,8\}.
\]
Each progression is a triangle and its middle vertex is unique since there is no nonzero element of order three. The sign convention gives uniqueness of the step and first vertex. This accounts for all triangles by the count in eligible-obstruction.md.

## Every packing leaves at least eight edges

Assign the four lengths weights $1,3,4,2$ respectively in $\mathbb F_5$. Doubling a length, up to sign, multiplies its weight by 3. Thus every triangle has weight zero. The weight of the whole graph is zero since each length occurs $17m^2$ times. Consequently the unused edges of every packing have total weight zero. They also have even degree at every vertex since the original graph has degree $8m$.

The number of unused edges is congruent to $68m^2\equiv2\bmod 3$, so the only possible smaller counts are 2 and 5. No simple even graph has two edges. With five edges such a graph must be a 5-cycle, by decomposing into cycles of length at least three. Its projection would give a closed 5-step walk on the base with weight zero.

For completeness classify the multiplicities of the four weights on any such walk. Simultaneous multiplication of every step by a power of 2 preserves closedness and zero weight. Multiplicities $4+1$ or $3+2$ would require equal weights, and $2+1+1+1$ leaves one nonzero weight after canceling the four distinct weights. For $3+1+1$ normalize the repeated length to 1. The other two weights must sum to 2 modulo 5, hence are 3 and 4. For $2+2+1$ normalize the singleton length to 8. The two repeated weights must sum to 4 modulo 5, hence are 1 and 3. Including the constant case, the only representatives of the length multisets are
\[
 (1,1,1,1,1),\quad(1,1,1,2,4),\quad(1,1,2,2,8).
\]
No signed sum can be zero modulo 17. The first two have odd total below 17, and in the last the largest length exceeds the others combined while the total is below 17. This proves the upper bound.

## Certificates at one and two copies

The files base.json and double.json give actual packings. The independent verifier verify.py uses only the Python standard library and checks the following statements by direct incidence tests.

* In the base graph, there are thirty listed packings of size 20, each missing edge $\{0,1\}$. Their unused edge sets together include every base edge. Base triangles in the file are zero-based positions in the lexicographic list of increasing triples.
* In $G_2$, denote a vertex by $i_j$ for base vertex $i$ and copy $j\in\{0,1\}$. The numerical file label is $2i+j$. For every base neighbor $b\ne1$ of 0 there is a listed packing of size 88 avoiding $\{0_0,1_0\}$ and $\{0_1,b_0\}$. The entry indexed by 1 avoids all four edges between the copies of 0 and of 1.

The certificate checks return

    30 base witnesses cover every pair normalized at edge 0-1
    8 doubled witnesses cover all split-endpoint cases

These finite witnesses are sufficient. The search routine solver.py is not a premise of the proof.

## Doubling with an arbitrary embedded hole

Partition the copies of each base vertex in $G_{2n}$ into equal classes labeled 0 and 1, independently at each vertex. The subgraph on label 0 is an arbitrary embedded $G_n$. Everything outside its edge set decomposes into triangles. For each ordered base progression use the label pattern $(1,0,1)$. Every oriented base edge with prescribed positive length $d\in\{1,2,4,8\}$ occurs once as first short edge, once as second short edge and once as long edge. Thus its copy-label pairs $(1,0),(0,1),(1,1)$ each occur exactly once. The possible reversal on the long edge does not matter for $(1,1)$. Each prescribed block is a complete tripartite graph with parts of size $n$ and decomposes by labels $(i,j,i+j)$ modulo $n$.

Iteration preserves any unused edges of the inner packing and adds no others. In particular the base packing proves the claimed exact packing number.

Any two prescribed physical edges whose base projections use at most one actual copy of each base vertex embed in a common $G_1$. Base edge transitivity and the base certificates allow their avoidance there. If the edges project to distinct base edges sharing a base endpoint represented by different actual copies, normalize the shared endpoint to 0 and the other endpoint of the first edge to 1 by an affine base automorphism. Independent relabeling of copies puts the two prescribed edges into the corresponding doubled certificate. If both project to the same edge, the entry indexed by 1 allows every pattern of copies. The selected $G_1$ or $G_2$ can be the innermost hole by the arbitrary partitions in doubling. This proves two-edge resilience.

## Extension of two prescribed triangles

At the outermost doubling, a prescribed triangle may be placed inside the hole, with all labels 0, or assigned to the outer block of its ordered progression, with labels $(1,0,1)$. Two edge-disjoint triangles have at most one common physical vertex. If both outer assignments are consistent, use them. Otherwise the shared vertex is a midpoint of one progression and an endpoint of the other. Put the endpoint triangle inside the hole and the midpoint triangle outside, making the common label 0. All other required labels can be realized since at most two specific copies per base vertex are constrained and $n=m/2\ge4$.

A block can be decomposed to include one specified triangle by relabeling the three parts. If both specified triangles lie in one outer block, they share at most one vertex. The addition table contains two entries with the required coincidence pattern. Starting with $(0,0,0)$, use $(1,1,2)$ for no common coordinate or $(0,1,1),(1,0,1),(1,-1,0)$ for one common coordinate in the first, second or third position respectively. Relabel the three parts independently to realize the actual triangles. A single prescribed triangle in the inner graph can likewise be assigned to the outer block at the next doubling. All untouched inner edges then use an arbitrary maximum packing of the remaining hole. The leave has size eight as before.

## Exact comparison with an edge-minimal strict failure

For these powers of two the graphs are four-clique-free, have connected triangle support and every edge is in $3m$ triangles. For connectedness, within a lifted base triangle the copies form a complete tripartite system connected by changing one coordinate at a time. At base level, progressions of each fixed step are connected through consecutive shifts by that step. Their long edges connect to the next step up to sign.

The graphs satisfy full triangle minimum-cover eligibility, covering criticality at each edge, two-edge packing resilience, and maximum-packing extension of one or two prescribed triangles. In particular deleting a nonempty subset $D$ of a single triangle lowers the cover number by exactly $|D|$. Deleting a whole triangle lowers packing by exactly one, and deleting a prescribed packing of size two lowers packing by exactly two. If $abx$ is a triangle, every maximum packing of $G_m-ab$ must meet $\{ax,bx\}$, as otherwise $abx$ could be appended. The one-vertex link has $8m$ vertices and an ordinary matching of size $4m$. Even removing a matching of edges cannot leave a vertex cover of size $4m$ when $m\ge8$. Indeed an independent set after removal has at most three classes of size at least two (these classes must form an independent base set) and at most five further vertices, giving size at most $3m+5<4m$. Thus the links also fail the local weak König–Egerváry matching/cover condition.

The graphs do **not** have the critical numerical profile. Their slack is $(64m^2-16)/3>0$, whereas a strict minimum has slack $-1$. Both one-edge and one-triangle deletion give slack one greater than the original, not a tight graph. They are not marked tight failures. The strict parent's inequality bounding packing loss by $(|D|-1)/2$ for every nonempty deletion $D$ fails here already on a minimum cover. No assertion about all possible mixed deletion or restoration profiles is needed. In particular the result leaves open a proof exploiting the tightness of the actual residuals or using unboundedly many centers.
