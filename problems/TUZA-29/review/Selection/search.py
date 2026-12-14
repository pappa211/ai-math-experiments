"""Search unlabeled candidate covers C up to n=7 with the graph atlas."""
from itertools import combinations
import networkx as nx
import subprocess,sys

n = int(sys.argv[1])
m = int(sys.argv[2]) if len(sys.argv)>2 else 0
edges = list(combinations(range(n),2))
cap = n*(n-1)//2 - (n*n)//4
cs = []
for g in nx.graph_atlas_g():
    if len(g)!=n or g.number_of_edges()>cap: continue
    if m and g.number_of_edges()!=m: continue
    c=sum(1<<i for i,e in enumerate(edges) if g.has_edge(*e))
    cs.append(c)
cs.sort(key=lambda c:(c.bit_count(),c))
for k in sorted(set(c.bit_count() for c in cs)):
    subset = [c for c in cs if c.bit_count()==k]
    payload = ''.join(f'{c}\n' for c in subset)
    print('atlas n',n,'k',k,'count',len(subset),flush=True)
    subprocess.run(['review/Selection/search',str(n),str(k)],input=payload,text=True,check=True)
