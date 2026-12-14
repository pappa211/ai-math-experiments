from fuzz import solve
from check_witness import *
from collections import Counter
import random
def fixed(G,C):
    T=[set(combinations(sorted(c),2)) for c in nx.enumerate_all_cliques(G) if len(c)==3]
    S={tuple(sorted(e)):sum((1<<i) for i,t in enumerate(T) if tuple(sorted(e)) in t) for e in G.edges}
    V=2**len(T)-1
    A=[sum(1<<j for j in range(len(T)) if i!=j and T[i]&T[j]) for i in range(len(T))]
    def cheap(U,k):
        if not U: return True
        W=U
        while W and k>0:
            t=T[(W&-W).bit_length()-1]
            for e in t: W &= ~S[e]
            k-=1
        return not W
    @lru_cache(None)
    def less(U,k):
        if not U: return True
        if not k: return False
        if not cheap(U,k): return False
        t=T[(U&-U).bit_length()-1]
        return any(less(U&~S[e],k-1) for e in sorted(t,key=lambda e:-(U&S[e]).bit_count()))
    return T,A,less(V,len(C)-1)
def square(n,p):
    G=nx.Graph()
    C=set()
    # at each H edge uv of base graph append pendant triangle using unique fresh edge
    # connect fresh vertices to create all conflicts possible in H
    m=n
    for i in range(n):
        for j in range(i):
            G.add_edge(j,i)
            if (i<n//2)==(j<n//2): C.add((j,i))
    for i,j in list(G.edges):
        if (i,j) in C or random.random()>p: continue
        if random.random()<.5: i,j=j,i
        G.add_edge(i,m)
        G.add_edge(j,m)
        C.add((j,m))
        m+=1
    for i in range(n,m):
        for j in range(i):
            if G.has_edge(i,j): continue
            if any(tuple(sorted((w,i))) in C or tuple(sorted((w,j))) in C for w in set(G[i])&set(G[j])) and j<n: continue
            if all(tuple(sorted((w,i))) in C or tuple(sorted((w,j))) in C for w in set(G[i])&set(G[j])):
                G.add_edge(i,j)
    return G,C
if __name__=='__main__':
    N=Counter()
    for i in range(1500):
        n=random.choice([4,5,6,7])
        G,C=square(n,random.uniform(.2,1))
        T,A,less=fixed(G,C)
        try: v=solve(T,A,C)
        except Exception: continue
        N[less,v]+=1
        if not less and v<2:
            print(G,list(G.edges),C,v,flush=True)
            break
        if i%100==0: print(i,N,flush=True)
    print(N)
