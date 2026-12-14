from rectmarks import *
for t in range(1,70):
    g,Ce,Se=rect(t)
    L=endpoints(g)
    args=(-1,2,-2,0,0) if t==1 or t%4 in [2,3] else (1,-2,2,1,0)
    M=P(t,*args)
    n=2*t+2
    assert len(L)==n and valid(M) and all(len(set(M)&set(c))==1 for c in L)
    assert max(d for _,d in g.degree())<=2 and nx.is_forest(g)
    assert {tuple(sorted((x,y))) for ((x,i),(y,j)) in g.edges if x!=y}==set(combinations(range(n),2))
    assert {tuple(sorted((i,j))) for ((x,i),(y,j)) in g.edges if i!=j}==set(combinations(range(n+1),2))
    assert len(g.edges)==n*n
print('checked k=4,6,...,140')
