from relax import *
if __name__=='__main__':
    N=Counter()
    for g in nx.graph_atlas_g():
        if list(nx.isolates(g)): continue
        if not g.size() or not all(set(g[x])&set(g[y]) for x,y in g.edges): continue
        z=Relax(g)
        if any(not z.permitted(b) for b in bits(z.M)): continue
        J=z.solve()
        if J==None: print('FAIL',g.name,z.t,z.tried,z.edges,[z.show(P) for P in z.forbidden],flush=True); break
        N[z.tried]+=1
        if z.tried>1: print(g.name,z.t,z.tried,z.show(J),flush=True)
    print(N)
