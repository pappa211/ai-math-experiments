"""Bound the cost of a vertex using just the residual packing number and original price.
Run as python -m B.star.perimeter 7 or 8 (atlas R up to 7 plus one arbitrary apex)
or n trials seed for random R of n-1 vertices. Diagnostic only."""
from itertools import combinations
from collections import Counter
from functools import lru_cache
from B.pairs import bits,cover,sumset
import time,random,sys
def graphs(n,trials,seed):
    if n<=8:
        import networkx as nx
        for g in nx.graph_atlas_g():
            if 2<=len(g)<n:yield len(g),list(g.edges())
        return
    r=random.Random(seed)
    for _ in range(trials):
        a=r.uniform(.32,.86)
        e=[(i,j) for i,j in combinations(range(n-1),2) if r.random()<a]
        yield n-1,e
def run(n,E,rand,stats):
    edges=list(E)
    V=list(range(n))
    N=1<<n
    rbits=[(1<<a)|(1<<b) for a,b in E]
    def sub(Y):
        while Y:
            yield Y
            Y=(Y-1)&z
    def mask(Y):return sum(1<<i for i,ab in enumerate(rbits) if Y&ab==ab)
    tri=[t for a,b,c in combinations(V,3) if (t:=mask((1<<a)|(1<<b)|(1<<c))).bit_count()==3]
    if len(tri)>37:return
    occ=[sum(1<<j for j,t in enumerate(tri) if t&(1<<i)) for i in range(len(E))]
    def kill(D):return sumset(occ[b.bit_length()-1] for b in bits(D))
    conflict=[kill(t) for t in tri]
    @lru_cache(maxsize=200000)
    def rank(Z):
        if not Z:return 0
        i=(Z&-Z).bit_length()-1
        return max(rank(Z-(1<<i)),1+rank(Z&~conflict[i]))
    full=(1<<len(tri))-1
    p=rank(full)
    @lru_cache(None)
    def forced(Y):
        D=mask(Y)
        return (D.bit_count()-Y.bit_count()+2*rank(full&~kill(D)),int(D==0)*Y.bit_count())
    @lru_cache(maxsize=40000)
    def augmented(Y,Z):
        if not Y:return rank(Z)
        v=Y&-Y
        answer=augmented(Y^v,Z)
        for i,b in enumerate(rbits):
            if v&b and b&Y==b:
                answer=max(answer,1+augmented(Y^b,Z&~occ[i]))
        return answer
    @lru_cache(None)
    def oldcost():return cover(tuple(tri))
    samples=range(3,N) if n<8 else [N-1]+[rand.randrange(N) for j in range(12)]
    for z in samples:
        if not mask(z):continue
        k=augmented(z,full)
        g=z.bit_count()
        if g<=2*(k-p)+1:continue
        vals=[forced(Y) for Y in sub(z)]
        alpha=max(w[1] for w in vals)
        vc=g-alpha
        if vc<=2*(k-p):continue
        D=g+min(w[0] for w in vals)
        stats['Dtested']+=1
        if D<=2*k:continue
        stats['Dfail']+=1
        if stats['Dfail']<=3:print('Dfail',n,edges,z,k,p,vc,oldcost(),D,flush=True)
        if oldcost()+vc<=2*k:continue
        stats['Qfail']+=1
        if stats['Qfail']<=8:print('Qfail',n,edges,z,k,p,vc,oldcost(),D,flush=True)
    forced.cache_clear();rank.cache_clear();augmented.cache_clear();oldcost.cache_clear()
if __name__=='__main__':
    n=int(sys.argv[1]);trials=int(sys.argv[2]) if len(sys.argv)>2 else 0;seed=int(sys.argv[3]) if len(sys.argv)>3 else 8111
    rand=random.Random(seed); s=Counter(); t=time.time()
    for it,(r,E) in enumerate(graphs(n,trials,seed)):
        run(r,E,rand,s)
        if it%500==499:print(it+1,dict(s),round(time.time()-t,1),flush=True)
    print('done',dict(s),time.time()-t)
