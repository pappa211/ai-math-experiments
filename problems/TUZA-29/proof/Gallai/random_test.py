"""Search ordered counterexamples. TUZA-29 private."""
from orders import *
import random
from functools import lru_cache
def solve(k,Q,F,kind='forest',limit=5000):
    opt=[[(j,1<<b) for j,(a,b) in enumerate(F) if a==i] for i in range(k)]
    order=sorted(range(k),key=lambda i:len(opt[i]))
    masks=[sum(1<<b for b in f) for f in Q]
    def visit(d,heads,state):
        nonlocal limit
        limit-=1
        if d==k or limit<0:return True
        for j,b in opt[order[d]]:
            if b&heads:continue
            more=[]
            ca,cb=0,masks[j]
            for red,blue in state:
                a,c=red&masks[j],blue&masks[j]
                if a and c or (kind=='forest' and (a|c).bit_count()>1):break
                if c: ca|=blue; cb|=red
                elif a: ca|=red; cb|=blue
                else:more.append((red,blue))
            else:
                if visit(d+1,heads|b,more+[(ca,cb)]):return True
        return False
    return visit(0,0,[])
def cover(n,E,T):
    ks={e:sum(1<<i for i,q in enumerate(T) if e in q) for e in E}
    @lru_cache(None)
    def best(mask):
        if mask==0:return ()
        return min((best(mask&~ks[e])+(e,) for e in T[(mask&-mask).bit_length()-1]),key=len)
    H=(1<<len(T))-1
    return list(best(H))
def search(n,E,through=True,tests=10,family=1):
    T=[[e for e in pairs(p,2)] for p in pairs(range(n),3) if all(e in E for e in pairs(p,2)) and random.random()<=family]
    if not T or len(T)>45:return
    random.shuffle(T)
    for f in T:random.shuffle(f)
    C=cover(n,E,T)
    if len(C)<3:return
    for _ in range(tests):
        random.shuffle(C)
        V=C+sorted(set(E)-set(C))
        Q=[tuple(sorted(V.index(e) for e in f)) for f in T]
        S=[[(a,b) for a,b in pairs(f,2) if a<len(C)] if not (through and f[1]<len(C)<=f[2]) else [(f[0],f[1])] for f in Q]
        F=tuple(random.choice(opts) for opts in S)
        if not solve(len(C),Q,F):
            print("witness",n,len(C),V,Q,F,"BIP",solve(len(C),Q,F,"bip"),"cross",through,flush=True)
            return 1
    return 0
if __name__=='__main__':
    import sys
    random.seed(64903)
    tot=0
    for ii in range(int(sys.argv[1])):
        n=random.choice(range(6,11))
        p=random.uniform(.5,1)
        E=[e for e in pairs(range(n),2) if random.random()<p]
        w=search(n,E,bool(int(sys.argv[2])),int(sys.argv[3]),float(sys.argv[4]))
        if w: break
        tot+=w==0
        if ii%500==0:print(ii,tot,flush=True)
