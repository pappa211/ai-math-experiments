from itertools import combinations
from functools import lru_cache
side=list(combinations(range(7),2))
C=frozenset(e for i,e in enumerate(side) if 1107532>>i&1)
H=frozenset(t for i,t in enumerate(combinations(range(7),3)) if 17145663487>>i&1)
P={t:frozenset(combinations(t,2)) for t in H}
@lru_cache(None)
def tau(F):
    if not F:return 0
    return 1+min(tau(frozenset(t for t in F if e not in P[t])) for e in P[min(F)])
assert all(len(p&C) in (1,3) for p in P.values())
assert tau(H)==len(C)==9 and all(tau(H-{t})==8 for t in H)
D={e:sorted(t for t in H if P[t]&C=={e}) for e in C}
def private(Y,used=frozenset(),full=frozenset()):
    if not Y:return 1
    c=min(Y,key=lambda e:(len(D[e]),e))
    return sum(private(Y-{c},used|P[t],full|(used&P[t])) for t in D[c] if not P[t]&full)
assert private(C)==0
labels='12 04 34 56 15 16 25 03 26'.split()
rep='012 014 034 156 125 136 245 035 026'.split()
tup=lambda s:tuple(map(int,s))
assert set(map(tup,labels))==C
comp=[]
for e,t in zip(map(tup,labels),map(tup,rep)):
    assert e in P[t]
    neighbors={s for K in comp for s in K if P[t]&P[s]}
    assert all(len(neighbors&K)<=1 for K in comp)
    comp=[K for K in comp if not K&neighbors]+[{t}.union(*(K for K in comp if K&neighbors))]
print(len(H),tau(H),'critical, zero private-only load-two assignments, labelled forest checked')
