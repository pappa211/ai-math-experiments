"""Search unweighted versus weighted rank for two-sided palette matching systems."""
import random
from itertools import product
from collections import defaultdict
import numpy as np

def simplex(constraints):
    ns=len(constraints)
    vs=max(v for row in constraints if row for v in row)+1
    t=np.zeros((ns+1,vs+ns+1))
    for i,row in enumerate(constraints):
        t[i,row]=1
    t[:-1,vs:-1]=np.eye(ns)
    t[:-1,-1]=1
    t[-1,:vs]=-1
    while np.min(t[-1,:-1]) < -1.e-7:
        j=(t[-1,:-1] < -1.e-7).argmax()
        mask=t[:-1,j]>1.e-7
        ratios=np.full(ns,np.inf)
        ratios[mask]=t[:-1,-1][mask]/t[:-1,j][mask]
        i=ratios.argmin()
        t[i]/=t[i,j]
        col=t[:,j].copy()
        col[i]=0
        t-=col[:,None]*t[i]
    return t[-1,-1],t[-1,vs:-1]

def solve(E,A,B):
    d=defaultdict(list)
    for i,e in enumerate(E):d[e]=[]
    vs=0
    for e in E:
        x,y=e
        for kind,pal in enumerate((A[x],B[y])):
            for c in pal:
                d[e].append(vs)
                d[('x',x,kind,c)].append(vs)
                d[('y',y,kind,c)].append(vs)
                vs+=1
    f,v=simplex(list(d.values()))
    return f,1-v[:len(E)]

def rank(E,A,B):
    def matching(F):
        mates={}
        def add(a,seen):
            for x,y in F:
                if x!=a or y in seen:continue
                seen.add(y)
                if y not in mates or add(mates[y],seen):
                    mates[y]=a
                    return True
            return False
        return sum(add(a,set()) for a in set(x for x,y in F))
    return sum(matching([(x,y) for x,y in E if c in pals[(x,y)[i]]]) for i,pals in enumerate((A,B)) for c in set().union(*pals))

def hall(E,A,B):
    for m in range((1<<len(E))-1,0,-1):
        F=[e for i,e in enumerate(E) if m>>i&1]
        if rank(F,A,B)<len(F):return False
    return True

def main():
    rng=random.Random(61326)
    import sys
    n=int(sys.argv[1])
    for tr in range(10000):
        p=rng.uniform(.4,.9)
        E=[e for e in product(range(n),repeat=2) if rng.random()<p]
        def pal():
            m=rng.randrange(1,n+1)
            return [set(rng.sample(range(m),rng.randrange(1,min(3,m)+1))) for i in range(n)]
        A,B=pal(),pal()
        if not E or rank(E,A,B)<len(E):continue
        f,w=solve(E,A,B)
        if f>=len(E)-.0001:continue
        bad=False
        for h in sorted(set(w)):
            F=[e for i,e in enumerate(E) if w[i]>=h-1.e-6]
            if rank(F,A,B)<len(F):bad=True;break
        if bad:continue
        print('possible',tr,len(E),f,E,A,B,w,flush=True)
        if len(E)<=18 and hall(E,A,B):print('FOUND',flush=True);break
if __name__=='__main__':main()
