"""Explore the even degree-two subgraph complex over F2, diagnostics."""
from collections import Counter
from B.pairs import bits
from itertools import combinations
from functools import lru_cache
import networkx as nx,random,sys,time
def eta(G,mode=0,limit=80000):
    E=list(G.edges);n=len(G)
    target=n-max(map(len,nx.find_cliques(nx.complement(G))))
    layers=[[] for _ in range(target+1)]
    link=list(range(n))
    parity=[0]*n
    def forest(U,i,f):
        if len(layers[i])>limit:raise OverflowError
        layers[i].append(f)
        if i==target:return
        while U:
            b=U&-U;U-=b
            u,v=E[b.bit_length()-1];r,s=link[u],link[v]
            if r<0 or s<0:continue
            if r==v:
                if mode==1 or (mode==0 and not parity[u]):continue
                link[u]=link[v]=-1
                forest(U,i+1,f|b)
                link[u]=v;link[v]=u
            else:
                a,c=parity[u],parity[v]
                link[u]=link[v]=-1
                link[r]=s;link[s]=r;parity[r]=parity[s]=1^a^c
                forest(U,i+1,f|b)
                link[r]=u;link[s]=v;link[u]=r;link[v]=s;parity[r]=parity[u]=a;parity[v]=parity[s]=c
    forest((1<<len(E))-1,0,0)
    r=0
    for i in range(1,target+1):
        rows={x:j for j,x in enumerate(layers[i-1])}
        basis={}
        for f in layers[i]:
            u={rows[f^b] for b in bits(f)}
            while u:
                j=max(u)
                if j not in basis:
                    basis[j]=u;break
                u^=basis[j]
        h=len(rows)-len(basis)-r
        if h:return target,i-1,h,list(map(len,layers))
        r=len(basis)
    return target,target,0,list(map(len,layers))
def graphs(n,tot,seed):
    if n==7:
        yield from (g for g in nx.graph_atlas_g() if len(g)>1 and nx.is_connected(g))
    else:
        r=random.Random(seed)
        for _ in range(tot):
            G=nx.Graph();G.add_nodes_from(range(n))
            E=list(combinations(range(n),2))
            r.shuffle(E)
            p=r.uniform(.24,.9)
            for u,v in E:
                if r.random()<p and not set(G[u])&set(G[v]):G.add_edge(u,v)
            if nx.is_connected(G):yield G
if __name__=='__main__':
    n,total,seed,mode=map(int,sys.argv[1:])
    tab=Counter();t=time.monotonic()
    for i,G in enumerate(graphs(n,total,seed)):
        if i%200==199:print(i,tab,round(time.monotonic()-t,1),flush=True)
        tf=not any(nx.triangles(G).values())
        try:c,e,h,L=eta(G,mode)
        except OverflowError:tab['cap']+=1;continue
        tab['TF' if tf else 'other']+=1
        if c>e:
            key='miss TF' if tf else 'miss other'
            tab[key]+=1
            if tab[key]<=5:print(key,n,c,e,h,L,list(G.edges),flush=True)
            if tf and tab[key]>=3:break
    print('done',tab,round(time.monotonic()-t,1))
