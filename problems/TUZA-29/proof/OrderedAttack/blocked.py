from collections import Counter
import sys
sys.path.insert(0,'proof/GraphCritic')
from atlas import atlas_data
import networkx as nx
from itertools import combinations
from functools import lru_cache
D=Counter()
for g in nx.graph_atlas_g():
    if list(nx.isolates(g)):continue
    a=atlas_data(g)
    if a is None:continue
    T,S,A,V,tau,fs=a
    if next(fs(tau+2),None)!=None:continue
    Q=list(fs(tau+1))
    if not Q:continue
    def good(P,F):
        I=[i for i in F if T[i]&P]
        if len(I)<2:return True
        if len(I)>2:return False
        h=nx.Graph()
        h.add_nodes_from(F)
        h.add_edges_from((i,j) for i,j in combinations(F,2) if T[i]&T[j])
        return not nx.has_path(h,*I)
    for u,v in nx.non_edges(g):
        X=set(g[u])&set(g[v])
        if not X:continue
        W=[set(combinations(sorted([u,v,w]),2)) for w in X]
        P=[p for p in W if not any(good(p,F) for F in Q)]
        if len(P)<2 or len(P)!=len(W):continue
        Z=T+P
        @lru_cache(None)
        def rec(U):
            if not U:return 0
            return 1+min(rec(tuple(i for i in U if e not in Z[i])) for e in Z[U[0]])
        print(rec(tuple(range(len(Z))))-tau,g.name,tau,u,v,P,list(g.edges))
        D[len(g),len(P)]+=1
print(D)
