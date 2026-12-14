from subgraph import *
def attack(g,u,v):
    n=len(g)
    @lru_cache(None)
    def vc(W):
        for x,y in g.edges:
            if W>>x&1 and W>>y&1:
                return 1+min(vc(W^(1<<x)),vc(W^(1<<y)))
        return 0
    U=(1<<n)-1
    k=vc(U)
    if vc(U^(1<<u))<k or vc(U^(1<<v))<k: return
    if vc(U^(1<<u)^(1<<v))==k:return
    z=Sub(g)
    cand=[P for P in z.LF(z.M) if P.bit_count()==k]
    def fails(P):
        G=nx.Graph()
        G.add_nodes_from(g)
        G.add_edges_from(z.show(P))
        return G.degree(u)==2 or G.degree(v)==2 or nx.has_path(G,u,v)
    bad=[P for P in cand if fails(P)]
    for W in range(1<<n):
        if vc(W)<k: continue
        if not any(all(W>>x&1 and W>>y&1 for x,y in z.show(P)) for P in bad): return
    return z.edges,k,u,v,[z.show(P) for P in bad][:4]
if __name__=='__main__':
    c=0
    for g in nx.graph_atlas_g():
        if not g.size() or sum(nx.triangles(g).values()): continue
        for u,v in nx.non_edges(g):
            if set(g[u])&set(g[v]): continue
            r=attack(g,u,v)
            if r:
                print(r); c+=1; break
    print(c)
