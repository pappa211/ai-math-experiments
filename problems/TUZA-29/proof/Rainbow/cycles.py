"""Search fixed degree-two contact systems only. No geometric realization is assumed."""
from itertools import product

def run(parts):
    n=sum(parts)
    adj=[set() for _ in range(n)]
    i=0
    for k in parts:
        for a in range(i,i+k):
            b=i+(a-i+1)%k
            adj[a].add(b)
            adj[b].add(a)
        i+=k
    mates={}
    def violate(start,a,path):
        for b in adj[mates[a]]:
            if b==start: return True
            if b in mates and b not in path and mates[b] not in path and not adj[b]&path:
                if violate(start,b,path|{b}): return True
        return False
    def rec():
        if len(mates)==n:return dict(mates)
        x=next(i for i in range(n) if i not in mates)
        for y in range(x+1,n):
            if y in mates or y in adj[x] or adj[x]&adj[y]:continue
            mates[x],mates[y]=y,x
            if not (violate(x,x,{x}) or violate(y,y,{y})):
                z=rec()
                if z:return z
            del mates[x],mates[y]
    print(parts,rec(),flush=True)
for n in range(6,30,2):
    run((n,))
    for k in range(5,n//2+1):run((k,n-k))
