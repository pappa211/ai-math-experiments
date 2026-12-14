from subgraph import *
def test(g):
    z=Sub(g,False)
    @lru_cache(None)
    def vc(E):
        if E==0:return 0
        u,v=z.edges[(E&-E).bit_length()-1]
        return 1+min(vc(E&~star[u]),vc(E&~star[v]))
    star=[sum(1<<i for i,e in enumerate(z.edges) if u in e) for u in g]
    A=[star[u]|star[v] for u,v in z.edges]
    k=vc(z.M)
    for target in range(max(d for _,d in g.degree()),k+1):
        masks=[P for P in z.LF(z.M) if P.bit_count()==target]
        def go(idx,palette):
            if len(palette)+len(A)-idx<target: return
            if idx==len(A):
                if any(all(P&b for b in palette) for P in masks): return
                for n in range(1,target):
                    if any(vc(sum(X))<n for X in combinations(palette,n)):return
                return [z.show(b) for b in palette]
            for i,b in enumerate(palette):
                if A[idx]&b: continue
                r=go(idx+1,palette[:i]+[b|(1<<idx)]+palette[i+1:])
                if r:return r
            if len(palette)<target: return go(idx+1,palette+[1<<idx])
        r=go(0,[])
        if r:return r
if __name__=='__main__':
    for g in nx.graph_atlas_g():
        if not g.size() or not nx.is_connected(g) or sum(nx.triangles(g).values()): continue
        r=test(g)
        if r: print(g,r,flush=True);break
    else: print('passed')
