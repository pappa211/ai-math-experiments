from light import *
def valid(g,induced=False):
    d=atlas_data(g)
    if d is None:return
    z=Sub(g,False)
    overlays=[]
    paths=[]
    for P in z.LF(z.M):
        if any((P&t).bit_count()>=2 for t in z.T):continue
        H=nx.Graph(z.show(P))
        comps=list(nx.connected_components(H))
        if induced and any(len(g.subgraph(V).edges)>len(V)-1 for V in comps):continue
        paths.append(P)
    def goPath(P):
        if any(P&~Q==0 for Q in overlays):return True
        L=nx.Graph(z.show(P))
        C=[sum(1<<i for i,(x,y) in enumerate(z.edges) if x in W and y in W and P>>i&1) for W in nx.connected_components(L)]
        T,S,A,V=z.T,z.S,z.A,z.V
        def go(U,k,comp):
            if not k:return True
            while U.bit_count()>=k:
                b=U&-U;U^=b;i=b.bit_length()-1
                if any((cl&B[i]).bit_count()>1 for cl in comp):continue
                newcomp=tuple(cl for cl in comp if not cl&B[i])+(sum(cl for cl in comp if cl&B[i])|b,)
                if go(U,k-1,newcomp):return True
            return False
        B=[A[i]|sum(1<<(len(T)+j) for j,c in enumerate(C) if c&t) for i,t in enumerate(T)]
        ok=go(V,z.t,tuple(1<<(len(T)+j) for j in range(len(C))))
        if ok:overlays.append(P)
        return ok
    for P in sorted(paths,key=int.bit_count,reverse=True):
        if not goPath(P):
            for b in bits(P):
                if not goPath(P^b):P^=b
            print('FAIL',g.name,z.t,z.edges,z.show(P),flush=True)
            return 'fail'
    return 'ok'
def lower(g,induced):
    d=atlas_data(g)
    if d is None:return
    z=Sub(g,False); n=len(g)
    f=[0]*(1<<n)
    for P in z.LF(z.M):
        if any((P&t).bit_count()>=2 for t in z.T):continue
        if induced and P.bit_count()>1:
            H=nx.Graph(z.show(P))
            if any(len(g.subgraph(W).edges)>len(W)-1 for W in nx.connected_components(H)):continue
        W=0
        for e in z.show(P):W|=(1<<e[0])|(1<<e[1])
        f[W]=max(f[W],P.bit_count())
    price=[0]*(1<<n)
    for A in range(1<<n):
        E=sum(1<<i for i,(x,y) in enumerate(z.edges) if A>>x&1 and A>>y&1)
        V=z.V
        for b in bits(E):V&=~z.S[b]
        price[A]=E.bit_count()+z.tau(V)-z.t
        for b in bits(A):
            f[A]=max(f[A],f[A^b]);price[A]=min(price[A],price[A^b]+1)
        if price[A]>f[A]:
            print('FAIL',g.name,z.t,z.edges,[x for x in g if A>>x&1],f[A],price[A],flush=True)
            return 'fail'
    return 'ok'
if __name__=='__main__':
    fun=valid if sys.argv[1]=='v' else lower
    print(Counter(fun(g,int(sys.argv[2])) for g in nx.graph_atlas_g() if not list(nx.isolates(g))))
