from atlas import *
from check_witness import cvrs
from collections import Counter
import random
class Limit(Exception): pass
def solve(T,A,C,LIM=2000):
    global cnt
    cand=[tuple(i for i,t in enumerate(T) if t&C=={e}) for e in C]
    def go(groups,owners,F):
        global cnt
        cnt+=1
        if cnt>LIM: raise Limit
        def extend(i):
            if any((c&A[i]).bit_count()>1 for c in owners): return None
            return [c for c in owners if not c&A[i]]+[(1<<i)+sum(c for c in owners if c&A[i])]
        if not groups:
            return 1+any(not F>>i&1 and extend(i) for i in range(len(T)))
        res=0
        groups=[[i for i in g if extend(i)] for g in groups]
        groups.sort(key=len)
        random.shuffle(groups[0])
        for i in groups[0]:
            res=max(res,go(groups[1:],extend(i),F|(1<<i)))
            if res==2: return res
        return res
    cnt=0
    return go(cand,[],0)
if __name__=='__main__':
    random.seed(2421)
    N=Counter()
    for attempt in range(4000):
        n=random.choice([8,9,10,11,12])
        p=random.uniform(.36,min(.92,8/n))
        g=nx.fast_gnp_random_graph(n,p,seed=random.randint(0,2**32-1))
        g.remove_edges_from([(x,y) for x,y in g.edges if not set(g[x])&set(g[y])])
        g.remove_nodes_from(list(nx.isolates(g)))
        if len(g)<=7 or sum(nx.triangles(g).values())>115: continue
        d=atlas_data(g)
        if not d: continue
        T,S,A,V,tau,fs=d
        cv=list(cvrs(T,S,V,tau))
        random.shuffle(cv)
        for c in cv[:20]:
            try: res=solve(T,A,c)
            except Limit: res=-1
            N[res]+=1
            if res in [0,1]:
                print('FAIL',res,n,g,list(g.edges),c,N,flush=True)
                exit()
        if attempt%100==0: print(attempt,n,N,flush=True)
    print('done',N)
