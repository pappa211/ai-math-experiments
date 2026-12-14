from collections import Counter
import sys
sys.path.insert(0,'proof/GraphCritic')
from atlas import atlas_data
import networkx as nx
from itertools import combinations, permutations
from functools import lru_cache
def stats(g):
    V=sum(1<<i for i in g)
    E=[tuple(sorted(p)) for p in g.edges]
    N={v:sum(1<<j for j in g[v]) for v in g}
    M=[(1<<i)+(1<<j) for i,j in E]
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
    def solve(S,O,U):
        if len(O)<=2:return 0
        v=O[0]
        T=S^(1<<v)
        return max(m.bit_count()+solve(T,O[1:],(U|m)&full(T)) for m in options(full(N[v]&T)&~U))
    return Counter(solve(V,o,0) for o in permutations(range(len(g))))
if __name__=='__main__':
    hist=Counter()
    for g in nx.graph_atlas_g():
        if list(nx.isolates(g)):continue
        a=atlas_data(g)
        if a is None:continue
        T,S,A,V,tau,fs=a
        D=stats(g)
        z=sum((i-tau)*j for i,j in D.items())/sum(D.values())
        hist[len(g),min(D)-tau]+=1
        if z<=0 or min(D)<tau: print(g.name,tau,D,z,list(g.edges),flush=True)
    print(hist)
