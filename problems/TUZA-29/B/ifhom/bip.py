from eta import *
def bh(A,target,limit=100000):
    V=(1<<len(A))-1
    Fs=[[] for i in range(target+1)]
    def visit(U,cs,f,i):
        if len(Fs[i])>=limit:raise OverflowError
        Fs[i].append(f)
        if i>=target:return
        while U:
            b=U&-U; U^=b
            Z=A[b.bit_length()-1]
            L,R=b,0
            Y=[]
            ok=True
            for m,n in cs:
                if not (m|n)&Z:Y.append((m,n));continue
                if m&Z and n&Z:ok=False;break
                if m&Z:n,m=m,n
                L|=m;R|=n
            if ok:visit(U,Y+[(L,R)],f|b,i+1)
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
def check(G):
    c=Counter(); missed=0
    for g in G:
        if not g.size() or not all(set(g[x])&set(g[y]) for x,y in g.edges):continue
        z=Sub(g,False)
        if z.t<3:continue
        try:R=bh(z.A,z.t,45000)
        except OverflowError:missed+=1;continue
        if z.t>R[0]:
            print('IB',z.t,R,g.name,z.edges,z.T,flush=True);break
        c[z.t]+=1
    print(c,missed)
def rand(n,N):
    random.seed(73)
    for i in range(N):
        g=nx.fast_gnp_random_graph(n,random.uniform(.45,.85),seed=i)
        g.remove_edges_from([e for e in g.edges if not set(g[e[0]])&set(g[e[1]])])
        if sum(nx.triangles(g).values())>57: continue
        yield g
if __name__=='__main__':
    if len(sys.argv)>1:check(rand(*map(int,sys.argv[1:])))
    else:check(nx.graph_atlas_g())
