from fractions import Fraction
from itertools import combinations
import networkx as nx
def rect(t,config=None):
    m=2*t+1
    b=t+1
    R=m
    H=m+1
    g=nx.Graph()
    g.add_nodes_from((i,j) for i in range(m+1) for j in range(m+2))
    g.add_edges_from([((x,y),((2*y-x)%m,y)) for x in range(m) for y in range(m) if x!=y])
    g.add_edges_from([((x,y),(x,(2*x-y-2)%m)) for x in range(m) for y in range(m) if y!=(x-1)%m])
    g.add_edges_from([((x,(x-1)%m),(x,R)) for x in range(m)])
    g.add_edges_from([((x,x),(R,x)) for x in range(m)])
    pairs=[((4*i-2)%m,4*i%m) for i in range(1,t+1)]
    for j,i in pairs:
        g.remove_edge((i,i),(i,j))
        g.add_edge((R,i),(R,j))
        g.add_edge((i,i),(i,H))
        g.add_edge((i,j),(i,H))
    g.add_edge((R,0),(R,H))
    g.add_edge((R,R),(R,H))
    assert nx.is_forest(g) and max(map(lambda v:g.degree(v),g))<=2
    Cpairs=[((j+b)%m,(i+b)%m) for j,i in pairs]
    Spath=[j for j,i in pairs]+[0]
    if config: Cpairs,Spath=config(Cpairs,Spath)
    Cpath=[b]+[x for pair in Cpairs for x in pair]
    Ce=[(Cpath[2*i],Cpath[2*i+1]) for i in range(t)]
    Se=list(zip(Spath,Spath[1:]))
    E=Ce+Se
    if len(set(tuple(sorted(p)) for p in E))<len(E): return
    g.add_edges_from([((i,R),(j,R)) for i,j in Ce])
    g.add_edges_from([((i,H),(j,H)) for i,j in Se])
    assert nx.is_forest(g) and max(map(lambda v:g.degree(v),g))<=2
    g.remove_edges_from([((i,((i+j)*b)%m),(j,((i+j)*b)%m)) for i,j in E])
    return g,Ce,Se

def endpoints(g):
    L=[]
    for c in nx.connected_components(g):
        pair=[v for v in c if g.degree(v)<2]
        L.append(pair)
    return L
def mark(L):
    g=nx.Graph()
    def run(R,S):
        if not R: return list(S)
        for x,y in R[0]:
            u=x
            v=-1-y
            if g.degree[u]>=2 or g.degree[v]>=2 or nx.has_path(g,u,v): continue
            g.add_edge(u,v)
            r=run(R[1:],S+[(x,y)])
            g.remove_edge(u,v)
            if r:return r
    for l in L:
        for x,y in l:g.add_nodes_from([x,-1-y])
    return run(L,[])
if __name__=='__main__':
    for t in range(1,20):
        d=rect(t)
        if not d: print('skip',t); continue
        g,Ce,Se=d
        L=endpoints(g)
        P=mark(L)
        print(t,P or 'FAIL',flush=True)
        if t<5: print('  ',Ce,Se,L)
