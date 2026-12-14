from subgraph import *
from relax import *
from itertools import product
def test(g,k,doMarks=False):
    z=Relax(g,False)
    E=z.M
    L=sum(1<<i for i,(x,y) in enumerate(z.edges) if x<k<=y)
    C=E^L
    if C.bit_count()!=z.t: return
    orig=z.T
    T=[t for t in orig if (t&C).bit_count()==1]
    S={b:sum(1<<i for i,t in enumerate(T) if t&b) for b in bits(E)}
    A=[sum(1<<j for j,u in enumerate(T) if j!=i and t&u) for i,t in enumerate(T)]
    def rainbow(P):
        cand=[ [i for i,t in enumerate(T) if t&b and (t&P).bit_count()<=1] for b in bits(C)]
        root=1<<len(T)
        adj=[a|(root if t&P else 0) for a,t in zip(A,T)]
        def go(lists,co):
            if not lists: return True
            Q=[[i for i in v if all((adj[i]&c).bit_count()<2 for c in co)] for v in lists]
            Q.sort(key=len)
            for i in Q[0]:
                nxt=[c for c in co if not c&adj[i]]+[(1<<i)|sum(c for c in co if c&adj[i])]
                if go(Q[1:],nxt): return True
            return False
        return go(cand,[root])
    if not rainbow(0): return 'RAINBOW FAIL',z.edges,z.show(C)
    if doMarks:
        z.forest=rainbow
        if not z.works(L): return 'MARK FAIL',z.edges,z.show(C),z.fail
    return True
if __name__=='__main__':
    from random import random,choice,seed,shuffle
    seed(461)
    N=Counter()
    for num in range(10000):
        n=choice([8,9,10,11])
        k=n//2+choice([0,0,0,1])
        p=random()*.45+.45; q=random()*.65+.15
        g=nx.empty_graph(n)
        g.add_edges_from((x,y) for x in range(k) for y in range(k,n) if random()<p)
        g.add_edges_from((x,y) for side in [range(k),range(k,n)] for x,y in combinations(side,2) if random()<q and set(g[x])&set(g[y]))
        if sum(nx.triangles(g).values())>130: continue
        r=test(g,k,doMarks=num%3==0)
        if r:
            if r!=True: print(n,k,r,flush=True); break
            N[n]+=1
        if num%500==0: print(num,N,flush=True)
    print('done',N)
