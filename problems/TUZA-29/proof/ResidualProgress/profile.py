from itertools import combinations
from functools import lru_cache
from collections import Counter
import networkx as nx

def profile(g):
    edges=sorted(tuple(sorted(e)) for e in g.edges())
    bits={e:1<<i for i,e in enumerate(edges)}
    ts=[sum(bits[e] for e in ((x,y),(x,z),(y,z))) for x,y,z in combinations(sorted(g),3)
        if all(e in bits for e in ((x,y),(x,z),(y,z)))]
    if not ts:return (0,)
    m=0
    for t in ts:m|=t
    def subbits(t):
        while t:
            b=t&-t
            yield b
            t^=b
    @lru_cache(None)
    def cover(mask):
        t=next((t for t in ts if t&mask==t),0)
        if not t:return 0
        return 1+min(cover(mask^b) for b in subbits(t))
    @lru_cache(None)
    def recurse(mask):
        out=()
        for t in ts:
            if t&mask==t:
                sub=recurse(mask^t)
                if len(sub)>len(out):out=sub
                elif len(sub)==len(out):out=tuple(map(min,out,sub))
        return out+(cover(mask),)
    a=recurse(m)
    recurse.cache_clear();cover.cache_clear()
    return a

def compute(a):
    k=len(a)-1
    s=[2*i-v for i,v in enumerate(a)]
    r=max(i for i in range(k+1) if a[i]==i)
    p=k-max(i for i in range(k+1) if s[i]==max(s))
    h=k-max(i for i in range(k+1) if a[i]==a[-1]-3*(k-i))
    red=max(k-i for i in range(k+1) if a[i]==a[-1]-3*(k-i))
    def reflected(a):
        for d in range(2,k*2+2):
            for b in range(1,d):
                def opt(c):return max(range(k+1),key=lambda i:c*i-d*a[i])
                if opt(2*d+b) + opt(2*d-b) <k:return False
        return True
    return (p>r,p>max(s),red>r,red>max(s),not reflected(a),p>red)
if __name__=='__main__':
    count=Counter()
    for g in nx.graph_atlas_g():
        if not g or not nx.is_connected(g):continue
        a=profile(g)
        key=compute(a)
        if not count[key]:print('first',key,a,sorted(g.edges()),flush=True)
        count[key]+=1
    print(count)
