def assemble(L,M,N,j,h,delta,epsilon):
    # from each end of L, attach to M/N via T,U and V,W
    def path(ch,l):
        p = [ch+str(i) for i in range(1,2*l+1)]
        return p,list(zip(p,p[1:]))
    p,pe=path("p",L)
    q,qe=path("q",M)
    r,re=path("r",N)
    E=pe+qe+re
    for a,b,v,u,m,d in [(p,q,'T','V',j,delta),(p[::-1],r,'U','W',h,epsilon)]:
        E += [(v,w) for w in [a[0],a[2*m-1],b[0]]]
        E += [(u,w) for w in [b[0],b[-1],a[2*m-1+d]]]
    return p+q+r+list("TUVW"),E

def get_opt(nodes,edges):
    adj=[0]*len(nodes)
    for a,b in edges:
        i,j=nodes.index(a),nodes.index(b)
        adj[i]|=1<<j
        adj[j]|=1<<i
    from functools import cache
    @cache
    def maxis(h):
        if not h:return [0]
        bit=h&-h
        i=bit.bit_length()-1
        aa=maxis(h^bit)
        bb=[x|bit for x in maxis((h^bit)&~adj[i])]
        if aa[0].bit_count()==bb[0].bit_count():return aa+bb
        if aa[0].bit_count()>bb[0].bit_count():return aa
        return bb
    n=len(nodes)
    xs=maxis((1<<n)-1)
    k=xs[0].bit_count()
    c=4*k
    b=0
    def inds(z):
        while z:
            bit=z&-z
            yield bit.bit_length()-1
            z-=bit
    ws={}
    for u in xs:
        w=[(adj[i]&u).bit_count() if not (u>>i)&1 else 3 for i in range(n)]
        ws[u]=[sum(1<<i for i in range(n) if w[i]==j) for j in [1,2,3]]
    for i,u in enumerate(xs):
        x,y,z=ws[u]
        for v in xs[:i+1]:
            t=(x&v).bit_count()+2*(y&v).bit_count()+3*(z&v).bit_count()
            if t>c:continue
            s=(z&v).bit_count()+(ws[v][2]&u).bit_count()
            if t<c or (t==c and s>b): 
                c,b,win=t,s,(u,v)
    return (k,c,b),tuple([nodes[i] for i in inds(z)] for z in win)
if __name__=='__main__':
    import itertools
    for L,M,N in [(5,2,2),(6,2,2),(7,2,2),(6,3,3)]:
        j,h=2,2
        for d,e in itertools.product([-1,1],repeat=2):
            if j+h>=L:continue
            nodes,edges=assemble(L,M,N,j,h,d,e)
            opt,win=get_opt(nodes,edges)
            target=(L+M+N,2*(L+M+N)-3,0)
            print((L,M,N,d,e),opt,'OK' if opt==target else win)

