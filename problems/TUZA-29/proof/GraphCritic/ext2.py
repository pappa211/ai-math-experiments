from extension import *
import random
def test(g):
    n=len(g)
    U=(1<<n)-1
    @lru_cache(None)
    def vc(W):
        for x,y in g.edges:
            if W>>x&1 and W>>y&1:
                return 1+min(vc(W^(1<<x)),vc(W^(1<<y)))
        return 0
    k=vc(U)
    if any(vc(U^(1<<v))==k for v in g):return
    for v in g:
        if g.degree(v)<2: continue
        for s in nx.find_cliques(nx.complement(g.subgraph([x for x in g if x!=v and x not in g[v]]))):
            if not s: continue
            if vc(U^(1<<v)^sum(1<<x for x in s))>=k-len(s):
                if vc(U^sum(1<<x for x in s))==k-len(s): return v,s
if __name__=='__main__':
    random.seed(741)
    for i in range(10000):
        n=random.choice([7,8,9,10,11,12])
        g=nx.empty_graph(n)
        E=list(combinations(range(n),2))
        random.shuffle(E)
        for x,y in E:
            if random.random()<.4 and not (set(g[x])&set(g[y])): g.add_edge(x,y)
        if min(dict(g.degree()).values())<1: continue
        r=test(g)
        if r:
            print('found',g,list(g.edges),r);break
