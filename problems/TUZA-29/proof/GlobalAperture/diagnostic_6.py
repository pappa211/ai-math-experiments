"""Historical diagnostic only. No certified output."""
from enhanced import *
c=Counter()
for G in nx.graph_atlas_g():
    if len(G)<2 or not nx.is_connected(G) or G.number_of_edges()>12:continue
    H=tuple(sorted(tuple(sorted(e)) for e in G.edges()))
    m=eta_M(H)
    v=vc(H)
    if m<v: print(H,m,v,flush=True)
    c[(len(G),v,m)]+=1
print(c)
