from join import *
def characteristics():
    es=[(0,1),(0,5),(1,2),(1,6),(1,10),(2,3),(3,5),(4,9),(4,5),(5,6),(6,8),(7,10),(9,10)]
    G=nx.Graph();G.add_edges_from(es)
    maxI=[set(S) for S in nx.find_cliques(nx.complement(G)) if len(S)==len(G)-vc(es)]
    N={0,3,9}
    print('vc',vc(es),'maxI',maxI)
    good=[]
    for f in range(1<<len(es)):
        z=[e for j,e in enumerate(es) if f>>j&1]
        if cycles(z):good.append((f,{x for x,d in Counter(u for e in z for u in e).items() if d==2}))
    for t in [set(T) for k in range(4) for T in combinations(sorted(N),k)]:
        print(t,betti([s for s,Q in good if not Q&t]))
    for a in sorted(N):
        print(a,len([I for I in maxI if N&I=={a}]))
    print('one-terminal',betti([s for s,Q in good]+[s|(1<<(len(es)+a)) for s,Q in good for a in N-Q]))
if __name__=='__main__':characteristics()
