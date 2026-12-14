"""Independent author-certificate verification. No campaign imports."""
from fractions import Fraction as f
from itertools import combinations as choose,product
from pathlib import Path
from collections import Counter
import json
p=Path('proof/Free')
Q={i*i%17 for i in range(1,17)}
def edges(m):
    return {e for e in choose(range(17*m),2) if (e[1]//m-e[0]//m)%17 in Q}
def valid_pack(data,m):
    unused=edges(m)
    for t in data:
        assert all(type(i)==int for i in t)
        assert len(t)==3 and len(set(t))==3
        for e in choose(sorted(t),2):
            unused.remove(e)
    assert len(unused)==8
    return unused
E=edges(1)
T=[t for t in choose(range(17),3) if set(choose(t,2))<=E]
base=json.loads((p/'base.json').read_text())
assert len(base)==30
rem=set()
for indices in base.values():
    assert len(indices)==20 and all(type(i)==int and 0<=i<len(T) for i in indices)
    leftover=valid_pack([T[i] for i in indices],1)
    assert (0,1) in leftover
    rem.update(leftover)
assert rem==E
double=json.loads((p/'double.json').read_text())
assert set(double)==set(map(str,Q))
for k,ts in double.items():
    assert len(ts)==88
    leftover=valid_pack(ts,2)
    assert (0,2) in leftover
    assert (1,2*int(k)) in leftover
    if k=='1':assert set(product([0,1],[2,3]))<=leftover
print('Passed all',len(base),'base and',len(double),'doubled avoidance witnesses.')
U={0,1,3,6,7,10,12,13}
inside={e for e in E if set(e)<=U}
outside={e for e in E if set(e).isdisjoint(U)}
assert len(inside)==10 and len(outside)==14 and set(choose([14,15,16],2))<=outside
assert all((inside|outside)&set(choose(t,2)) for t in T)
P=[tuple(sorted(i*j%17 for i in [k,k+1,k+2])) for j in (1,4) for k in range(0,16,2)]
assert len(P)==16 and set(P)<=set(T) and len({e for t in P for e in choose(t,2)})==48
W={d:w for d,w in zip([1,2,4,8],[1,3,4,2])}
def wt(i,j):
    d=(j-i)%17
    return W[min(d,17-d)]
assert all(sum(wt(*e) for e in choose(t,2))%5==0 for t in T)
classes=set()
for ds in product(Q,repeat=5):
    if sum(wt(0,d) for d in ds)%5:continue
    assert sum(ds)%17
    classes.add(tuple(sorted(min(d,17-d) for d in ds)))
assert classes=={tuple(sorted(min(d*a%17,(-d*a)%17) for d in vector)) for vector in ([1]*5,[1,1,1,2,4],[1,1,2,2,8]) for a in Q}
assert len(classes)==12
print('Passed Paley cover, lower-bound packing, weight classification.')
u,v=10,11
def a(i):return i%5
def b(i):return 5+i%5
H={tuple(sorted(e)) for i in range(5) for e in [(a(i),a(i+1)),(b(i),b(i+1)),(u,a(i)),(v,b(i)),(a(i),b(i)),(a(i+1),b(i))]}
assert len(H)==30
for z in range(12):
    ns={y for x in H if z in x for y in x if y!=z}
    assert len(ns)==5 and all(sum(tuple(sorted((x,y))) in H for x in ns)==2 for y in ns)
pack=[[u,0,1],[u,2,3],[3,4,8],[4,0,9],[1,5,6],[2,6,7],[v,7,8],[v,9,5]]
used={e for t in pack for e in choose(sorted(t),2)}
assert len(used)==24 and used<=H
assert (1-f(1,25))*f(36,31)==f(864,775)
assert 1-(1-f(1,25))*f(13,124)==f(697,775)
assert f(864,775)+f(697,775)==f(1561,775)
assert f(4,3)*f(23,24)>=f(5,4)
assert f(8,3)*f(1,23)<=f(1,8)
assert f(39,40)*f(10,9)==f(13,12)
assert 1-f(39,40)*f(1,18)==f(227,240)
assert f(227,240)+f(13,12)==f(487,240)
print('Passed icosahedral graph and both sets of reported coefficients.')
