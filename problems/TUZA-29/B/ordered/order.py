import sys
from itertools import combinations,permutations
from functools import lru_cache
import networkx as nx
sys.path.insert(0,'proof/GraphCritic')
from atlas import atlas_data

def greedy(g,order):
    R=nx.Graph()
    F=[]
    for v in order:
        P=R.subgraph(g[v])
        M=nx.max_weight_matching(P,maxcardinality=True)
        F.extend((v,i,j) for i,j in M)
        R.remove_edges_from(M)
        R.add_edges_from((v,j) for j in g[v] if R.has_node(j));R.add_node(v)
    return F

def exact(g,target):
    V=sum(1<<i for i in g)
    edges=[tuple(sorted(p)) for p in g.edges]
    N={v:sum(1<<j for j in g[v]) for v in g}
    M=[(1<<i)+(1<<j) for i,j in edges]
    @lru_cache(None)
    def full(S):return sum(1<<i for i,a in enumerate(M) if (a&S)==a)
    @lru_cache(None)
    def options(E):
        if not E:return (0,)
        b=E&-E;z=M[b.bit_length()-1]
        ans=[e|b for e in options(E&full(V^z))]
        if E!=b:
            for m in options(E^b):
                if any((1<<i)&m and z&p for i,p in enumerate(M)):ans.append(m)
        return tuple(sorted(ans,key=lambda a:-a.bit_count()))
    @lru_cache(None)
    def solve(S,U,t):
        if t<=0:return ()
        if (full(S).bit_count()-(U&full(S)).bit_count())<t or sum(min(j,len(g)-1)//2 for j in range(S.bit_count()))<t:return None
        for v in sorted([v for v in g if S>>v&1],key=lambda j: (S&N[j]).bit_count(),reverse=True):
            T=S^(1<<v)
            for m in options(full(N[v]&T)&~U):
                r=solve(T,(U|m)&full(T),t-m.bit_count())
                if r!=None:return ((v,tuple(e for i,e in enumerate(edges) if m>>i&1)),)+r
        return None
    return solve(V,0,target)

if __name__=='__main__':
    from collections import Counter
    counts=Counter()
    for g in nx.graph_atlas_g():
        if list(nx.isolates(g)):continue
        a=atlas_data(g)
        if a is None:continue
        T,S,A,V,tau,fs=a
        t=exact(g,tau+1)
        counts[len(g),bool(t)]+=1
        if t==None:
            r=exact(g,tau)
            print('tight?',g.name,tau,r,list(g.edges),flush=True)
    print(counts)
