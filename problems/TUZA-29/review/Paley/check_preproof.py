"""Independent compact checker. Python stdlib only."""
import json
from pathlib import Path
from itertools import combinations as C, product
from fractions import Fraction as F
from collections import Counter
V=range(17)
S={i*i%17 for i in range(1,17)}
E={e for e in C(V,2) if e[1]-e[0] in S}
T={t for t in C(V,3) if set(C(t,2))<=E}
assert len(E)==len(T)==68
assert not any(set(C(q,2))<=E for q in C(V,4))
# Connectivity of the triangle graph
done=set()
front={min(T)}
while front:
    t=front.pop()
    done.add(t)
    front.update(u for u in T-done if len(set(u)&set(t))==2)
assert done==T
def midpoint(t):
    ms=[x for x in t if (sum(t)-3*x)%17==0]
    assert len(ms)==1
    return ms[0]
for i,j in E:
    mids=[midpoint(t) for t in T if i in t and j in t]
    assert len(mids)==3 and mids.count(i)==mids.count(j)==1
def transform(t,a,b):
    return tuple(sorted((a*x+b)%17 for x in t))
rows=({0,2,4,8,13},{5,6,9,10,11,14,15},{0,1,2,9,16},{3,4,6,7,8,10,11})
cover={tuple(sorted((i,(i+d)%17))) for d,row in zip([1,2,4,8],rows) for i in row}
assert len(cover)==24 and cover<=E
assert all(set(C(t,2))&cover for t in T)
t0=next(t for t in T if set(C(t,2))<=cover)
assert {transform(t0,a,b) for a,b in product(S,V)}==T
assert (8*18-4*17+2*17-17)%15
# C5 exclusion using only signed length counts
checks=0
for ds in product(S,repeat=5):
    if sum(ds)%17:continue
    checks+=1
    b=[17-sum(min(x,17-x)==d for x in ds) for d in [1,8,4,2]]
    assert (8*b[0]-4*b[1]+2*b[2]-b[3])%15
# all pair placements in the twofold blowup, using all 136 affine maps
L={tuple(sorted((2*u+i,2*v+j))) for u,v in E for i,j in product(range(2),repeat=2)}
def shape(p):
    return (tuple(sorted(tuple(sorted(v//2 for v in e)) for e in p)),tuple(sorted(v//2 for v,n in Counter(v for e in p for v in e).items() if n==2)))
desired={shape(p) for p in C(L,2)}
got=set()
cert=json.loads(Path(__file__).with_name('preproof.json').read_text())
for pack in cert:
    m=1 if len(pack)==20 else 2
    all_edges=L if m==2 else E
    used=set()
    for t in pack:
        assert sorted(set(t))==t
        es=set(C(t,2))
        assert len(es)==3 and es<=all_edges-used
        used.update(es)
    leave=all_edges-used
    assert len(leave)==8
    for p in C(leave,2):
        for a,b in product(S,V):
            got.add(shape([[2*((a*(v//m)+b)%17)+v%m for v in e] for e in p]))
assert desired==got
# independence expansion
for k in range(1,9):
    for U in C(S,k):
        if all((x-y)%17 not in S for x,y in C(U,2)):
            assert len({v for v in S if any((v-u)%17 in S for u in U)})*3>=5*k
alpha=F(1,14)
d=1-alpha/(3-alpha)
A=d*F(5,8)*(1-alpha)
B=(1-d*alpha/(1-alpha))*(3-alpha)/(3+alpha)
assert B>0 and 2*A+B>2 and 2*A+1>2
print('Verified',len(T),'triangles,',checks,'closed step words,',len(desired),'pair shapes, witness sizes',[len(p) for p in cert], 'center factors',2*A+B,2*A+1)
