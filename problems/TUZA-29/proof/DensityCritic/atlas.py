import networkx as nx
import itertools
e=list((i,j) for j in range(1,7) for i in range(j))
for g in nx.graph_atlas_g():
 if len(g)==7:print(sum(1<<i for i,x in enumerate(e) if g.has_edge(*x)))
