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

    for a,S,F in L:
        R=V&~union(D[e] for e in bits(F))
        if 2*nu(R)+F.bit_count()<=2*k:continue
        for flag,c in [('one',F.bit_count()==1),('all',F.bit_count()==k),('any',True)]:
            if not c:continue
            if not stat[flag]:print(flag,[e for e in E if ID[e] in D],[t[T[i]] for i in bits(a)], [E[e.bit_length()-1] for e in bits(F)], [t[T[i]] for i in bits(next(gen(R)))],flush=True)
            stat[flag]+=1
    if L and len(L)<=lim and all(F for a,S,F in L) and all(2*nu(V&~union(D[e] for e in bits(F)))+F.bit_count()>2*k for a,S,F in L):
        if not stat['every']:print('every',[e for e in E if ID[e] in D], k, flush=True)
        stat['every']+=1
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
