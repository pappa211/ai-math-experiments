# Factor approach before comparison, 2026-12-14

I will try to exploit the compatibility graph whose vertices are edges of G.
Connect two exactly when they span a triangle. Each such pair has a unique
completion. The graph of all pairs splits canonically into edge-disjoint
K3s indexed by the triangles of G. A packing is a collection of
vertex-disjoint canonical K3s. Given an ordinary matching of pairs one
wants at least half as many disjoint canonical K3s, after paying for shared
completions. If all pairs share one completion (a book), the matching
bound fails. To remove congestion one can delete high-load completions
for unit cost, use Tutte–Berge or 2-matching inequalities on the residual
graph, and aim for a cover and packing simultaneously. Crucial structural
input is that completions through a fixed pair of G use arms indexed by
distinct third vertices, so any conflict between groups shares a side
with a forced endpoint. First bottleneck is a valid deficiency formula
accounting for book congestion and odd pair components.
