from join import *
import sys
def mcheck(g,cap=150000):
    n=len(g)
    k=n-max(map(len,nx.find_cliques(nx.complement(g))))
    edges=list(g.edges())
    fs=[]
    def rec(S,F,i=0):
        if len(fs)>cap:raise OverflowError
        fs.append(F)
        if 2*F.bit_count()>=k+2:return
        for j in range(i,len(edges)):
            u,v=edges[j]
            if not (1<<u|1<<v)&S:rec(S|1<<u|1<<v,F|1<<j,j+1)
    try:rec(0,0);bs=betti(fs)
    except OverflowError:return ('?',)
    eta=next((i+1 for i,v in bs),1000)
    return 2*eta-k,eta,k,bs
if __name__=='__main__':
    from lower import inputs
    for g in inputs():
        print(len(g),g.size(),mcheck(g),flush=True)
    c=Counter()
    for g in nx.graph_atlas_g():
        if len(g)<2 or any(nx.triangles(g).values()):continue
        m=mcheck(g)
        if m[0]<0:print('bad',m,list(g.edges()),flush=True)
        c[m[0]]+=1
    print(c)
