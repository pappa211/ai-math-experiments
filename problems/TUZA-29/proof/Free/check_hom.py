"""Topological connectivity test of triangle matching complexes. F2 exact."""
from itertools import combinations
from functools import cache
import random
import networkx as nx

def bits(x):
    while x:
        y=x&-x
        yield y.bit_length()-1
        x^=y

def eta_lower(graph,mineta):
    if mineta<1:return 0
    if not graph:return 0
    # 'graph' is adjacency of the DISJOINTNESS graph
    faces={0:0}
    prev=0
    for dim in range(1,mineta+1):
        nex={}
        for f in faces:
            allowed=((1<<len(graph))-1)^((1<<f.bit_length())-1)
            for i in bits(f):allowed&=graph[i]
            for j in bits(allowed):nex[f|(1<<j)]=len(nex)
        mat={}
        for e in nex:
            col=sum(1<<faces[e^(1<<j)] for j in bits(e))
            while col:
                row=col.bit_length()
                if row in mat:col^=mat[row]
                else:
                    mat[row]=col
                    break
        if len(faces)>len(mat)+prev:
            return dim-1
        if not nex:return mineta
        prev=len(mat);faces=nex
    return mineta

def evaluate(G,tries):
    edges=[tuple(sorted(e)) for e in G.edges]
    ts=[tuple(sorted(t)) for t in combinations(sorted(G.nodes),3) if all(e in edges for e in combinations(t,2))]
    if not ts:return
    tx=[sum(1<<edges.index(e) for e in combinations(t,2)) for t in ts]
    inc=[sum(1<<i for i,t in enumerate(tx) if t>>j&1) for j in range(len(edges))]
    full=(1<<len(ts))-1
    @cache
    def tau(A):
        if A==0:return 0
        e=tx[next(bits(A))]
        return 1+min(tau(A&~inc[i]) for i in bits(e))
    val=tau(full)
    if val<3:return
    target=(val+1)//2
    def check(A):
        v=[tx[i] for i in bits(A)]
        adj=[sum(1<<j for j,b in enumerate(v) if not b&a) for a in v]
        return eta_lower(adj,target)
    allbad=True
    first=None
    if len(ts)<45:
        if all( tau(full&~(1<<i)) == val-1 for i in bits(full) ):
            tries=1
    for run in range(tries):
        A=full
        order=list(bits(A))
        random.shuffle(order)
        for i in order:
            if tau(A^(1<<i))==val:A^=1<<i
        eta=check(A)
        if eta>=target:
            allbad=False
        elif first is None:
            first=(val,eta,ts,[ts[i] for i in bits(A)],check(full))
    if first is not None:
        return allbad, first

if __name__=="__main__":
    random.seed(8876)
    count=0
    for G in nx.graph_atlas_g():
        result=evaluate(G,4)
        if result:
            count+=1
            if count<3 or result[0]:
                print(result,flush=True)
            if result[0]:
                print('recheck',evaluate(G,100))
                break
    print('bad',count)

