from eta import *
def hom(A,target,p=3,limit=250000,mode=0):
    n=len(A); V=(1<<n)-1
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
                if (m&Z and n&Z) or (not mode and ((m|n)&Z).bit_count()>1):ok=False;break
                if m&Z:n,m=m,n
                L|=m;R|=n
            if ok:visit(U,Y+[(L,R)],f|b,i+1)
    visit(V,[],0,0)
    r=0; h=[]
    for i in range(1,target+1):
        rows={x:j for j,x in enumerate(Fs[i-1])}
        basis={}
        for f in Fs[i]:
            u={rows[f^b]:(1-2*(j%2))%p for j,b in enumerate(bits(f))}
            while u:
                j=max(u)
                if j not in basis:
                    k=pow(u[j],-1,p)
                    basis[j]={v:(w*k)%p for v,w in u.items()};break
                k=u[j]
                for v,w in basis[j].items():
                    x=(u.get(v,0)-k*w)%p
                    if x:u[v]=x
                    elif v in u:del u[v]
        b=len(rows)-len(basis)-r
        h.append(b)
        r=len(basis)
    return h,list(map(len,Fs))
if __name__=='__main__':
    for p in (3,2,101):
        for n in range(4,7):
            g=nx.complete_graph(n)
            z=Sub(g,False)
            G=nx.line_graph(g);V=list(G)
            A=[sum(1<<V.index(w) for w in G[v]) for v in V]
            for m in (0,1):
                print(p,n,m,'LF',hom(A,n-1,p,mode=m),'IF',hom(z.A,z.t,p,mode=m),flush=True)
