from forest import *
from h import tau
from itertools import permutations
def reps(n):
    T=list(combinations(range(n),3))
    unseen=bytearray([1])*(1<<len(T))
    perms=[[1<<T.index(tuple(sorted(p[i] for i in t))) for t in T] for p in permutations(range(n))]
    for s in range(len(unseen)):
        if not unseen[s]: continue
        support=[i for i in range(len(T)) if s&(1<<i)]
        for p in perms: unseen[sum(p[i] for i in support)]=0
        yield support
def connected(E):
    if not E: return False
    U=set(E[0])
    while True:
        z=len(U)
        for e in E:
            if U.intersection(e):U.update(e)
        if len(U)==z:break
    return all(U.intersection(e) for e in E)
def crit(E,critical=True):
    if not connected(E):return 
    r=tuple(sum(1<<i for i in row) for row in E)
    t=tau(r)
    if critical and not all(tau(r[:i]+r[i+1:])<t for i in range(len(r))): return
    a=launch(E,t+1,20000)[0]
    if a: return
    g=launch(E,t,20000)[0]
    if not g:raise ValueError(E,t)
    return t
def h66():
    ts=sorted({tuple(sorted((int(i)+j)%9 if i!='9' else 9 for i in s)) for s in '012 014 017 019 024 025 036 049'.split() for j in range(9)})
    E=[tuple(i*(i-1)//2+j for j,i in combinations(t,2)) for t in ts]
    for d in range(20,23):
        a,c=launch(E,d,50000)
        print('h66',d,c,test(E,a),[ts[i] for i in a] if isinstance(a,list) else a)
if __name__=='__main__':
    h66()
    n=6
    ts=list(combinations(range(n),3));tt=triples(n)
    for R in reps(n):
        t=crit([tt[i] for i in R])
        if t: print(t, ' '.join(''.join(map(str,ts[i])) for i in R))
