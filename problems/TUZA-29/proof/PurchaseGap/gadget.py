"""Exploratory search. Positive examples only. Use a time limit."""
from functools import lru_cache
from itertools import combinations
from collections import Counter
import random,sys,time,networkx as nx

def bits(mask):
    while mask:
        x=mask & -mask
        mask-=x
        yield x
def union(it):
    a=0
    for i in it:a|=i
    return a

def probe(n,edges):
    e=sorted(tuple(sorted(x)) for x in edges)
    ids={a:1<<i for i,a in enumerate(e)}
    triangles={t:x for x in combinations(range(n),3)
               if (t:=sum(ids.get(a,0) for a in combinations(x,2))).bit_count()==3}
    edge_mask=union(triangles)
    tlist=list(triangles)
    full=(1<<len(tlist))-1
    def as_edges(b):return [e[i.bit_length()-1] for i in bits(b)]
    def as_pack(b):return [triangles[tlist[i.bit_length()-1]] for i in bits(b)]
    if not full:return
    near={i:sum(1<<j for j,t in enumerate(tlist) if i&t) for i in bits(edge_mask)}
    closed={1<<j:union(near[i] for i in bits(t)) for j,t in enumerate(tlist)}
    s=1
    while (ss:=union(closed[z] for z in bits(s)))!=s:s=ss
    if s!=full:return
    @lru_cache(None)
    def opt(mask):
        if not mask:return 0
        a=mask&-mask
        return max(1+opt(mask&~closed[a]),opt(mask^a))
    @lru_cache(None)
    def cover(mask):
        if not mask:return 0,0
        first=tlist[(mask&-mask).bit_length()-1]
        opts=[(t+1,y|x) for x in bits(first) for t,y in [cover(mask&~near[x])]]
        best=min(t for t,y in opts)
        return best,union(y for t,y in opts if t==best)
    def packs(mask):
        if not mask:yield 0;return
        a=mask&-mask
        k=opt(mask)
        if opt(mask&~closed[a])+1==k:
            for rest in packs(mask&~closed[a]):yield a|rest
        if opt(mask^a)==k:yield from packs(mask^a)
    k=opt(full)
    t0=cover(full)[0]
    if t0+k<2*k:return
    cands=[]
    for w in packs(full):
        side=union(tlist[i.bit_length()-1] for i in bits(w))
        f=union(s for t in tlist if (s:=t&side).bit_count()==1)
        if any((f&tlist[x.bit_length()-1]).bit_count()>=2 for x in bits(w)):continue
        lost=union(near[x] for x in bits(f))
        forced,mask=cover(full&~lost)
        forced+=f.bit_count()
        if forced>=2*k:
            status='FAIL' if forced>2*k else ('GADGET' if side&~(mask|f) else 'TIGHT')
            yield status, (k,t0,forced,as_edges(edge_mask),as_pack(w),as_edges(f),as_edges(side&~(mask|f)))
        cands.append((w,side,f,lost))
    for (w,P,F,A),(v,Q,K,B) in combinations(cands,2):
        if (w^v).bit_count()!=2:continue
        forced,mask=cover(full&~(A|B))
        forced+=(F|K).bit_count()
        if forced>2*k:yield 'SWAP_FAIL',(k,t0,forced,as_edges(edge_mask),as_pack(w),as_pack(v),as_edges(F|K))
        if forced==2*k and P&Q&~(mask|F|K):
            yield 'SHARED_GADGET',(k,t0,forced,as_edges(edge_mask),as_pack(w),as_pack(v),as_edges(F|K),as_edges(P&Q&~(mask|F|K)))
    cover.cache_clear()
    opt.cache_clear()

def graphs(n):
    for g in nx.graph_atlas_g():
        if len(g)>n or len(g)<3:continue
        if n<=7:yield len(g),g.edges()
        elif len(g)==7:
            for b in range(128):
                if b.bit_count()<2:continue
                yield 8,list(g.edges())+[(i,7) for i in range(7) if b>>i&1]
if __name__=='__main__':
    stats=Counter()
    start=time.monotonic()
    for index,(size,edges) in enumerate(graphs(int(sys.argv[1]))):
        for key,data in probe(size,edges):
            if not stats[key]:print(key,data,flush=True)
            stats[key]+=1
        if index and index%10000==0:print(index,stats,time.monotonic()-start,flush=True)
    print(index,stats,time.monotonic()-start,flush=True)
