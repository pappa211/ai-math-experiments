"""Highest reduced homology for the residual packing function, F2.
Exploratory tests only.
"""
import itertools, sys, time, random, networkx as nx
from collections import Counter
from functools import lru_cache
from B.pairs import bits,sumset
def hom(F):
    if not F:return []
    n=max(t.bit_count() for t in F)
    layers=[[] for i in range(n+1)]
    for t in F:layers[t.bit_count()].append(t)
    old=0;h=[]
    for i in range(1,n+1):
        ids={x:1<<i for i,x in enumerate(layers[i-1])}
        basis={}
        for f in layers[i]:
            v=sum(ids[f^b] for b in bits(f))
            while v:
                x=v.bit_length()
                if x not in basis:
                    basis[x]=v;break
                v^=basis[x]
        if len(layers[i-1])-old-len(basis):h.append(i-2)
        old=len(basis)
    if len(layers[n])-old:h.append(n-1)
    return h
def trial(rows,cap=12,mode=0,tf=False,testall=True):
    All=(1<<len(rows))-1
    E=sumset(rows)
    incident={b:sum(1<<i for i,t in enumerate(rows) if t&b) for b in bits(E)}
    adj={1<<i:sumset(incident[b] for b in bits(t)) for i,t in enumerate(rows)}
    s=1
    while True:
        new=sumset(adj[t] for t in bits(s))
        if new==s:break
        s=new
    if s!=All:return
    @lru_cache(None)
    def p(Y):
        if not Y:return 0
        b=Y&-Y
        return max(1+p(Y&~adj[b]),p(Y^b))
    @lru_cache(None)
    def c(Y):
        if not Y:return 0
        b=Y&-Y;t=rows[b.bit_length()-1]
        return 1+min(c(Y&~incident[a]) for a in bits(t))
    k=p(All);cost=c(All)
    seen=set(); cases=0
    def test(A):
        nonlocal cases
        X=tuple(sorted(incident[b] for b in bits(A)))
        if X in seen:return
        seen.add(X)
        if 2*k-cost>=len(X):return
        cases+=1
        M=1<<len(X)
        kill=[0]*M;val=[0]*M;val[0]=2*k
        for i in range(1,M):
            b=i&-i
            kill[i]=kill[i^b]|X[b.bit_length()-1]
            val[i]=max(i.bit_count()+2*p(All&~kill[i]),max(val[i^r] for r in bits(i)))
        for t in range(2*k+1,val[-1]+1):
            sub=[i for i,z in enumerate(val) if z<t]
            if max(i.bit_count() for i in sub)<t-cost:continue
            h=hom(sub)
            if h and max(h)>=t-cost-1:
                return k,cost,t,h,X,sub,A
    def grow(Y,A):
        if Y.bit_count()+A.bit_count()<=2*k-cost:return
        if (A and (testall or not Y)) and (out:=test(A)):return out
        if A.bit_count()>=cap:return
        while Y:
            b=Y&-Y;Y-=b
            rest=Y&~sumset(rows[r.bit_length()-1] for r in bits(incident[b])) if mode==0 else Y
            if mode==2 and any(t&(A|b)==t for t in rows):continue
            if out:=grow(rest,A|b):return out
    res=grow(E,0)
    if res:return res
    return cases
def graphcase(g,cap,mode,testall=True):
    E=[tuple(sorted(e)) for e in g.edges]
    if len(E)>35:return
    ids={e:1<<i for i,e in enumerate(E)}
    rows=[]
    for c in nx.enumerate_all_cliques(g):
        if len(c)>3:break
        if len(c)==3:rows.append(sum(ids[e] for e in itertools.combinations(sorted(c),2)))
    if not rows or len(rows)>32 or len(E)>16:return
    val=trial(rows,cap=cap,mode=mode,testall=testall)
    if isinstance(val,tuple):
        k,c,t,h,X,F,A=val
        print('FAIL',k,c,t,h,X,F,'A',[e for e,b in ids.items() if b&A],'G',E,flush=True)
        return -1
    return val
def graphs(n,num,seed,noK):
    gen=random.Random(seed)
    if n<=7:
        for g in nx.graph_atlas_g():
            if len(g)<=2 or len(g)>n:continue
            if noK and nx.approximation.max_clique(g) and any(len(c)>=4 for c in nx.find_cliques(g)):continue
            yield g
    else:
        for _ in range(num):
            g=nx.Graph()
            g.add_nodes_from(range(n))
            es=list(itertools.combinations(g.nodes,2));gen.shuffle(es)
            p=gen.uniform(.27,.92)
            for u,v in es:
                if gen.random()>=p:continue
                if noK and g.subgraph(set(g[u])&set(g[v])).number_of_edges()>0:continue
                g.add_edge(u,v)
            yield g
def main(n,num,seed,noK,cap,mode=0,testall=1):
    cnt=Counter();tic=time.monotonic()
    for i,g in enumerate(graphs(n,num,seed,noK)):
        v=graphcase(g,cap,mode,testall)
        if v==-1:
            cnt['bad']+=1
            if cnt['bad']>=5:break
        if v!=None:
            cnt['graphs']+=1
            cnt['tested']+=max(0,v)
        if i%100==99:print(i+1,cnt,round(time.monotonic()-tic,2),flush=True)
    print('done',cnt,round(time.monotonic()-tic,2))
if __name__=='__main__':main(*map(int,sys.argv[1:]))
