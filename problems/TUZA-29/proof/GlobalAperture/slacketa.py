from join import *
from itertools import combinations
def test(G,maxcap=13):
    edges=list(G.edges())
    if len(edges)>maxcap:return
    k=vc(edges)
    eta=eta_M(shrink(edges))
    if eta<=k:return k,eta,edges
if __name__=='__main__':
    found=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G) or any(nx.triangles(G).values()):continue
        if r:=test(G):print(r,flush=True);found+=1
    print(found)
