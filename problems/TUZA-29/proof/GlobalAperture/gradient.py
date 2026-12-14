from flags import *
def badflags(n,G,B,mode):
    V=range(n)
    T=[pairs(t) for t in combinations(V,3) if G&pairs(t)==pairs(t)]
    @lru_cache(maxsize=5000)
    def pack(K):
        return max((2+pack(K-t) for t in T if t&K==t),default=0)
    @lru_cache(maxsize=5000)
    def tau(H):
        t=next((t for t in T if H&t==t),None)
        return 0 if not t else 1+min(tau(H-i) for i in bits(t))
    q=tau(G)
    def test(x,v,w):
        W={i for i in V if i!=x and pair(i,x)&G}
        X=sum(pair(i,x) for i in W)
        R=G-X-pair(v,w)
        if pack(R)>=q:return True
        L=[(i,j,pair(i,j)) for i,j in combinations(W,2) if pair(i,j)&R]
        y=list(V)
        def walk(i,k,H):
            if k+pack(H)>=q:return True
            if i==len(L) or k+len(L)-i+pack(H)<q:return False
            u,z,e=L[i];a,b=y[u],y[z]
            if min(a,b)!=-1 and a!=z and (u!=v or a==u) and (z!=v or b==z):
                y[u]=y[z]=-1;y[a]=b;y[b]=a
                if walk(i+1,k+1,H-e):return True
                y[u]=a;y[z]=b;y[a]=u;y[b]=z
            return walk(i+1,k,H)
        return walk(0,0,R)
    for x,w in {(x,w) for x,v,w in B}:
        U=[v for v in range(n) if v!=x and v!=w and G&pair(x,v) and G&pair(w,v)]
        if any(test(x,v,w) for v in U):continue
        def gradient(A,todo,k):
            if not todo:return tau(A)<=k
            if k<=0:return False
            v=todo[0]
            return any(gradient(A-p,todo[1:],k-1) for p in [pair(x,v),pair(w,v)])
        if not gradient(G,U,q):
            return (x,w,U,q,pack(G))
    tau.cache_clear();pack.cache_clear()
def trial(A,mode=None):
    n=len(A)
    if n<3:return
    W=list(A)
    T=[pairs(t) for t in combinations(W,3) if all(A.has_edge(i,j) for i,j in combinations(t,2))]
    if not T:return
    tset=set(T);base=0
    for t in T:base|=t
    if mode=='connected':
        s=tset.pop()
        while tset:
            h=next((t for t in tset if t&s),None)
            if not h:return
            s|=h;tset.remove(h)
    B=[(x,v,w) for v in W for x in A[v] for w in A[v] if x!=w and not A.has_edge(x,w)]
    if not B:return
    # Keep all unsupported edges. They do not affect triangle incidence, but unsupported xw isn't a genuine absence.
    G=sum(pair(a,b) for a,b in A.edges())
    r=badflags(n,G,B,mode)
    if r:return n,G,[(a,b) for a,b in combinations(W,2) if pair(a,b)&base],r
if __name__=='__main__':
    import random
    random.seed(1215)
    nbad=0
    if len(sys.argv)==1:graphs=nx.graph_atlas_g()
    else:graphs=(nx.gnp_random_graph(int(sys.argv[1]),random.uniform(0.35,0.85)) for _ in range(int(sys.argv[2])))
    for g in graphs:
        r=trial(g,'any')
        if r:
            nbad+=1
            if nbad<12:print(r,flush=True)
    print('bad',nbad)
