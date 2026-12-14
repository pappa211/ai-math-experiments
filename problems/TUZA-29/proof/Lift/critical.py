from order import *
from random import Random
def eval_order(ts,n):
    T=[tuple(combinations(v,2)) for v in ts]
    nu=packing(T)
    if len(ts)<2*nu:return
    if not any(packing([u for u in T if e not in u])<nu for e in set().union(*T)):return
    def rec(bounds,P):
        if not bounds:
            yield P
        else:
            for v in bounds:
                yield from rec(bounds-{v},P+[v])
    seq=rec(set(range(n)),[]) if n<7 else (sample(range(n),n) for _ in range(100))
    for perm in seq:
        P=[sorted(perm[i] for i in v) for v in ts]
        R=[((a,b,0),(b,c,0),(a,c,1)) for a,b,c in P]
        if not cover(R,2*nu-1):
            print('found',nu,P,flush=True);return True
seed(14545)
for G in nx.graph_atlas_g():
    if len(G)<4:continue
    ts=[v for v in combinations(sorted(G),3) if all(G.has_edge(*e) for e in combinations(v,2))]
    if eval_order(ts,len(G)):break
else:print('atlas done')
