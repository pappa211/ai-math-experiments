"""Independent verifier of the proposed path obstruction.
No imported packing code. Enumerate all 3-cliques, all maximum packings by
plain recursive inclusion, all pairs including equal and shared rows, and
exact minimum covers of the graph and every union of missed triangles.
"""
from itertools import combinations,combinations_with_replacement
from functools import lru_cache
from collections import Counter
def half(i):
    def node(a):return '0'+a if a in 'au' else str(i)+a
    # Two wheel rims, plus one link triangle on opposite wheel spokes.
    for v,r in [('s','tbcda'),('f','tbghu')]:
        for a,b in zip(r,r[1:]+r[:1]):yield frozenset(map(node,[v,a,b]))
    yield frozenset(map(node,'tau'))
nom=set(half(1))|set(half(2))
def sides(t):return frozenset(map(frozenset,combinations(t,2)))
E=frozenset().union(*(sides(t) for t in nom))
V=frozenset().union(*E)
F=tuple(sides(t) for t in combinations(sorted(V),3) if sides(t)<=E)
assert set(F)==set(map(sides,nom)) and not any(sides(t)<=E for t in combinations(V,4))
assert (len(V),len(E),len(F))==(18,39,22)
print('n m T max-codegree',len(V),len(E),len(F),max(sum(x in t for t in F) for x in E))
@lru_cache(None)
def tau(S):
    if not S:return 0
    return 1+min(tau(tuple(t for t in S if x not in t)) for x in S[0])
def packs(pos,U,d):
    counts[d]+=1
    if d>top[0]:top[:]=[d,[]]
    if d==top[0]:top[1].append(U)
    for i in range(pos,len(F)):
        t=F[i]
        if not U&t:packs(i+1,U|t,d+1)
top=[0,[]]
counts=Counter()
packs(0,frozenset(),0)
k,H=top
assert k==9 and tau(F)==11
print('nu',k,'tau',tau(F),'all packings by size',sorted(counts.items()))
prices=Counter()
for X,Y in combinations_with_replacement(H,2):
    common=X&Y
    missed=tuple(t for t in F if not t&common)
    prices[(len(common),len(common)+tau(missed))]+=1
assert min(c for c,p in prices)==15
assert min(p for c,p in prices if c==15)==19 and prices[(15,19)]==36
assert min(p for c,p in prices)==17 and prices[(16,17)]==8
print('all pairs',sum(prices.values()),'minimum c, minimum cover containing common sides, frequency')
print([(c,min(p for cc,p in prices if cc==c),sum(f for (cc,p),f in prices.items() if cc==c)) for c in sorted({x for x,p in prices})])
