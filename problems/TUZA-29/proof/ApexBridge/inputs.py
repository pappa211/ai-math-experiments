import networkx as nx
from random import Random
from sys import argv
def mask(E):
    return sum(1<<(max(a,b)*(max(a,b)-1)//2+min(a,b)) for a,b in E)
def emit(G):
    if len(G):print(len(G),mask(G.edges()))
if len(argv)==1:
    for G in nx.graph_atlas_g():emit(G)
else:
    r=Random(int(argv[1]))
    for _ in range(int(argv[2])):
        n=r.choice([8,9,9,10,10,11])
        p=r.uniform(.15,.77)
        G=nx.gnp_random_graph(n,p,seed=r)
        if G.number_of_edges()<=29:emit(G)
