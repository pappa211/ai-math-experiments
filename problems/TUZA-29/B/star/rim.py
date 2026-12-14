"""Test a rank-only sufficient inequality allowing extra rim purchases.
Checks one construction of the left side at a time, using the exact right side.
A subset cap is an inconclusive sample. Run python -m B.star.rim n trials seed."""
from B.star.perimeter import *
def run(n,E,rand,stats,cap=17):
    V=list(range(n));N=1<<n;rbits=[1<<a|1<<b for a,b in E]
    def mask(Y):return sum(1<<i for i,ab in enumerate(rbits) if Y&ab==ab)
    tri=[t for a,b,c in combinations(V,3) if (t:=mask(1<<a|1<<b|1<<c)).bit_count()==3]
    if not tri or len(tri)>41:return
    occ=[sum(1<<j for j,t in enumerate(tri) if t&(1<<i)) for i in range(len(E))]
    def kill(D):return sumset(occ[b.bit_length()-1] for b in bits(D))
    conflict=[kill(t) for t in tri]
    @lru_cache(maxsize=100000)
    def rank(Z):
        if not Z:return 0
        i=(Z&-Z).bit_length()-1
        return max(rank(Z-(1<<i)),1+rank(Z&~conflict[i]))
    full=(1<<len(tri))-1
    p=rank(full)
    @lru_cache(maxsize=20000)
    def vc(J):
        if not J:return 0
        return 1+min(vc(sum(z for z in bits(J) if not b&rbits[z.bit_length()-1])) for b in bits(rbits[(J&-J).bit_length()-1]))
    def best(J,goal):
        # Look for a linear forest F such that |F|+2ν(R−F)≥goal.
        # If none exists, return true optimum.
        order=list(bits(J))
        order.sort(key=lambda e: (occ[e.bit_length()-1].bit_count(),e))
        val=2*p; y=list(V)
        def rec(i,z,w,open):
            nonlocal val
            k=2*rank(z)+w
            if k>val:val=k
            if val>=goal or i==len(order) or k+min(len(order)-i,open-1)<=val:return
            j=order[i].bit_length()-1
            u,v=E[j];a,b=y[u],y[v]
            if a>=0 and b>=0 and a!=v:
                y[u]=y[v]=-1;y[a]=b;y[b]=a
                rec(i+1,z&~occ[j],w+1,open-1)
                y[a]=u;y[b]=v;y[u]=a;y[v]=b
            rec(i+1,z,w,open)
        rec(0,full,0,n)
        return val
    @lru_cache(maxsize=50000)
    def price(Z):return Z.bit_count()+2*rank(full&~kill(Z))
    def sub(J):
        Z=J
        while Z:
            yield Z
            Z=(Z-1)&J
        yield 0
    samples=range(3,N) if n<8 else [N-1]+[rand.randrange(N) for _ in range(13)]
    for S in samples:
        J=mask(S)
        if not J:continue
        c=vc(J)
        b=best(J,2*p+c)
        if b>=2*p+c:continue
        stats['tested']+=1
        if min(price(J),price(0)+c)<=b:continue
        if J.bit_count()>cap:stats['capped']+=1;continue
        for Z in sub(J):
            if price(Z)+vc(J-Z)<=b:break
        else:
            D=min((price(Z)+vc(J-Z),Z) for Z in sub(J))
            C=cover(tuple(tri));stats['bad']+=1
            if stats['bad']<=6:print('bad',n,E,'S',S,'J',J,'p,c,b,D,C',p,c,b,D,C,flush=True)
            if C+c>b:
                stats['strongbad']+=1
                if stats['strongbad']<=6:print('strongbad',n,E,'S',S,'J',J,'p,c,b,D,C',p,c,b,D,C,flush=True)
    rank.cache_clear();price.cache_clear();vc.cache_clear()
if __name__=='__main__':
    n,trials,seed=map(int,sys.argv[1:])
    s=Counter();t=time.monotonic();rand=random.Random(seed)
    for it,(r,E) in enumerate(graphs(n,trials,seed)):
        run(r,E,rand,s)
        if it%500==499:print(it+1,dict(s),round(time.monotonic()-t,1),flush=True)
    print('done',dict(s),round(time.monotonic()-t,1))
