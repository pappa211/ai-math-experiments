from itertools import combinations
import networkx as nx

def eta(G, bound):
    E = [1<<i | 1<<j for i,j in G.edges()]
    prev = {():0}
    r=0
    for t in range(1,bound+1):
        new = {}
        pivots = {}
        for p in prev:
            used=sum(E[i] for i in p)
            for i in range(p[-1]+1 if p else 0,len(E)):
                if E[i]&used: continue
                e=p+(i,)
                new[e] = len(new)
                x=sum(1<<prev[e[:j]+e[j+1:]] for j in range(len(e)))
                while x and x.bit_length() in pivots:
                    x ^= pivots[x.bit_length()]
                if x: pivots[x.bit_length()]=x
        if len(prev)>len(pivots)+r: return t-1
        r=len(pivots)
        prev=new
    return bound

def test(G):
    tau=len(G)-max(map(len,nx.find_cliques(nx.complement(G))))
    h=eta(G,tau//2+1)
    return tau,h
if __name__=='__main__':
    G=nx.complete_graph(4)
    for i in range(2):
        G.remove_edge(2*i,2*i+1)
        nx.add_path(G,[2*i,4+2*i,5+2*i,2*i+1])
    print(test(G))
    for name in ['petersen_graph','heawood_graph','frucht_graph','dodecahedral_graph','moebius_kantor_graph']:
        G=getattr(nx,name)()
        if len(G)>16: continue
        print(name,test(G))
