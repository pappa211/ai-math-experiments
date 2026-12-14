"""Short private finite probe of the mixed inequality. Source environment before execution."""
from itertools import combinations
from functools import lru_cache
from collections import Counter
import networkx as nx

def probe(edges):
    edges=sorted(tuple(sorted(e)) for e in edges)
    bits={e:1<<i for i,e in enumerate(edges)}
    n=max((y for x,y in edges),default=-1)+1
    ts=[sum(bits[e] for e in ((x,y),(x,z),(y,z))) for x,y,z in combinations(range(n),3)
        if all(e in bits for e in ((x,y),(x,z),(y,z)))]
    te={1<<i:[t for t in ts if t & (1<<i)] for i in range(len(edges))}
    if not ts or any(not v for v in te.values()):return
    full=(1<<len(edges))-1
    def subbits(t):
        while t:
            b=t&-t
            yield b
            t^=b
    def fmt(t):
        return tuple(edges[b.bit_length()-1] for b in subbits(t))
    @lru_cache(None)
    def covers(mask):
        t=next((t for t in ts if t&mask==t),0)
        if not t:return 0,{0}
        cases=[(b,*covers(mask^b)) for b in subbits(t)]
        m=min(s for b,s,c in cases)
        return m+1,{b|x for b,s,c in cases if m==s for x in c}
    @lru_cache(None)
    def pack(mask):
        v=max((b for b in subbits(mask)),key=lambda b:sum(t&mask==t for t in te[b]),default=0)
        if not v:return 0
        return max([pack(mask^v)]+[1+pack(mask^t) for t in te[v] if t&mask==t])
    cost,cs=covers(full)
    for c in cs:
        if not any(t&c==t for t in ts):continue
        @lru_cache(None)
        def solve(mask):
            candidates=[t for t in ts if t&c!=t and t&mask==t]
            if not candidates:return covers(c&mask)[0],0
            cases=[(val+2,must|t) for t in candidates for val,must in [solve(mask^t)]]
            best=max(v for v,m in cases)
            core=full
            for v,m in cases:
                if v==best:core &= m
            return best,core
        val,core=solve(full)
        nu=pack(full)
        yield ((val-cost,2*nu-cost,bool(core&~c)),(edges,fmt(c),val,cost,nu,fmt(core&~c)))
        solve.cache_clear()
    covers.cache_clear(); pack.cache_clear()

if __name__=='__main__':
    count=Counter()
    for g in nx.graph_atlas_g():
        if not g or not nx.is_connected(g):continue
        for key,w in probe(g.edges()):
            if not count[key]:print('first',key,w,flush=True)
            count[key]+=1
    print(count)
