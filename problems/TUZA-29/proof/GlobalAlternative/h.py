from itertools import combinations
from functools import lru_cache
def tri(n):
    return [sum(1<<(i*(i-1)//2+j) for j,i in combinations(t,2)) for t in combinations(range(n),3)]
def eta(E,bound=10,verbose=False):
    prev = {():0}
    r=0
    for t in range(1,bound+1):
        new = {}
        pivots = {}
        for p in prev:
            used=sum(E[i] for i in p)
            for i in range(p[-1]+1 if p else 0,len(E)):
                if E[i]&used: continue
                e=p+(i,)
                new[e] = len(new)
                x=sum(1<<prev[e[:j]+e[j+1:]] for j in range(len(e)))
                while x and x.bit_length() in pivots:
                    x ^= pivots[x.bit_length()]
                if x: pivots[x.bit_length()]=x
        if verbose: print(t,len(new),len(pivots),len(prev)-len(pivots)-r,flush=True)
        if len(prev)>len(pivots)+r: return t-1
        r=len(pivots)
        prev=new
        if not new: return 1000000
        if len(prev)>35000: return None
    return bound
@lru_cache(maxsize=20000)
def tau(E):
    if not E: return 0
    t=E[0]
    return 1+min(tau(tuple(e for e in E if not (1<<i)&e)) for i in range(t.bit_length()) if t&(1<<i))
if __name__=='__main__':
    for n in range(4,9):
        e=tri(n);t=n*(n-1)//2-n*n//4
        print(n,t,eta(e,(t+1)//2,True),flush=True)
