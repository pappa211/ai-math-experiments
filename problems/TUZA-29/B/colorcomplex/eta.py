import sys,random
sys.path.insert(0,'proof/GraphCritic')
from relax import *
def eta(q,D):
    if len(D)==1<<q:return 99
    Fs=[[] for i in range(q+1)]
    for x in D:Fs[x.bit_count()].append(x)
    b=0
    for i in range(1,(q+1)//2+1):
        if len(Fs[i-1])==0:break
        N={x:j for j,x in enumerate(Fs[i-1])}
        basis={}
        for f in Fs[i]:
            x=sum(1<<N[f^b1] for b1 in bits(f))
            while x:
                y=x&-x
                if y in basis:x^=basis[y]
                else:basis[y]=x;break
        if len(Fs[i-1])-b-len(basis)>0:return i-1
        b=len(basis)
    return (q+1)//2
def test(G,checkall=True):
    z=G
    @lru_cache(None)
    def feasible(S,V):
        if not S: return True
        b=min(bits(S),key=lambda b:(V&z.S[b]).bit_count())
        for mask in bits(z.S[b]&V):
            i=mask.bit_length()-1
            if not z.T[i]&(S^b) and feasible(S^b,V&~(mask|z.A[i])):return True
        return False
    def testC(C):
        labels=list(bits(C));t=len(labels)
        D=[0]
        for i,b in enumerate(labels):
            for j in range(len(D)):
                f=D[j]|(1<<i)
                S=sum(labels[x.bit_length()-1] for x in bits(f))
                if feasible(S,z.V):D.append(f)
        e=eta(t,D)
        if 2*e<t:
            return z.show(C),e,[tuple(j for j in range(t) if f>>j&1) for f in D if all(f|1<<j not in D for j in range(t) if not f>>j&1)]
    for C in z.mincovers():
        r=testC(C)
        if r:return r
        if not checkall:return
def atlas():
    for g in nx.graph_atlas_g():
        if list(nx.isolates(g)) or not g.size() or not all(set(g[x])&set(g[y]) for x,y in g.edges):continue
        z=Relax(g,False)
        r=test(z)
        if r:print('FAIL',g.name,z.t,z.edges,r,flush=True)
def randomcheck(N=1000,n=9):
    random.seed(414234)
    for i in range(N):
        g=nx.fast_gnp_random_graph(n,random.uniform(0.42,0.9),seed=i)
        z=Relax(g,False)
        if i%100==0:print(i,flush=True)
        if 4<=z.t<=11:
            r=test(z,False)
            if r:print('FAIL',z.t,z.edges,r,flush=True);break
if __name__=='__main__':
    atlas()
    if len(sys.argv)>1:randomcheck(int(sys.argv[1]),int(sys.argv[2]))
