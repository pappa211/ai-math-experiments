from itertools import combinations,combinations_with_replacement
from collections import Counter
from functools import cache
import random,sys,time,json
def bits(z):
    while z:b=z&-z;yield b;z-=b
def union(A):
    z=0
    for b in A:z|=b
    return z
def study(n,G,stat,lim=200,randompairs=250):
    E=sorted(G)
    ID={e:1<<i for i,e in enumerate(E)}
    def mask(A):return sum(ID.get(e,0) for e in combinations(A,2))
    t={t:A for A in combinations(range(n),3) if (t:=mask(A)).bit_count()==3}
    if len(t)<2:return
    T={1<<i:r for i,r in enumerate(t)}
    P={r:i for i,r in T.items()}
    V=sum(T)
    D=Counter()
    for i,r in T.items():
        for e in bits(r):D[e]|=i
    N={i:union(D[e] for e in bits(r)) for i,r in T.items()}
    Z=1
    while (B:=union(N[i] for i in bits(Z)))!=Z:Z=B
    if Z!=V:return
    @cache
    def nu(A):
        if not A:return 0
        i=next(bits(A))
        return max(1+nu(A&~N[i]),nu(A-i))
    def gen(A):
        if not A:yield 0;return
        i=next(bits(A))
        if 1+nu(A&~N[i])==nu(A):
            for X in gen(A&~N[i]):yield X+i
        if nu(A-i)==nu(A):yield from gen(A-i)
    @cache
    def tau(A):
        if not A:return 0
        i=next(bits(A))
        return 1+min(tau(A&~D[e]) for e in bits(T[i]))
    k=nu(V)
    if k<2:return
    L=[]
    for a in gen(V):
        S=sum(T[i] for i in bits(a))
        F=union(x for r in t if (x:=r&S).bit_count()==1)
        L.append((a,S,F))
        if len(L)>lim:break
    stat['tested']+=1
    best=(10**6,None)
    bestmin=(10**6,10**6)
    failures=set()
    for (a,U,X),(b,W,Y) in combinations_with_replacement(L,2):
        F=X|Y;C=U&W
        
        R=V&~union(D[e] for e in bits(F))
        s=F.bit_count()+tau(R)-2*k
        rc=C&~F
        @cache
        def price(z):
            if not z:return 0
            r=T[next(bits(z))]&rc
            return 1+min(price(z&~D[e]) for e in bits(r))
        tprice=F.bit_count()+price(R)-2*k if (C|F).bit_count()>2*k else 0
        price.cache_clear()
        def show(z):return [E[e.bit_length()-1] for e in bits(z)]
        def rows(a):return [t[T[i]] for i in bits(a)]
        da=all(ti&F for ti in [T[i] for i in bits(a)])
        sq=all(ti&F for ti in [T[i] for i in bits(b)])
        joint=a&b==0
        def dag():
            Z=a|b
            while Z:
                i=next((i for i in bits(Z) if (N[i]&Z).bit_count()==2),None)
                if not i:return False
                Z&=~N[i]
            return joint
        def witness():return dict(E=[e for e in E if ID[e] in D],P=rows(a),Q=rows(b),F=show(F),k=k,s=s,remaining=rows(R))
        best=min(best,(s,0))
        bestmin=min(bestmin,(C.bit_count(),s))
        if tprice>0:
            for lab,c in [('common',True),('common_alone',a==b),('common_dag',dag())]:
                if c:
                    if not stat[lab]:print(lab,tprice,witness(),flush=True)
                    failures.add(lab)
        if s>0:
            for lab,c in [('any',True),('alone',a==b),('disjoint',joint),('dag',dag()),('both',da and sq)]:
                if c:
                    if not stat[lab]:print(lab,witness(),flush=True)
                    failures.add(lab)
    if best[0]>0 and len(L)<=lim:print('every',best, E,flush=True);raise AssertionError
    for lab in failures:stat[lab]+=1
    if bestmin[1]>0 and len(L)<=lim:
        if not stat['everymin']:print('everymin',bestmin,E,flush=True)
        stat['everymin']+=1
def main():
    n=int(sys.argv[1]);s=int(sys.argv[2])
    rng=random.Random(1252)
    stat=Counter()
    for i in range(s):
        g=[set() for _ in range(n)];X=list(combinations(range(n),2));rng.shuffle(X);E=set()
        for a,b in X[:rng.randrange(len(X)//2,len(X)+1)]:
            Y=g[a]&g[b]
            if not any(Y&g[c] for c in Y):
                g[a].add(b);g[b].add(a);E.add((a,b))
        study(n,E,stat,42)
        if i%1000==0:print(i,stat,flush=True)
    print(stat)
if __name__=='__main__':main()
