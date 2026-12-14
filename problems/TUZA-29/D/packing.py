"""Exact block-packings and constrained covers in finite simple graphs. Python 3.12."""
from functools import lru_cache
from itertools import combinations, product
from collections import Counter
import sys, random, json

def check(edges,exhaust=False):
    es=sorted(tuple(sorted(e)) for e in edges)
    if not es: return
    eid={e:1<<i for i,e in enumerate(es)}
    vs=sorted(set(x for e in es for x in e))
    def mask(S):
        m=0
        for e in combinations(S,2):
            if e not in eid: return 0
            m|=eid[e]
        return m
    tri={m:T for T in combinations(vs,3) if (m:=mask(T))}
    if not tri: return
    full=(1<<len(es))-1
    support=0
    for m in tri:support |= m
    if support!=full:return
    blocks={m:T for T in combinations(vs,4) if (m:=mask(T))}
    blocks.update(tri)
    by={1<<i:[] for i in range(len(es))}
    for m in blocks:
        for e in combinations(blocks[m],2):by[eid[e]].append(m)
    @lru_cache(None)
    def opt(S):
        if not S:return (0,0)
        e=S&-S
        res=opt(S^e)
        for m in by[e]:
            if m&S==m:
                a,b=opt(S^m)
                res=max(res,(a+1,b+(m not in tri)))
        return res
    def gen(S):
        if not S: yield ();return
        e=S&-S
        a,b=opt(S)
        if opt(S^e)==(a,b):
            yield from gen(S^e)
        for m in by[e]:
            if m&S==m and opt(S^m)==(a-1,b-(m not in tri)):
                for rest in gen(S^m):yield (m,)+rest
    a,b=opt(full)
    def test(M):
        h=full^sum(M)
        pairs=[[eid[e]|eid[tuple(x for x in blocks[m] if x not in e)] for e in combinations(blocks[m],2) if blocks[m][0] in e] for m in M if m not in tri]
        tmask=sum(m for m in M if m in tri)
        for opp in product(*pairs):
            rem=[t&tmask for t in tri if not t&sum(opp)]
            if 0 in rem:continue
            rem.sort(key=int.bit_count)
            def cover(i,c,d):
                while i<len(rem) and c&rem[i]: i+=1
                if i==len(rem):return True
                if not d:return False
                z=rem[i]
                while z:
                    e=z&-z
                    if cover(i+1,c|e,d-1):return True
                    z^=e
                return False
            if cover(0,0,2*(a-b)):return True
        return False
    bad=good=0
    witness=None
    for M in gen(full):
        if test(M):good+=1
        else:
            bad+=1
            if witness is None:witness=[blocks[m] for m in M]
        if not exhaust and good:break
    opt.cache_clear()
    if bad:
        return dict(edges=es,m=a,b=b,bad=bad,good=good,witness=witness)

def run(n,seed):
    import networkx as nx
    rng=random.Random(seed)
    miss=0
    if n==7: source=(g.edges() for g in nx.graph_atlas_g())
    elif n==8:
        source=(list(g.edges())+[(i,7) for i in range(7) if z>>i&1] for g in nx.graph_atlas_g() if len(g)==7 for z in range(128) if z.bit_count()>=2)
    else:
        def candidate():
            while True:
                p=rng.uniform(.25,.73)
                es=[e for e in combinations(range(n),2) if rng.random()<p]
                s=set(es)
                yield [e for e in es if any(tuple(sorted((e[0],i))) in s and tuple(sorted((e[1],i))) in s for i in range(n))]
        source=candidate()
    for i,es in enumerate(source):
        z=check(es,n<=8)
        if z:
            miss+=1
            if miss<=3 or z['good']==0:print(i,json.dumps(z),flush=True)
            if z['good']==0:break
        if i and i%5000==0:print("step",i,"miss",miss,flush=True)
        if n>8 and i>=50000:break
    print("end",i,"miss",miss)
if __name__=='__main__':run(int(sys.argv[1]),int(sys.argv[2]))
