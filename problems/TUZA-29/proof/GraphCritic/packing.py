from atlas import *
from check_witness import cvrs
from collections import Counter
def pack(g):
    d=atlas_data(g)
    if not d: return
    T,S,A,V,tau,fs=d
    @lru_cache(None)
    def nu(U):
        if not U: return 0
        b=U&-U
        return max(nu(U^b),1+nu((U^b)&~A[b.bit_length()-1]))
    def opt(U,P):
        if not U: yield P; return
        b=U&-U
        if nu(U^b)==nu(U): yield from opt(U^b,P)
        W=(U^b)&~A[b.bit_length()-1]
        if nu(W)+1==nu(U): yield from opt(W,P|b)
    def extension(U,seen,k):
        if not k: return True
        while U.bit_count()>=k:
            b=U&-U
            U^=b
            i=b.bit_length()-1
            Tch=[c for c in seen if c&A[i]]
            if any((c&A[i]).bit_count()>1 for c in Tch): continue
            if extension(U&~A[i],[sum(Tch)]+[c for c in seen if not c&A[i]],k-1): return True
        return False
    nu0=nu(V)
    vals=set()
    for P in opt(V,0):
        k=tau-nu0
        while k>=0:
            if extension(V^P,[1<<i for i in range(len(A)) if P>>i&1],k+1): break
            k-=1
        vals.add(k+1-(tau-nu0))
    return tau,nu0,min(vals),max(vals)
if __name__=='__main__':
    N=Counter()
    for g in nx.graph_atlas_g():
        if list(nx.isolates(g)): continue
        d=pack(g)
        if d:
            N[d[2:]]+=1
            if d[2]<1: print(g.name,d)
    print(N)
