"""Diagnostic search using deletion-link connectedness bounds, not a proof certificate."""
import networkx as nx
import random,sys
from functools import lru_cache
from itertools import combinations
def test(g,term=None):
    n=len(g)
    E=list(g.edges())
    N=(1<<len(E))-1
    d=[0]*n
    for i,(a,b) in enumerate(E):
        d[a]|=1<<i;d[b]|=1<<i
    alpha=max(map(len,nx.find_cliques(nx.complement(g))))
    k=n-alpha
    def bits(m):
        while m:
            v=m&-m
            yield v
            m^=v
    hits=0
    @lru_cache(maxsize=250000)
    def bound(S,U,h):
        nonlocal hits
        hits+=1
        if hits>3000000:raise OverflowError
        if h<=0:return True
        if not U:return False
        deg=[(S&q).bit_count()+(i==term) for i,q in enumerate(d)]
        # Paired paths, parity only matters when both endpoints are present.
        def nbr(i):
            for b in bits(S&d[i]):
                u,v=E[b.bit_length()-1];yield i^u^v
        mate={}
        for i in range(n):
            if (S&d[i]).bit_count()!=1 or i in mate:continue
            prev,v=i,next(nbr(i))
            t=1
            while (S&d[v]).bit_count()==2:
                prev,v=v,next(z for z in nbr(v) if z!=prev);t+=1
            mate[i]=(v,t);mate[v]=(i,t)
        for b in bits(U):
            i,j=E[b.bit_length()-1]
            if max(deg[i],deg[j])>=2 or (i in mate and mate[i][0]==j and not mate[i][1]%2):U-=b
        if not U:return False
        # lazy free edge test. S∪U bipartiteness on component implied by explicit search.
        choices=[]
        for b in bits(U):
            i,j=E[b.bit_length()-1]
            t=(d[i]&U).bit_count()+deg[i];s=(d[j]&U).bit_count()+deg[j]
            if max(s,t)<=2 and (min(s,t)==1 or term in (i,j)):return True
            choices.append((max(t,s),t+s,b))
        for _,_,b in sorted(choices,reverse=True):
            if bound(S|b,U^b,h-1) and bound(S,U^b,h):return True
        return False
    try: b=bound(0,N,k)
    except OverflowError:b='?'
    bound.cache_clear()
    return k,b,hits
def inputs():
    yield nx.petersen_graph()
    yield nx.mycielski_graph(4)
    yield nx.circulant_graph(13,[1,5])
    yield nx.dodecahedral_graph()
if __name__=='__main__':
    for g in inputs():print(list(g.edges()),test(g),flush=True)
