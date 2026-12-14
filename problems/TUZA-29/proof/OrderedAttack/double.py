from collections import Counter
import sys
sys.path.insert(0,'proof/GraphCritic')
from atlas import atlas_data
import networkx as nx
from itertools import combinations
D=Counter()
for g in nx.graph_atlas_g():
    if list(nx.isolates(g)):continue
    a=atlas_data(g)
    if a is None:continue
    T,S,A,V,tau,fs=a
    if next(fs(tau+2),None)!=None:continue
    Q=set(S)
    for f in fs(tau+1):
        Q={s for s in Q if sum(s in T[i] for i in f)==2}
        if not Q:break
    if not Q:continue
    F0=set(next(fs(tau+1),[]))
    if not F0:continue
    R={s for s in Q if any(all(s not in T[i] for i in f) for f in fs(tau))}
    H=nx.Graph(); H.add_edges_from(Q)
    D[len(g),len(Q),len(R)]+=1
    print(g.name,tau,sorted(Q),sorted(R),list(g.edges),flush=True)
print(D)
