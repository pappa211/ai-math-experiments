from join import *
from itertools import combinations
def check(G,maxcap=12):
    edges=list(G.edges())
    if len(edges)>maxcap:return
    vtx=list(G)
    k=vc(edges)
    bases=[set(S) for S in nx.find_cliques(nx.complement(G)) if len(S)==len(G)-k]
    hits=[set(S) for S in nx.find_cliques(nx.complement(G)) if all(set(S)&I for I in bases)]
    hits=[W for S in hits for mask in range(1,1<<len(S)) if (W:={i for j,i in enumerate(S) if mask&(1<<j)}) and all(W&I for I in bases) and all(any(W&I=={a} for I in bases) for a in W)]
    U=1<<len(edges)
    Good=[(s,{i for i,t in Counter(a for b,e in enumerate(edges) if s&(1<<b) for a in e).items() if t>1}) for s in range(U) if cycles([e for i,e in enumerate(edges) if s&(1<<i)])]
    for d in range(1,min(k+2,len(G)+1)):
        for T in combinations(vtx,d):
            if not any(set(T)<=S for S in hits):continue
            eta=next((i+1 for i,j in betti([s for s,V in Good if not V.intersection(T)])),100)
            if eta<k-max(0,d-2):yield k,eta,list(G.edges()),T
if __name__=='__main__':
    bad=Counter()
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G) or any(nx.triangles(G).values()):continue
        for k,e,edges,T in check(G):
            if bad[len(T)]<4:print(k,e,edges,T,flush=True)
            bad[len(T)]+=1
    print(bad)
