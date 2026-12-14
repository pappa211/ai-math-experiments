import networkx as nx
from itertools import combinations
from functools import lru_cache

def atlas_data(G):
    edges=list(G.edges)
    E={tuple(sorted(x)) for x in edges}
    T=[set(combinations(sorted(c),2)) for c in nx.enumerate_all_cliques(G) if len(c)==3]
    if not T or set.union(*T)!=E: return
    S={e:sum((1<<i) for i,t in enumerate(T) if e in t) for e in E}
    V=2**len(T)-1
    A=[sum(1<<j for j in range(len(T)) if i!=j and T[i]&T[j]) for i in range(len(T))]
    C=0
    D=1
    while C!=D:
        C=D
        for i,a in enumerate(A):
            if C>>i&1: D |= a
    if D!=V: return
    @lru_cache(None)
    def tau(U):
        if U==0: return 0
        return 1+min(tau(U&~S[e]) for e in T[(U&-U).bit_length()-1])
    def forests(target):
        def go(U,F,owners):
            if len(F)==target: yield F; return
            while U.bit_count()>=target-len(F):
                v=U&-U
                U ^= v
                i=v.bit_length()-1
                if A[i] & sum(1<<j for j in F)==0:
                    yield from go(U,F+[i],owners+[(1<<i)])
                else:
                    touch=[c for c in owners if c&A[i]]
                    if any((c&A[i]).bit_count()>1 for c in touch): continue
                    yield from go(U,F+[i],[c for c in owners if not c&A[i]]+[v+sum(touch)])
        yield from go(V,[],[])
    return T,S,A,V,tau(V),forests
if __name__=='__main__':
    from collections import Counter
    N=Counter()
    for g in nx.graph_atlas_g():
        if list(nx.isolates(g)): continue
        d=atlas_data(g)
        if not d: continue
        T,S,A,V,tau,fs=d
        k=tau
        while next(fs(k),None)!=None: k+=1
        k-=1
        N[len(g),k-tau]+=1
        if k<=tau: print('possible CE',g,tau,k,list(g.edges))
    print(N)
