import networkx as nx
from itertools import combinations
from functools import cache
for g in nx.graph_atlas_g():
    edges={e:i for i,e in enumerate(sorted(tuple(sorted(e)) for e in g.edges()))}
    tri=[sum(1<<edges[e] for e in combinations(t,2)) for t in combinations(g.nodes,3) if all(e in edges for e in combinations(t,2))]
    if not tri or sorted(set(e for t in tri for e in range(len(edges)) if t>>e&1))!=list(range(len(edges))) or min(dict(g.degree()).values())==0: continue
    if not nx.is_connected(nx.Graph([(a,b) for a in tri for b in tri if a&b])): continue
    @cache
    def tau(mask):
        t=next((t for t in tri if t&mask==t),0)
        return 0 if not t else 1+min(tau(mask^1<<i) for i in range(len(edges)) if t>>i&1)
    @cache
    def nu(mask):
        return max((1+nu(mask^t) for t in tri if mask&t==t),default=0)
    full=(1<<len(edges))-1
    q=tau(full)
    if all(tau(full^t)==q-1 for t in tri) and q>nu(full):
        print(len(g),len(edges),len(tri),q,nu(full),nx.to_graph6_bytes(g,header=False).strip())
