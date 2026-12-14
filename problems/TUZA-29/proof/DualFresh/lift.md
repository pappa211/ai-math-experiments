# Appending a residual packing with two incident edges avoided

Ordinary corollary of [pseudoforest.md](pseudoforest.md) and [local.md](local.md). It allows some four-cliques, five-cliques, and more general residual graphs.

Take a graph G, possibly containing four-cliques, and a union X of pairwise edge-disjoint subgraphs X_i of ranks n_i. For each X_i suppose an internal cover C_i of size at most 2n_i is given, and a maximum packing of X_i can avoid any specified one edge or two incident edges of X_i outside C_i. These avoidances may depend on the specified edges.

Write G' for G minus the union of the C_i. Suppose G' is K4-free. Take p singleton triangles and q diamonds pairwise edge-disjoint and disjoint in edges from X. Suppose
\[
   \nu(G)=p+q+\sum_i n_i.
\]
Apply the hypotheses and definitions of local.md to G' except for the rank condition. Require that all specified contact witnesses avoid every edge in X. Then
\[
   \tau(G)\le 2\sum_i n_i+q+3r+|A|+2(p-r)
           =2\nu(G)-q+r+|A|.
\]
There is no assumption that G' has rank p+q or that deleting X preserves the triangles involving different blocks.

## Verification

Every use of maximality in local.md and the cited bipartite cover argument is an augmentation of one of the following kinds. A triangle missing all singleton sides and spines is appended. Two specified contacts on different sides of a singleton are inserted. One unpaid triangle is inserted with witnesses. Two unpaid triangles sharing a vertex are inserted with witnesses. Each augmentation is understood to replace the indicated old owners and to allow new orientations of diamonds.

In the first kind an inserted triangle uses at most two edges of any X_i, since all its internal triangles have been paid. Any two are incident. In the second kind there is no use of X. In the remaining two kinds each unpaid triangle uses at least two singleton sides, and in the last kind its possible outside edges are ba,bc with common point b in the notation of cyclic.md. Every specified witness avoids X. Thus a maximum packing of each X_i can be chosen to append to each proposed augmentation, contradicting the rank equation in G. All clique exclusions in the local proof take place in G', where they hold by assumption. Finally buy the C_i as well.

For a four-clique buy an opposite pair and avoid the designated edges in a face missing their common endpoint. For a five-clique buy the internal pairs of a 2+3 partition. To avoid edges vu and vw use the faces vxy and uxw on the five vertices v,u,w,x,y. These give ranks one and two respectively, the latter upper bound following since three edge-disjoint triangles cannot fit on five vertices. Indeed two must meet in one vertex, saturating all four edges there, and the four remaining vertices have at most a four-cycle of unused edges.

### Example of the hypotheses

If the X_i comprise all four-cliques of G and these are pairwise edge-disjoint, then deleting the chosen opposite pairs indeed leaves a K4-free graph. One still needs the rank equation, contact and witness hypotheses. This is not a general reduction from graphs with four-cliques to graphs without them.
