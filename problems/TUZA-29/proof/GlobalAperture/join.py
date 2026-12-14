"""F2 homology diagnostics for the residual dummy complex at one distinguished apex x.
TUZA-29. Omit cases with >12 active colors to stay small.
"""
from itertools import combinations
from collections import Counter
from functools import lru_cache
import sys, random, networkx as nx
from flags import bits,pair,pairs
def sub(X):
    Z=X
    while True:
        yield Z
        if not Z:return
        Z=(Z-1)&X
def betti(Fs):
    Fs=sorted(Fs,key=int.bit_count)
    if not Fs:return []
    m=Fs[-1].bit_count()
    mu=[0]*(m+1);rk=[0]*(m+2)
    idx=Counter();mp={}
    for f in Fs:
        k=f.bit_count();mp[f]=1<<mu[k];mu[k]+=1
    if any(t>15000 for t in mu): raise OverflowError
    bases={}
    for f in Fs:
        k=f.bit_count()
        if not k:continue
        col=sum(mp[f^x] for x in bits(f))
        while col:
            j=(k,col.bit_length())
            if j not in bases:bases[j]=col;rk[k]+=1;break
            col^=bases[j]
    return [(k-1,v) for k in range(m+1) if (v:=mu[k]-rk[k]-rk[k+1])]
def cycles(S):
    # S is a tuple of physical edges.
    d=Counter();cols={};H={}
    for a,b in S:
        d[a]+=1;d[b]+=1
        if d[a]>2 or d[b]>2:return False
        H.setdefault(a,[]).append(b);H.setdefault(b,[]).append(a)
    for a in H:
        if a in cols:continue
        cols[a]=0
        q=[a]
        for w in q:
            for b in H[w]:
                if b not in cols:cols[b]=1-cols[w];q.append(b)
                elif cols[b]==cols[w]:return False
    return True
def shrink(S):
    V={i for p in S for i in p}
    mp={v:k for k,v in enumerate(sorted(V))}
    return tuple(sorted(tuple(sorted((mp[a],mp[b]))) for a,b in S))
@lru_cache(maxsize=25000)
def eta_M(S):
    N=1<<len(S)
    fs=[s for s in range(N) if cycles([S[i] for i in range(len(S)) if s&(1<<i)])]
    return next((i+1 for i,n in betti(fs)),1000)
def vc(S):
    if not S:return 0
    return 1+min(vc([z for z in S if x not in z]) for x in S[0])
def check(n,E,T,x,stats,want=0):
    X={e for e in E if x in e}
    A=sorted(e for e in E if x not in e and all(tuple(sorted([x,v])) in X for v in e))
    k=len(A)
    if not 3<=k<=12:return
    N=(1<<k)-1
    @lru_cache(maxsize=5000)
    def tau(U):
        if not U:return 0
        return 1+min(tau(tuple(t for t in U if not t&a)) for a in bits(U[0]))
    q=tau(T)-1
    @lru_cache(maxsize=5000)
    def nu(U):
        if not U:return 0
        return max(nu(U[1:]),1+nu(tuple(t for t in U if not t&U[0])))
    old=tuple(t for t in T if not any(t&pair(*e) for e in X))
    if q<0:return
    D={}
    H={}
    for S in sub(N):
        H[S]=[A[i] for i in range(k) if S>>i&1]
        miss=sum(pair(*e) for e in H[S])
        rem=tuple(t for t in old if not t&miss)
        D[S]=S.bit_count()+2*nu(rem)<=q
        if not D[S]:
            D[S]=any(D[S|j] for j in bits(N^S))
    if not D[0]:return
    for R in sub(N):
        if R.bit_count()<3 or not D[N^R]:continue
        Fs=[S for S in sub(R) if D[S|N^R]]
        if any(not any(not S&j and not D[S|j|N^R] for S in Fs) for j in bits(R)):continue
        stats['D']+=1
        if not (bz:=betti(Fs)):continue
        h=max(i for i,t in bz)+1
        v=vc(H[R])
        if h<v:continue
        stats['vcfail']+=1
        m=eta_M(shrink(H[R]))
        if h<m:
            if want and stats['vcfail']<=3:print('vcfails',n,sorted(E),x,H[R],q,bz,v,m,flush=True)
            continue
        return (n,sorted(E),x,H[R],q,bz,v,m)
def graph(G,stats,want):
    n=len(G);E={tuple(sorted(e)) for e in G.edges()}
    T=tuple(pairs(t) for t in combinations(range(n),3) if all(e in E for e in combinations(t,2)))
    for x in G:
        if r:=check(n,E,T,x,stats,want):return r
if __name__=='__main__':
    random.seed(2513);stats=Counter()
    mode=sys.argv[1] if len(sys.argv)>1 else 'tf'
    if len(sys.argv)<4:graphs=nx.graph_atlas_g()
    else:graphs=(nx.gnp_random_graph(int(sys.argv[2]),random.uniform(.3,.7)) for _ in range(int(sys.argv[3])))
    for G in graphs:
        if len(G)<4:continue
        if mode=='tf':
            for Q in [z for z in nx.enumerate_all_cliques(G) if len(z)==4]:
                if all(G.has_edge(*k) for k in combinations(Q,2)):
                    if len(sys.argv)<4:break
                    G.remove_edge(*random.sample(Q,2))
            else:Q=[]
            if Q:continue
        stats['graphs']+=1
        if r:=graph(G,stats,True):
            stats['bad']+=1
            if stats['bad']<=5:print('FAIL',r,flush=True)
    print(stats)
