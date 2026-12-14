"""Search for failure eta(IF) >= tau in finite triangle systems, over F_2."""
import sys,random
sys.path.insert(0,'proof/GraphCritic')
from subgraph import *
def eta(A,target,limit=650000):
    n=len(A); V=(1<<n)-1
    Fs=[[] for i in range(target+1)]
    def visit(U,cs,f,i):
        if len(Fs[i])>=limit:raise OverflowError
        Fs[i].append(f)
        if i>=target:return
        while U:
            b=U&-U; U^=b
            Z=A[b.bit_length()-1]
            if any((x&Z).bit_count()>1 for x in cs):continue
            Y=[x for x in cs if not x&Z]
            visit(U,Y+[sum(x for x in cs if x&Z)|b],f|b,i+1)
    visit(V,[],0,0)
    r=0
    for i in range(1,target+1):
        rows={x:j for j,x in enumerate(Fs[i-1])}
        basis={}
        for f in Fs[i]:
            u={rows[f^b] for b in bits(f)}
            while u:
                j=max(u)
                if j not in basis:
                    basis[j]=u;break
                u^=basis[j]
        b=len(rows)-len(basis)-r
        if b:return i-1,b,list(map(len,Fs))
        r=len(basis)
    return target,0,list(map(len,Fs))
def family(tri):
    S=sorted({e for f in tri for e in combinations(sorted(f),2)})
    D={e:1<<i for i,e in enumerate(S)}
    T=[sum(D[e] for e in combinations(sorted(f),2)) for f in tri]
    A=[sum(1<<j for j,u in enumerate(T) if t&u and i!=j) for i,t in enumerate(T)]
    U=(1<<len(T))-1
    G={1<<i:sum(1<<j for j,f in enumerate(T) if f>>i&1) for i in range(len(S))}
    @lru_cache(None)
    def tau(V):
        if not V:return 0
        t=T[(V&-V).bit_length()-1]
        return 1+min(tau(V&~G[e]) for e in bits(t))
    return A,tau(U),all(tau(U^b)<tau(U) for b in bits(U))
def lf(g):
    T=[set(e) for e in g.edges]
    A=[sum(1<<j for j,u in enumerate(T) if t&u and i!=j) for i,t in enumerate(T)]
    t=len(g)-max(map(len,nx.find_cliques(nx.complement(g))))
    return t,eta(A,t)
def atlas():
    c=Counter()
    for g in nx.graph_atlas_g():
        if not nx.is_connected(g) if len(g) else True:continue
        if len(g)<3:continue
        try:t,R=lf(g)
        except OverflowError:continue
        if t>R[0]:print('LF',t,R,g.name,list(g.edges),flush=True);break
        c[t]+=1
    print(c)
def original():
    c=Counter()
    for g in nx.graph_atlas_g():
        if not g.size() or not all(set(g[x])&set(g[y]) for x,y in g.edges):continue
        z=Sub(g,False)
        try:R=eta(z.A,z.t,23000)
        except OverflowError:continue
        if z.t>R[0]: print('IF',z.t,R,g.name,z.edges,flush=True);break
        c[z.t]+=1
    print(c)
def trial(n=7,N=5000):
    random.seed(18283)
    c=Counter()
    for i in range(N):
        U=list(combinations(range(n),3))
        F=random.sample(U,random.randint(6,min(len(U),17)))
        if i%2:
            A,t,_=family(F)
            for j in reversed(range(len(F))):
                Z=F[:j]+F[j+1:]
                if family(Z)[1]==t:F=Z
        A,t,crit=family(F)
        try:R=eta(A,t,14000)
        except OverflowError:continue
        if R[0]<t:print('TRI',t,crit,R,F,flush=True);break
        c[t]+=1
    print(c)
if __name__=='__main__':
    if sys.argv[1]=='atlas':atlas()
    elif sys.argv[1]=='original':original()
    elif sys.argv[1]=='trial':trial(*map(int,sys.argv[2:]))
    else:
        for g in (nx.complete_graph(4),nx.complete_graph(5),nx.complete_graph(6),nx.petersen_graph(),nx.complete_bipartite_graph(4,4),nx.complete_graph(7)):
            print(g,lf(g),flush=True)
