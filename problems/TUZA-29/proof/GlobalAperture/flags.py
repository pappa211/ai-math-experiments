"""Small exact checks. python proof/GlobalAperture/flags.py"""
from itertools import combinations
from functools import lru_cache
from collections import Counter
import sys
import networkx as nx
def pair(u,v):
    return 1<<(max(u,v)*(max(u,v)-1)//2+min(u,v))
def pairs(T):
    return sum(pair(*ij) for ij in combinations(T,2))
def bits(m):
    while m:
        j=m&-m
        yield j
        m-=j
def solve(n,G,full=False):
    V=range(n)
    T=[pairs(t) for t in combinations(V,3) if G&pairs(t)==pairs(t)]
    @lru_cache(maxsize=5000)
    def tau(H):
        t=next((t for t in T if H&t==t),None)
        return 0 if not t else 1+min(tau(H-i) for i in bits(t))
    q=tau(G)
    def bad(x):
        W={i for i in V if i!=x and pair(i,x)&G}
        X=sum(pair(i,x) for i in W)
        R=G-X
        J=pairs(W)
        rim={ij: (i,j) for i,j in combinations(W,2) if (ij:=pair(i,j))&G}
        @lru_cache(maxsize=5000)
        def forest(H):
            L=[rim[e] for e in bits(H)]
            # track the endpoint of each nontrivial path. -1 means interior.
            y=list(V)
            best,saved=0,0
            def walk(i,k):
                nonlocal best,saved
                if k+len(L)-i<best:return
                if i==len(L):
                    if k>best:saved=0
                    best=k
                    saved|=sum(1<<a for a in W if y[a]!=-1)
                    return
                u,v=L[i];a,b=y[u],y[v]
                if min(a,b)!=-1 and a!=v:
                    y[u]=y[v]=-1
                    y[a]=b;y[b]=a
                    walk(i+1,k+1)
                    y[u]=a;y[v]=b;y[a]=u;y[b]=v
                walk(i+1,k)
            walk(0,0)
            return best,saved
        best = -1
        exposed=opened=0
        B=[(p,i) for i in W for j in set(V)-W-{x} if (p:=pair(i,j))&G]
        optseen=set()
        def rec(H,j,d):
            nonlocal best,exposed,opened
            b,F=forest(J&H)
            k=d+b
            if k>best:
                best,exposed,opened=k,0,0
                optseen.clear()
            if k==best:
                exposed|=sum(p for p,i in B if p&H and F&(1<<i))
                opened|=F
                optseen.add(H)
            for z in range(j,len(T)):
                if T[z]&H==T[z]:rec(H-T[z],z+1,d+2)
        rec(R,0,0)
        if best<q:return ('FAIL',x,best,q)
        if best!=q:return ('loose',)
        if any(not p&exposed for p,i in B):return ('badflag',x,best,[(p,i) for p,i in B if not p&exposed])
        if any(not (1<<i)&opened for i in W):return ('locked',x,best)
        if full:
            for v in W:
                if not any( (forest(H&J)[1] & (1<<v)) and all(H&p for p,i in B if i==v) for H in optseen):return ('full',x,best,v)
        return ('tight',)
    for x in V:
        r=bad(x)
        yield r
    tau.cache_clear()
if __name__=='__main__':
    tab=Counter()
    for A in nx.graph_atlas_g():
        n=len(A)
        if n<3 or not nx.is_connected(A):continue
        G=sum(pair(i,j) for i,j in A.edges())
        for r in solve(n,G,True):
            tab[r[0]]+=1
            if r[0] not in ('tight','loose') and tab[r[0]]<=5:
                print(n,G,list(A.edges()),r,flush=True)
    print(tab)
