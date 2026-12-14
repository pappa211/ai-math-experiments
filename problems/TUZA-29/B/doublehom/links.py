"""Search for a lower-connectivity link inside the complex."""
import networkx as nx,sys
from .test import eta,graphs,Counter,time
from pathlib import Path
from B.pairs import bits
def link(G,M,mode=0,limit=80000):
    E=list(M)+[e for e in G.edges if e not in M];n=len(G)
    target=n-max(map(len,nx.find_cliques(nx.complement(G))))
    target-=len(M)
    if target<=1:return target,target,0,[]
    layers=[[] for _ in range(target+1)]
    link=list(range(n))
    parity=[0]*n
    def forest(U,i,f):
        if i>=0 and len(layers[i])>limit:raise OverflowError
        if i>=0:layers[i].append(f)
        if i==target:return
        while U:
            b=U&-U;U-=b
            if i<0 and b!=1<<(len(M)+i):return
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
    forest((1<<len(E))-1,-len(M),0)
    r=0
    for i in range(1,target+1):
        rows={x:j for j,x in enumerate(layers[i-1])}
        basis={}
        for f in layers[i]:
            u={rows[f^b] for b in bits(f>>len(M)<<len(M))}
            while u:
                j=max(u)
                if j not in basis:
                    basis[j]=u;break
                u^=basis[j]
        h=len(rows)-len(basis)-r
        if h:return target,i-1,h,list(map(len,layers))
        r=len(basis)
    return target,target,0,list(map(len,layers))

from itertools import combinations
from random import Random
def main(n,total,seed,maxm):
    c=Counter();r=Random(seed);start=time.monotonic()
    for it,g in enumerate(graphs(n,total,seed)):
        if any(nx.triangles(g).values()):continue
        E=list(g.edges)
        for k in range(1,min(maxm,len(g)-2)+1):
            tests=list(combinations(E,k)) if n<=7 else list({tuple(sorted(r.sample(E,k))) for _ in range(5)})
            for M in tests:
                try:t,e,h,F=link(g,M,limit=20000)
                except OverflowError:c['cap']+=1;continue
                if h and e<t:
                    if c['fail']<10:print('FAIL',n,t,e,h,F,M,list(g.edges),flush=True)
                    c['fail']+=1
                    if c['fail']>=20:return
                c[k]+=1
        if it%100==99:print(it+1,c,round(time.monotonic()-start,1),flush=True)
    print('done',c)
if __name__=='__main__':main(*map(int,sys.argv[1:]))
