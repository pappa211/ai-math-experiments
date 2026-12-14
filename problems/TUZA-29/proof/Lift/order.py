import networkx as nx
from itertools import combinations, permutations, product
from functools import lru_cache
from random import sample, seed
def incidence(seq):
    return [sum(1<<j for j,t in enumerate(seq) if e in t) for e in set().union(*seq)]
def cover(T,t):
    if len(T)<=t:return True
    I=incidence(T)
    @lru_cache(None)
    def f(U,b):
        if U.bit_count()<=b:return True
        if b==0:return False
        lis=sorted((x&U for x in I if x&U),key=int.bit_count,reverse=True)
        if sum(x.bit_count() for x in lis[:b])<U.bit_count():return False
        so=0
        for x in lis:
            if so&x==x:continue
            so|=x
            if so==U:break
        best=U&~(so^x)
        j=1<<(best.bit_length()-1)
        return any(f(U&~y,b-1) for y in lis if j&y)
    return f((1<<len(T))-1,t)
def packing(T):
    I=incidence(T)
    A=[sum(1<<j for j,t in enumerate(T) if not set(t)&set(u)) for u in T]
    @lru_cache(None)
    def m(U):
        if not U:return 0
        j=U.bit_length()-1
        return max(1+m(U&A[j]),m(U^(1<<j)))
    return m((1<<len(T))-1)
def test(G,times):
    T=[tuple(combinations(v,2)) for v in combinations(sorted(G),3) if all(G.has_edge(*e) for e in combinations(v,2))]
    nu=packing(T)
    n=len(G)
    if len(T)<=2*nu:return
    for i in range(times):
        perm=sample(range(n),n)
        P=[sorted(map(lambda v:perm[v],(u[0][0],u[0][1],u[1][1]))) for u in T]
        R=[((a,b,0),(b,c,0),(a,c,1)) for a,b,c in P]
        if not cover(R,2*nu):
            print('witness',nu,P,flush=True)
            return True
if __name__=='__main__':
 seed(5253)
 for G in nx.graph_atlas_g():
    if len(G)<4:continue
    if test(G,100):break
 else:print('atlas done',flush=True)
 for n in range(8,12):
    print('n=',n,flush=True)
    for i in range(2000):
        from random import uniform
        G=nx.gnp_random_graph(n,uniform(.4,.95))
        if test(G,10):exit()
