"""Find violations for covering after prescribing common matching edges.
Run from campaign root with python -m B.cutpath.test n seed N [maxpairs]."""
from itertools import combinations
from collections import Counter
from functools import lru_cache
from B.pairs import bits,cover,sumset,graphs
import sys,time,random
def study(n,edges,stats,limit=70):
    e=sorted(set(tuple(sorted(x)) for x in edges))
    ids={a:1<<i for i,a in enumerate(e)}
    def mask(S):return sum(ids.get(pair,0) for pair in combinations(S,2))
    ts={t:a for a in combinations(range(n),3) if (t:=mask(a)).bit_count()==3}
    if len(ts)<4 or len(ts)>72:return
    full=(1<<len(ts))-1
    ts0=list(ts)
    idx={t:1<<i for i,t in enumerate(ts)}
    by=Counter()
    for t in ts:
        for side in bits(t):by[side]+=idx[t]
    def rows(z):
        return tuple(ts0[x.bit_length()-1] for x in bits(z))
    adj={idx[t]:sumset([by[x] for x in bits(t)]) for t in ts}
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
    if k<2 or N<2 or N>limit:return
    M={w:rows(w) for w in gen(full)}
    opt.cache_clear()
    kval=any(mask(A).bit_count()==6 for A in combinations(range(n),4))
    key='clique' if kval else 'free'
    @lru_cache(None)
    def cost(B):
        return cover(tuple(t for t in ts if not t&B))
    def match(O,V):
        if not O:yield 0
        else:
            x=O[0]
            for y in V:
                if x&y:
                    for s in match(O[1:],[v for v in V if v!=y]):yield s+(x&y)
    def forest(u):
        while u:
            a=next((a for a in bits(u) if (adj[a]&u).bit_count()<=2),None)
            if a==None:return False
            u-=a
        return True
    results={}
    for (x,P),(y,Q) in combinations(M.items(),2):
        if x&y:continue
        mark=key+'-forest' if forest(x|y) else key+'-general'
        for b in match(P,Q):
            v=cost(b)-k
            if mark not in results:results[mark]=[v,v]
            results[mark]=[min(results[mark][0],v),max(results[mark][1],v)]
            if v>0 and stats[mark+' bad']==0:
                print(mark,'bad k,val',k,v,'P',[ts[t] for t in P],'Q',[ts[t] for t in Q],'B',[t for t in e if ids[t]&b],'extra',[ts[t] for t in ts if not t&(sum(P)|sum(Q))],'rem',[ts[t] for t in ts if not t&b],flush=True)
                stats[mark+' bad']+=1
    for mark,(l,h) in results.items():
        stats[mark]+=1
        if h>0:stats[mark+' some violation']+=1
        if l>0:
            if not stats[mark+' all violation']:print(mark,'ALL',list(ts.values()),flush=True)
            stats[mark+' all violation']+=1
    cost.cache_clear()
if __name__=='__main__':
    n,seed,total,*sizes=map(int,sys.argv[1:])
    st=time.monotonic()
    stats=Counter()
    for it,(size,e) in enumerate(graphs(n,seed,total)):
        study(size,e,stats,*sizes)
        if it and it%10000==0:print('step',it,dict(stats),round(time.monotonic()-st,2),flush=True)
    print('end',it,dict(stats),round(time.monotonic()-st,2))
