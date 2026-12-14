"""Check a possible saturated obstruction by restricting the Paley family."""
import json
from itertools import combinations
squares={i*i%17 for i in range(1,17)}
edges=[(i,j) for i,j in combinations(range(17),2) if (i-j)%17 in squares]
tri=[tuple(edges.index(e) for e in combinations(t,2)) for t in combinations(range(17),3) if all(e in edges for e in combinations(t,2))]
def norm(i,j):return edges.index(tuple(sorted((i,j))))
actions=[[norm((a*i+b)%17,(a*j+b)%17) for i,j in edges] for a in squares for b in range(17)]
leaves=set()
for p in json.load(open("proof/Free/base.json")).values():
    L=set(range(68))-{e for t in p for e in tri[t]}
    assert len(L)==8
    for g in actions:
        leaves.add(tuple(sorted(g[i] for i in L)))
possible={d for L in leaves for d in combinations(L,3)}
print("initial avoided",len(possible))
cut=set()
for u in range(2**16):
    C=tuple(k for k,(i,j) in enumerate(edges) if ((u>>i)^(u>>j))%2==0)
    if len(C)==24:cut.update(combinations(C,3))
print("cut purchased",len(cut))
distinct=[]
for i,j in combinations(range(1,68),2):
    d=(0,i,j)
    if d not in possible|cut and min(tuple(sorted(g[e] for e in d)) for g in actions)==d:distinct.append(d)
print("remaining orbits",len(distinct))
print([[edges[e] for e in d] for d in distinct[:15]])

cols=[sum(1<<i for i,t in enumerate(tri) if e in t) for e in range(68)]
full=2**68-1
def cover(left,b):
    if left.bit_count()>3*b:return False
    if left==0:return True
    first=(left&-left).bit_length()-1
    return any(cover(left & ~cols[e], b-1) for e in tri[first])
masks=[sum(1<<e for e in t) for t in tri]
degree_bits=[(1<<i)^(1<<j) for i,j in edges]
users=[[mask for mask in masks if (mask>>e)&1] for e in range(68)]
def packing(left,odd,leave):
    if odd.bit_count()>2*leave:return False
    if left.bit_count()==leave:return True
    m=left
    best=None
    while m:
        k=(m&-m).bit_length()-1
        opts=[b for b in users[k] if b&left==b]
        if not opts:
            return packing(left^(1<<k),odd^degree_bits[k],leave-1)
        if best is None or len(opts)<len(best):
            e=k
            best=opts
            if len(best)==1:break
        m^=1<<k
    if any(packing(left^b,odd,leave) for b in best):return True
    return packing(left^(1<<e),odd^degree_bits[e],leave-1)
for d in distinct:
    i,j,k=d
    p=packing(full^(1<<i)^(1<<j)^(1<<k),degree_bits[i]^degree_bits[j]^degree_bits[k],5)
    c=cover(full&~(cols[i]|cols[j]|cols[k]),21) if not p else None
    print([edges[e] for e in d],p,c,flush=True)
