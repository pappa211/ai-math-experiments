from ext2 import *
def trapped(g,u,v):
    n=len(g)
    U=(1<<n)-1
    adj=[sum(1<<x for x in g[y]) for y in range(n)]
    @lru_cache(None)
    def vc(W):
        if not W: return 0
        b=W&-W
        d=adj[b.bit_length()-1]&W
        return min(1+vc(W^b),d.bit_count()+vc((W^b)^d))
    k=vc(U)
    if vc(U^(1<<u))<k or vc(U^(1<<v))<k: return False
    if vc(U^(1<<u)^(1<<v))==k:return False
    for s,t in [(u,v),(v,u)]:
        W=U^(1<<s)
        for x in g[t]:
            if vc(W&~(adj[t]^(1<<x)))==k: return False
    return True
if __name__=='__main__':
    E=[(0, 2), (0, 8), (0, 1), (1, 7), (1, 10), (2, 6), (2, 10), (2, 4), (3, 6), (3, 8), (3, 4), (4, 7), (4, 9), (5, 7), (5, 8), (8, 9)]
    g=nx.Graph(E+[(11,i) for i in [9,3,1,2]])
    print(trapped(g,5,11))
    random.seed(741)
    for i in range(50000):
        n=random.choice([9,10,11,12,13,14,15,16])
        g=nx.empty_graph(n)
        E=list(combinations(range(n),2))
        random.shuffle(E)
        for x,y in E:
            if random.random()<.4 and not (set(g[x])&set(g[y])): g.add_edge(x,y)
        if min(dict(g.degree()).values())<2: continue
        for u,v in nx.non_edges(g):
            if set(g[u])&set(g[v]): continue
            if trapped(g,u,v):
                print('trapped',g,list(g.edges),u,v); exit()
