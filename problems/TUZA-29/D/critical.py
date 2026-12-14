"""Exploratory search for noncofacial packing-critical pairs in defect-one graphs."""
from itertools import combinations
from functools import lru_cache
from collections import Counter
import random,sys,json

def test(es,counts):
    es=sorted(tuple(sorted(e)) for e in es)
    eid={e:1<<i for i,e in enumerate(es)}
    vs=sorted(set(x for e in es for x in e))
    def mask(T):
        a,b,c=T
        return eid[a,b]|eid[a,c]|eid[b,c] if (a,b) in eid and (a,c) in eid and (b,c) in eid else 0
    tri=[m for T in combinations(vs,3) if (m:=mask(T))]
    if not tri:return
    support=0
    for t in tri:support|=t
    if len(vs)<=8 and support.bit_count()!=len(es):return
    if len(tri)<3:return
    by={e:0 for e in eid.values()}
    for e in by:
        by[e]=sum(1<<i for i,t in enumerate(tri) if t&e)
    conf=[sum(1<<i for i,s in enumerate(tri) if t&s) for t in tri]
    parts=[tuple(e for e in by if t&e) for t in tri]
    @lru_cache(None)
    def pack(z):
        if not z:return 0,0
        i=(z&-z).bit_length()-1
        a,b=pack(z&~conf[i]);a+=1;b|=tri[i]
        c,d=pack(z^(1<<i))
        return (a,b&d) if a==c else (a,b) if a>c else (c,d)
    @lru_cache(None)
    def tau(z):
        if not z:return 0
        return 1+min(tau(z&~by[e]) for e in parts[(z&-z).bit_length()-1])
    z=(1<<len(tri))-1
    m,r=pack(z)
    counts['support']+=1
    critical=[e for e in eid if eid[e]&r]
    candidates=[(e,f) for e,f in combinations(critical,2) if not by[eid[e]]&by[eid[f]]]
    if candidates:
        counts['noncofacial']+=1
        q=tau(z)
        counts[str(2*m-q)]+=1
        if q>=2*m-1:return dict(edges=es,k=m,tau=q,pairs=candidates)
    pack.cache_clear();tau.cache_clear()

def source(n):
    import networkx as nx
    if n==7:yield from (g.edges for g in nx.graph_atlas_g())
    elif n==8:
        for g in nx.graph_atlas_g():
            if len(g)!=7:continue
            for z in range(128):
                if z.bit_count()>=2:yield list(g.edges)+[(i,7) for i in range(7) if z>>i&1]
    else:
        rng=random.Random(29)
        for j in range(15000):
            p=rng.uniform(.26,.64)
            yield [e for e in combinations(range(n),2) if rng.random()<p]
if __name__=='__main__':
    for n in map(int,sys.argv[1:]):
        c=Counter()
        for i,es in enumerate(source(n)):
            res=test(es,c)
            if res:print(i,json.dumps(res));break
        print('end',n,i,dict(c),flush=True)
