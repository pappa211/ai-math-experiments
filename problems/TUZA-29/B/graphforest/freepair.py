from light import *
def freepair(g,k=1):
    d=atlas_data(g)
    if d is None:return
    T,S,A,V,tau,fs=d
    E=sorted(S)
    masks=[0]*len(T)
    for i,t in enumerate(T):
        for p in t:
            masks[i]|=1<<E.index(p)
    def LF(U,P,one,two):
        while U:
            b=U&-U
            U^=b
            u,v=E[b.bit_length()-1]
            pair=(1<<u)|(1<<v)
            if (two if k==2 else one)&pair: continue
            yield from LF(U,P|b,one^pair,two|(one&pair))
        yield P,one,two
    def bad(q,D):
        for f in fs(q):
            M=0;C=0
            for i in f:
                C|=M&masks[i]
                M|=masks[i]
            D=[d for d in D if d[0]&C]
            if not D:return []
        return D
    D=list(LF((1<<len(E))-1,0,0,0))
    fail=bad(tau+1,D)
    if not fail:return 'all strict'
    z=[]
    for P,one,two in fail:
        for a,b in nx.non_edges(g):
            if (one|two)&((1<<a)|(1<<b)):continue
            for c in g:
                if c in [a,b]:continue
                d=sum(1<<i for i,e in enumerate(E) if c in e and (a in e or b in e))
                z.append((P,d,c,a,b))
    if not z:return 'no pairs'
    for f in fs(tau):
        W=sum(1<<i for i in f)
        M=C=0
        for i in f:
            C|=M&masks[i]
            M|=masks[i]
        comp=[]
        while W:
            X=W&-W
            while True:
                Y=X
                for b in bits(X):
                    X|=W&A[b.bit_length()-1]
                if X==Y:break
            Z=0
            for b in bits(X):Z|=masks[b.bit_length()-1]
            comp.append(Z)
            W^=X
        z=[r for r in z if C&(r[0]|r[1]) or any((y&r[1]).bit_count()>1 for y in comp)]
        if not z:return 'passes'
    P,d,c,a,b=z[0]
    print('FAIL',g.name,tau,E,[e for i,e in enumerate(E) if P>>i&1],(a,b,c),flush=True)
    return 'CE'
if __name__=='__main__':
    print(Counter(freepair(g) for g in nx.graph_atlas_g() if not list(nx.isolates(g))))
