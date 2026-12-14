from itertools import combinations, permutations
from functools import lru_cache
from math import comb
import sys
n,k=map(int,sys.argv[1:3])
V=range(n)
E=list(combinations(V,2))
T=list(combinations(V,3))
idx={t:1<<i for i,t in enumerate(T)}
def bit(t):return idx[tuple(sorted(t))]
def bits(A):
    while A:
        yield A&-A
        A&=A-1
U=(1<<len(T))-1
def show(A):return ' '.join(''.join(map(str,T[i.bit_length()-1])) for i in bits(A))
p={e:sum(1<<i for i,t in enumerate(T) if set(e)<=set(t)) for e in E}
N={1<<i:sum((p[e] for e in combinations(t,2)), -2*(1<<i)) for i,t in enumerate(T)}
B={1<<i:[p[e] for e in combinations(t,2)] for i,t in enumerate(T)}
def packs(S,r):
    if r==0:
        yield 0
        return
    while S:
        j=S&-S
        S^=j
        for A in packs(S&~N[j],r-1):yield A|j
def shadow(A):
    x=0
    for i in bits(A):x|=N[i]
    return x
def orbits():
    seen=set()
    for M in packs(U,k):
        if M in seen:continue
        support=sorted(set().union(*(T[i.bit_length()-1] for i in bits(M))))
        if support!=list(range(len(support))):continue
        L=[T[i.bit_length()-1] for i in bits(M)]
        for pi in permutations(support):seen.add(sum(bit([pi[x] for x in t]) for t in L))
        yield M
def blocks(r):
    for v in V:
        for leaves in combinations(set(V)-{v},2*r+1):
            yield sum(bit((v,x,y)) for x,y in combinations(leaves,2))
    if r==2:
        for S in combinations(V,5):
            for a,b in combinations(combinations(S,3),2):
                if len(set(a)&set(b))==1:yield sum(bit(t) for t in combinations(S,3) if t not in (a,b))
def known(R,r,prev=-1):
    if r==0:return True
    # only nondecreasing block IDs
    for bb,NN,rr in blocks_:
        if bb<=prev or rr>r or bb&~R: continue
        if known(R&~NN,r-rr,bb):return True
    return False
blocks_=[(bb,shadow(bb),r) for r in range(1,k+1) for bb in blocks(r)]
@lru_cache(None)
def tau(A):
    if not A:return 0
    return 1+min(tau(A&~b) for b in B[A&-A])
def reduce(A):
    for i in bits(A):
        if tau(A^i)>=2*k:A^=i
    return A
def good(A):
    return not known(A,k)
def solve(M):
    global nodes
    nodes=0;hits=[0]
    amt=2*k-1
    S=shadow(M)
    covers=set()
    def collect(z,l,R):
        if not l or not R:
            if not M&R:covers.add(R)
            return
        if (R&M).bit_count()>l:return
        for j in range(z,len(E)-l+1):
            b=p[E[j]]
            if R&b: collect(j+1,l-1,R&~b)
    collect(0,amt,S)
    covers=sorted(covers,key=int.bit_count)
    print('start',show(M),len(covers),len(blocks_),flush=True)
    def go(F,A,C):
        global nodes
        nodes+=1
        if nodes%100000==0: print(nodes,len(C),flush=True)
        b=999
        for W in C:
            c=W&A
            a=c.bit_count()
            if not a:return
            if a<b:
                b=a;H=c
                if a==1:break
        if b==999:
            hits[0]+=1
            if good(F):
                X=reduce(F)
                print('FOUND',tau(X),k,show(X),nodes,flush=True)
                sys.exit(0)
            return
        while H:
            i=H&-H
            H^=i
            A^=i
            D=A
            for K in packs(F&~N[i],k-1): D&=shadow(K)|N[i]
            go(F|i,D,[W for W in C if not W&i])
    go(M,S&~M,covers)
    print('done',nodes,hits,flush=True)
for M in orbits():solve(M)
