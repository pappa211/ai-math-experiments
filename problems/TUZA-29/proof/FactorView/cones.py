import networkx as nx
def cone(g):
    n=len(g); m=1<<n
    neighbors=[sum(1<<w for w in g[v]) for v in range(n)]
    N=[0]*m;alpha=[0]*m
    for s in range(1,m):
        i=s&-s; a=s-i; t=neighbors[i.bit_length()-1]
        N[s]=N[a]|t
        alpha[s]=max(alpha[a],1+alpha[a&~t])
    d=0; pos=0
    for b in range(1,m):
        x=b; best=win=0
        while x:
            f=x.bit_count()-(N[x]&~b).bit_count()
            if f>best:best=f;win=x
            if f==best:win|=x
            x=(x-1)&b
        d+=best-alpha[win];pos+=best>alpha[win]
    return d,pos
for g in nx.graph_atlas_g():
    if not len(g) or not nx.is_connected(g) or any(nx.triangles(g).values()):continue
    d,k=cone(g)
    print(len(g),d,k,list(g.edges))
