from itertools import combinations, product
from functools import lru_cache
def edge(u,v): return tuple(sorted((u,v)))
def edges(x): return set(combinations(sorted(x),2))
V=range(7)
v=0
X=(1,2,3)
Y=(4,5,6)
U=[*zip([v]*3,X,Y),X]
B=set().union(*map(edges,U))
extra=sorted(edges(V)-B)
all_edges=sorted(edges(V))
bits={e:1<<i for i,e in enumerate(all_edges)}
def mask(S): return sum(bits[e] for e in S)
alltri=[mask(edges(T)) for T in combinations(V,3)]
@lru_cache(None)
def tau(m):
    ts=[t for t in alltri if m&t==t]
    if not ts:return 0
    x=ts[0]
    es=[e for e in bits.values() if e&x]
    return min(tau(m-e) for e in es)+1
def existsbase(D):
    for T in U:
        xs=[]
        for w in set(V)-set(T):
            for x,y in edges(T):
                if edge(x,w) in D and edge(y,w) in D:xs.append((x,y))
        if len(set(xs))>1:return False
    return True
def cycle(D):
    src=[]
    for x,y in zip(X,Y):
        for w in Y:
            if w!=y and edge(x,w) in D and edge(y,w) in D:src.append((y,w))
    return not src or (len(src)==3 and len(set(x for x,y in src))==3 and len(set(y for x,y in src))==3)
def conflict(D,forced):
    for i,t in enumerate(U):
        for j,s in enumerate(U):
            if i==j or not forced[i] or not forced[j]:continue
            if set(forced[i]).isdisjoint(s):
                if all(edge(a,b) in D|B for a,b in product(forced[i],forced[j])):return False
    return True
def run(checks):
    fails=[]
    for flags in product(range(2),repeat=len(extra)):
        D={e for e,i in zip(extra,flags) if i}
        if tau(mask(D)) or ('cycle' in checks and not cycle(D)) or ('base' in checks and not existsbase(D)):continue
        for forced in product(*[[None,edge(v,x),edge(v,y)] for x,y in zip(X,Y)],[None,*sorted(edges(X))]):
            if 'conflict' in checks and not conflict(D,forced):continue
            if 'transversal' in checks and forced[3] is not None:
                if any(edge(x,w) in D and edge(y,w) in D for x,y in edges(X)-{forced[3]} for w in Y):continue
            S=set(forced)-{None}
            price=len(S)+tau(mask((D|B)-S))
            if price>8:fails.append((price, sorted(D),forced))
    print(checks,len(fails),fails[:2])
for checks in [(),('cycle',),('base',),('cycle','base'),('conflict',),('conflict','base'),('conflict','base','cycle','transversal')]:run(checks)
