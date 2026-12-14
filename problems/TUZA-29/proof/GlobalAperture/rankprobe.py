"""Compare the purely rank-based sufficient criterion with direct b."""
import itertools, networkx as nx, sys, random
from functools import lru_cache
from collections import Counter
from flags import pair,pairs,bits
def test(W,E,Ts):
    J=pairs(W)&E
    @lru_cache(maxsize=50000)
    def pack(K):
        return max((2+pack(K-t) for t in Ts if t&K==t),default=0)
    val=pack(E)
    cost=len(W)+val
    for i in range(len(W)):
        for S in itertools.combinations(W,len(W)-i):
            D=J&pairs(S)
            if i+D.bit_count()>=cost:continue
            cost=min(cost,i+D.bit_count()+pack(E-D))
    if cost<=val:return val-cost
    L=[(u,v,pair(u,v)) for u,v in itertools.combinations(W,2) if pair(u,v)&J]
    y={v:v for v in W}
    def walk(i,k,H):
        nonlocal val
        if val>=cost or val>=k+len(L)-i+pack(H):return
        val=max(val,k+pack(H))
        if val>=cost or i==len(L):return
        u,v,e=L[i];a,b=y[u],y[v]
        if min(a,b)!=-1 and a!=v:
            y[u]=y[v]=-1
            y[a]=b;y[b]=a
            walk(i+1,k+1,H-e)
            y[u]=a;y[v]=b;y[a]=u;y[b]=v
        walk(i+1,k,H)
    walk(0,0,E)
    pack.cache_clear()
    return val-cost
def trial(n,E,Wsubset):
    V=range(n)
    T=[pairs(t) for t in itertools.combinations(V,3) if E&pairs(t)==pairs(t)]
    for W in Wsubset:
        if len(W)<2:continue
        if (g:=test(W,E,T))<0:
            print('bad',n,E,W,[(a,b) for a,b in itertools.combinations(V,2) if pair(a,b)&E],g,flush=True)
            return True
def atlas():
    bad=0
    for A in nx.graph_atlas_g():
        n=len(A)
        if n<3 or not nx.is_connected(A):continue
        G=sum(pair(i,j) for i,j in A.edges())
        for x in A:
            X=sum(pair(i,x) for i in A[x])
            if trial(n,G-X,[list(A[x])]):
                bad+=1
                if bad>=10:return
    print('atlas',bad)
if __name__=='__main__':
    random.seed(420)
    if len(sys.argv)==1:atlas()
    else:
        n=int(sys.argv[1]);k=int(sys.argv[2])
        for i in range(k):
            p=random.uniform(0.15,0.83)
            G=sum(pair(a,b) for a,b in itertools.combinations(range(n),2) if random.random()<p)
            W=[i for i in range(n) if random.random()<0.8]
            if trial(n,G,[W]):break
        else:print(k,'ok')
