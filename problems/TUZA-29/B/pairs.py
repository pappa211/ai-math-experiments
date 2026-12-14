"""Diagnostics for pairs of distinct maximum packings of simple graphs.
Only outputs concrete witnesses, never treats a size cap as a negative answer.
Run from the campaign root. Non-clique-supported edges are harmless and dropped.
"""
from itertools import combinations
from collections import Counter
from functools import lru_cache
import random,sys,json,time
def bits(x):
    while x:
        a=x&-x
        yield a
        x-=a
def study(n,edges,stats,limit=128,kmin=2):
    e=sorted(set(tuple(sorted(x)) for x in edges))
    ids={a:1<<i for i,a in enumerate(e)}
    def mask(S):return sum(ids.get(pair,0) for pair in combinations(S,2))
    ts={t:a for a in combinations(range(n),3) if (t:=mask(a)).bit_count()==3}
    if len(ts)<kmin*2:return
    full=(1<<len(ts))-1
    ts0=list(ts)
    idx={t:1<<i for i,t in enumerate(ts)}
    by=Counter()
    for t in ts:
        for side in bits(t):by[side]+=idx[t]
    def support(z):
        return sum(ts0[b.bit_length()-1] for b in bits(z))
    adj={idx[t]:sumset([by[x] for x in bits(t)]) for t in ts}
    # Analyze connected supports. A failure of the added-cost test survives in some component.
    curr=1
    while True:
        tmp=sumset(adj[i] for i in bits(curr))
        if tmp==curr:break
        curr=tmp
    if tmp!=full:return
    @lru_cache(None)
    def opt(z):
        if not z:return 0,1
        a=z&-z
        k1,b1=opt(z&~adj[a]);k1+=1
        k2,b2=opt(z-a)
        if k1==k2:return k1,b1+b2
        return (k1,b1) if k1>k2 else (k2,b2)
    def gen(z):
        if not z:yield 0;return
        a=z&-z
        k=opt(z)[0]
        if opt(z&~adj[a])[0]==k-1:
            for t in gen(z&~adj[a]):yield a+t
        if opt(z-a)[0]==k:yield from gen(z-a)
    k,N=opt(full)
    if k<kmin or N<2:return
    stats['qualifies']+=1
    if N>limit:stats['capped']+=1;return
    packings={w:support(w) for w in gen(full)}
    assert len(packings)==N and all(v.bit_count()==3*k for v in packings.values())
    opt.cache_clear()
    kval=any(mask(A).bit_count()==6 for A in combinations(range(n),4))
    best=None
    for (i,P),(j,Q) in combinations(packings.items(),2):
        if best is not None and (P&Q).bit_count()>best[0]:continue
        C=P&Q
        p3=sum((ts0[b.bit_length()-1]&~C)==0 for b in bits(i))
        q3=sum((ts0[b.bit_length()-1]&~C)==0 for b in bits(j))
        score=C.bit_count(),-p3-q3,(i&j).bit_count()
        if best is None or score<best:best=score;matches=[]
        if score==best:matches.append((i,j,P,Q,C,p3,q3))
    c,b,s=best
    key='K4/' if kval else 'free/'
    stats[key+'tested']+=1
    if b:stats[key+'trivalent']+=1
    if s:stats[key+'shared']+=1
    out=[]
    for i,j,P,Q,C,p3,q3 in matches:
        uncovered=tuple(t for t in ts if not t&C)
        extra=cover(uncovered)
        score=(c+extra-2*k)
        rowsP=[ts0[x.bit_length()-1] for x in bits(i)]
        rowsQ=[ts0[x.bit_length()-1] for x in bits(j)]
        pleaves=sumset(t for t in rowsP if (t&C).bit_count()==1)&~C
        qleaves=sumset(t for t in rowsQ if (t&C).bit_count()==1)&~C
        nol=any(not t&(pleaves|qleaves) for t in uncovered)
        if not b:assert not nol
        test=[flag for flag,z in (('uncovered',uncovered),('expensive',score>0),('expensive_clean',score>0 and not b),('expensive_pure',extra>max(0,2*k-c) and s==0),('leaflessmiss',nol)) if z]
        out.append((score,test,(rowsP,rowsQ),C,extra))
    for flag in set(x for _,lst,*_ in out for x in lst):
        if all(flag in lst for _,lst,*_ in out):stats[key+'all_'+flag]+=1
    for score,lst,(X,Y),C,extra in out:
        for flag in lst:
            h=key+flag
            if stats[h]==0:
                g={'key':h,'k':k,'N':N,'best':best,'optpairs':len(matches),'extra':extra,'P':[ts[t] for t in X],'Q':[ts[t] for t in Y],'missed':[ts[t] for t in ts if t&C==0], 'edges':[s for s in e if by[ids[s]]]}
                print(json.dumps(g),flush=True)
            stats[h]+=1
def sumset(a):
    m=0
    for z in a:m|=z
    return m
def cover(ts):
    @lru_cache(None)
    def rec(S):
        if not S:return 0
        return 1+min(rec(tuple(t for t in S[1:] if not t&x)) for x in bits(S[0]))
    ans=rec(ts)
    rec.cache_clear()
    return ans
def graphs(n,seed,total):
    import networkx as nx
    if n==7:
        yield from ((len(g),g.edges()) for g in nx.graph_atlas_g() if len(g)>=4)
        return
    if n==8:
        for g in nx.graph_atlas_g():
            if len(g)==7:
                for s in range(128):
                    if s.bit_count()>=2:yield 8,list(g.edges())+[(i,7) for i in range(7) if (s>>i)&1]
        return
    r=random.Random(seed)
    for _ in range(total):
        e=list(combinations(range(n),2))
        r.shuffle(e)
        adj=[0]*n
        parsed=[]
        p=r.uniform(.25,.85)
        for a,b in e:
            if r.random()>p:continue
            common=adj[a]&adj[b]
            if any(common&adj[x.bit_length()-1] for x in bits(common)):continue
            parsed.append((a,b));adj[a]|=1<<b;adj[b]|=1<<a
        yield n,parsed
if __name__=='__main__':
    n,seed,total=map(int,sys.argv[1:])
    st=time.monotonic()
    stats=Counter()
    for it,(size,e) in enumerate(graphs(n,seed,total)):
        study(size,e,stats)
        if it and it%20000==0:print('step',it,dict(stats),round(time.monotonic()-st,2),flush=True)
    print('end',it,dict(stats),round(time.monotonic()-st,2))
