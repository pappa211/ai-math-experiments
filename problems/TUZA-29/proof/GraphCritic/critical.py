from atlas import *
from check_witness import *
from collections import Counter
def critical(g):
    d=atlas_data(g)
    if not d: return
    T,S,A,V,tau,fs=d
    cv=cvrs(T,S,V,tau)
    if set.union(*(set(c) for c in cv))!=set(S): return
    k=tau
    while next(fs(k+1),None)!=None: k+=1
    av=set(S)
    mult=0
    for F in fs(k):
        mult+=1
        av&=set.union(*(T[i] for i in F))
        if not av: break
    return len(g),g.size(),tau,k,len(av),min(s.bit_count() for s in S.values())
if __name__=='__main__':
    for g in nx.graph_atlas_g():
        if list(nx.isolates(g)): continue
        d=critical(g)
        if d: print(g.name,d)
