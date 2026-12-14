from atlas import *
from collections import Counter
def cvrs(T,S,V,k):
    def f(U,R):
        if U==0:
            if len(R)==k:
                yield R
        elif len(R)<k:
            for e in T[(U&-U).bit_length()-1]:
                yield from f(U&~S[e],R|frozenset({e}))
    return set(f(V,frozenset()))
def examine(g):
    d=atlas_data(g)
    if d is None: return
    T,S,A,V,tau,fs=d
    cv=cvrs(T,S,V,tau)
    crit=set.union(*(set(c) for c in cv))==set(S)
    cnt=0
    aug=0
    for c in cv:
        cand=[[i for i,t in enumerate(T) if t&c=={e}] for e in c]
        cand.sort(key=len)
        def go(L,H):
            if not L:
                C=[i for i in range(len(T)) if i not in H and nx.is_forest(
                    nx.Graph([(u,v) for u in H+[i] for v in H+[i] if A[u]>>v&1]))] if False else []
                for i in range(len(T)):
                    if i in H: continue
                    J=nx.Graph()
                    J.add_nodes_from(H+[i])
                    J.add_edges_from([(u,v) for u in H+[i] for v in H+[i] if A[u]>>v&1])
                    if nx.is_forest(J): return 2
                return 1
            res=0
            for i in L[0]:
                J=nx.Graph()
                J.add_nodes_from(H+[i])
                J.add_edges_from([(u,v) for u in H+[i] for v in H+[i] if A[u]>>v&1])
                if nx.is_forest(J): res=max(res,go(L[1:],H+[i]))
                if res==2: break
            return res
        m=go(cand,[])
        if m: cnt+=1
        if m==2: aug+=1
    return crit,len(cv),cnt,aug
if __name__=='__main__':
    N=Counter()
    for g in nx.graph_atlas_g():
        if list(nx.isolates(g)): continue
        d=examine(g)
        if not d: continue
        crit,K,c,a=d
        N[crit,c==0,a==0,K==c,K==a]+=1
        if not a or c<K: print(g,d)
    print(N)
