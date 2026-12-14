from atlas import *
from collections import Counter
import random
class Limit(Exception): pass
def side(g):
    T=[set(combinations(sorted(c),2)) for c in nx.enumerate_all_cliques(g) if len(c)==3]
    S={tuple(sorted(e)):sum((1<<i) for i,t in enumerate(T) if tuple(sorted(e)) in t) for e in g.edges}
    V=2**len(T)-1
    A=[sum(1<<j for j in range(len(T)) if i!=j and T[i]&T[j]) for i in range(len(T))]
    if not T: return
    U=0
    W=1
    while U!=W:
        U=W
        for i,a in enumerate(A):
            if U>>i&1: W |= a
    if U!=V: return
    return T,S,A,V
def extend(A,V,P,k,budget):
    global cnt
    def extension(U,seen,k):
        global cnt
        cnt+=1
        if cnt>budget: raise Limit
        if not k: return True
        while U.bit_count()>=k:
            b=U&-U
            U^=b
            i=b.bit_length()-1
            Tch=[c for c in seen if c&A[i]]
            if any((c&A[i]).bit_count()>1 for c in Tch): continue
            if extension(U&~A[i],[sum(Tch)]+[c for c in seen if not c&A[i]],k-1): return True
        return False
    cnt=0
    return extension(V^P,[1<<i for i in range(len(A)) if P>>i&1],k)
def attempt(g,samples=10):
    d=side(g)
    if not d: return 0
    T,S,A,V=d
    if len(T)>50: return 0
    @lru_cache(None)
    def nu(U):
        if not U: return 0
        b=U&-U
        return max(nu(U^b),1+nu((U^b)&~A[b.bit_length()-1]))
    def opt(U,P):
        if not U: return P
        b=1<<random.choice([i for i in range(len(A)) if U>>i&1])
        if nu(U^b)==nu(U):
            W=(U^b)&~A[b.bit_length()-1]
            if nu(W)+1!=nu(U) or random.random()<.5: return opt(U^b,P)
        return opt((U^b)&~A[b.bit_length()-1],P|b)
    @lru_cache(None)
    def tau(U):
        if U==0: return 0
        return 1+min(tau(U&~S[e]) for e in T[(U&-U).bit_length()-1])
    p=nu(V)
    t=tau(V)
    if p>=t: return 0
    tested=0
    for _ in range(samples):
        P=opt(V,0)
        try: ok=extend(A,V,P,t+1-p,2000)
        except Limit: continue
        tested+=1
        if not ok:
            print('FAIL',g,t,p,list(g.edges),[sorted({v for e in T[i] for v in e}) for i in range(len(T)) if P>>i&1],flush=True)
            exit()
    return tested
if __name__=='__main__':
    N=0
    random.seed(441221)
    for attemptno in range(10000):
        n=random.choice([8,9,10,11,12])
        p=random.uniform(.42,min(.92,8/n))
        g=nx.fast_gnp_random_graph(n,p,seed=random.randint(0,2**32-1))
        g.remove_edges_from([(x,y) for x,y in g.edges if not set(g[x])&set(g[y])])
        g.remove_nodes_from(list(nx.isolates(g)))
        if len(g)<=7: continue
        N+=attempt(g)
        if attemptno%200==0: print(attemptno,N,flush=True)
    print('done',N)
