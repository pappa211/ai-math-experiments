import sys,networkx as nx,random
random.seed(2701)
def show(g):
    n=len(g)
    k=sum(1<<(i*(i-1)//2+j) for i in range(n) for j in range(i) if g.has_edge(i,j))
    print(n,k)
def core(g):
    for a,b in list(g.edges):
        if not (g[a].keys() & g[b].keys()):g.remove_edge(a,b)
    return len(g)>1 and nx.is_connected(g)
if sys.argv[1]=='atlas':
    for g in nx.graph_atlas_g():
        if core(g):show(g)
else:
    n,k=map(int,sys.argv[1:3])
    for i in range(k):
        g=nx.gnp_random_graph(n,random.uniform(.4,.95),seed=i)
        if core(g):show(g)
