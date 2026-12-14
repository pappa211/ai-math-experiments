"""Exact tests of all rim deletions in small transitive graphs. TUZA-29."""
from functools import lru_cache
from itertools import combinations
from collections import Counter
import sys,time
def bits(z):
    while z:
        b=z&-z
        yield b
        z-=b
def union(xs):
    s=0
    for x in xs:
        s|=x
    return s
def avgen(n,d):
    for a in combinations(range(1,n//2),(d-1)//2):
        S=set(a)|{n-x for x in a}|{n//2}
        if min(tuple(sorted(i*j%n for j in S)) for i in range(1,n) if __import__('math').gcd(i,n)==1)<tuple(sorted(S)):continue
        yield a,{(i,j) for i,j in combinations(range(n),2) if (j-i)%n in S}
def graph(n,E,stats,cap=17,debug=False):
    V=range(n)
    S={j for i,j in E if i==0}
    J=sorted((i,j) for i,j in E if i in S and j in S)
    m,d=len(J),len(S)
    if not m or m>cap:stats['capped']+=1;return
    C=list(E)
    T=[tuple(combinations(t,2)) for t in combinations(V,3) if all(e in E for e in combinations(t,2))]
    D={e:sum(1<<j for j,t in enumerate(T) if e in t) for e in E}
    L={i:sum(1<<j for j,e in enumerate(J) if i in e) for i in S}
    H={1<<i:union(D[e] for e in t) for i,t in enumerate(T)}
    B={1<<i:D[e] for i,e in enumerate(J)}
    if any(not L[i] for i in S):stats['zero']+=1;return
    if len(T)>100:stats['capped']+=1;return
    @lru_cache(220000)
    def pack(Y):
        if not Y:return 0
        best=0
        W=None
        for t in bits(Y):
            N=H[t]&Y
            k=N.bit_count()
            if k<=2 or (k<=4 and all(not N&~H[c] for c in bits(N))):
                return 1+pack(Y^N)
            if k>best:
                best=k;u=t;W=N
        return max(1+pack(Y^W),pack(Y^u))
    @lru_cache(150000)
    def vc(X):
        if not X:return 0
        return 1+min(vc(X&~L[i]) for i in J[(X&-X).bit_length()-1])
    try:
        allT=(1<<len(T))-1
        rem=allT&~union(D[e] for e in E if 0 in e)
        P=pack(allT);P0=pack(rem)
        full=(1<<m)-1
        if debug:print('p,p0,v',P,P0,vc(full),len(T),m,flush=True)
        if vc(full)+2*P0<=2*P:stats['empty']+=1;return
        best=10**9
        seen=set()
        def match(X):
            while X:
                j=X&-X;X-=j
                i,k=J[j.bit_length()-1]
                yield j
                for b in match(X&~(L[i]|L[k])):yield b|j
        def samples():
            yield 'all',full
            for Z in sorted(match(full),key=int.bit_count,reverse=True):yield 'matching',Z
            for Y in range(1<<d):
                Z=full&~union(L[i] for j,i in enumerate(S) if Y>>j&1)
                yield 'inside',Z
            for Z in range(1<<m):yield 'all subsets',Z
        for label,Z in samples():
            if Z in seen:continue
            seen.add(Z)
            need=Z.bit_count()+vc(full^Z)
            if need+2*P0-2*Z.bit_count()>2*P:continue
            p=pack(rem&~union(B[t] for t in bits(Z)))
            val=need+2*p
            if val<best:best=val;bZ=Z
            if val<=2*P:
                stats[label]+=1
                if debug:print('blocked',label,[e for j,e in enumerate(J) if Z>>j&1],p,val,pack.cache_info(),flush=True)
                return
        stats['good']+=1
        return P,P0,best,bZ,m,len(T),pack.cache_info()
    finally:
        pack.cache_clear();vc.cache_clear()
if __name__=='__main__':
    d,m,n,cap=map(int,sys.argv[1:5]);stats=Counter();t=time.monotonic()
    for q in range(m,n+1,2):
        for a,E in avgen(q,d):
            if len(sys.argv)>5:print(q,a,flush=True)
            if r:=graph(q,E,stats,cap,len(sys.argv)>5):
                print('YES',q,d,a,r,flush=True)
                if stats['good']>1:break
        print('done',q,dict(stats),round(time.monotonic()-t,3),flush=True)
        if stats['good']:break
