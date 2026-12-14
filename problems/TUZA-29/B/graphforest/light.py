import sys
sys.path.insert(0,'proof/GraphCritic')
from subgraph import *
from atlas import atlas_data

def small(g,k=2):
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
        if k==2:
            if any(not (two>>a&1 or two>>b&1) for a,b in E):return
        else:
            if any(not (one>>a&1 or one>>b&1) for a,b in E):return
        yield P
    def bad(q,D):
        for f in fs(q):
            M=0;C=0
            for i in f:
                C|=M&masks[i]
                M|=masks[i]
            D=[d for d in D if d&C]
            if not D:return []
        return D
    D=list(LF((1<<len(E))-1,0,0,0))
    fail=bad(tau+1,D)
    if fail:
        X=bad(tau,fail)
        if X:
            print('FAIL',g.name,tau,E,[e for i,e in enumerate(E) if X[0]>>i&1],flush=True)
            return 'CE'
        print('equal',g.name,tau, len(fail),len(D),E,[e for i,e in enumerate(E) if fail[0]>>i&1],flush=True)
        return 'eq'
    return 'strict'
if __name__=='__main__':
    print(Counter(small(g,int(sys.argv[1])) for g in nx.graph_atlas_g() if not list(nx.isolates(g))))
