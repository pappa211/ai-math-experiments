"""Exploratory diagnostic of a prescribed incidence pattern."""
from itertools import combinations
from functools import lru_cache
import sys
def test(n,ii,ii2,ii3):
    V=list(range(2+10*n))
    x,D=0,1
    y=lambda i:2+i%n
    a=lambda i:2+n+i%n
    c=lambda i:2+2*n+i%n
    r=lambda i:2+3*n+i%n
    e=lambda i:2+4*n+i%n
    u=lambda i:2+5*n+i%n
    v=lambda i:2+6*n+i%n
    P={}
    T={}
    def tri(S):
        if len(set(S))!=3:raise Exception(S)
        return frozenset(tuple(sorted(s)) for s in combinations(S,2))
    def add(tag,i,X,Y,Z,W):
        P[tag+str(i)]=tri([X,Y,Z])
        T[tag+str(i)+'p']=tri([X,Y,W])
    for i in range(n):
        add('I',i,x,y(i),a(i),D)
        add('K',i,y(i),y(i+1),c(i),D)
        add('H',i,r(i),a(i+1),a(i),c(i+1))
        if i in ii:add('L',i,r(i),u(i),x,c(i+1))
        if i in ii2:
            add('W',i,e(i),y(i+2),a(i),D)
            add('M',i,r(i),v(i),e(i),c(i+1))
        if i in ii3:add('N',i,r(i),u(i),y(i),c(i+1))
    E=set.union(*map(set,list(P.values())+list(T.values())))
    assert sum(len(X) for X in P.values())==len(set.union(*map(set,P.values())))
    assert not any((set(U)-set(P[t[:-1]])) & set.union(*map(set,P.values())) for t,U in T.items())
    F=set.union(*map(set,P.values()))
    E.update(tuple(sorted([c(i),a(i)])) for i in range(n))
    L={tri(S):S for S in combinations(V,3) if tri(S)<=E}
    for U,V1 in L.items():
        if len(U&F)==0:print("aug",V1);return
    import networkx as nx
    Z=nx.Graph()
    Z.add_nodes_from(L)
    Z.add_edges_from((u,v) for u,v in combinations(L,2) if not u&v)
    R,m=nx.max_weight_clique(Z,weight=None)
    print(len(L),len(P),m,flush=True)
    if m>len(P):
        N={x:"x",D:"D"}
        names=dict(zip([y,a,c,r,e,u,v],"yacrwuv"))
        for f,tag in names.items():
            for t in range(n):N[f(t)]=tag+str(t)
        print('remove',[t for t,V1 in P.items() if V1 not in R],flush=True)
        print('insert',['-'.join(N[u] for u in L[U]) for U in R if U not in P.values()],flush=True)
if __name__=='__main__':
    for n in (5,):
        for i0,i1,i2 in (([0],[0],[]),(range(n),range(n),[]),(range(n),[],[]),([],range(n),[]),([],[],[]),([],[],[0])):
            test(n,i0,i1,i2)
