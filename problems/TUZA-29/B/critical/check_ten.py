"""Decision by an independent exhaustive triangle split with forced-side reductions."""
from itertools import combinations as choose
from pathlib import Path
def sides(t):return set(''.join(x) for x in choose(t,2))
E=[''.join(e) for e in choose('0123456789',2)]
def parse(n):
    c={e for i,e in enumerate(E) if n>>i&1}
    assert len(c)<=19
    return c
F=set()
D={}
omit=set()
P=[]
for s in Path(__file__).with_name('ten.cert').read_text().strip().splitlines():
    tag,*args=s.split()
    if tag=='F':F=set(args)
    if tag=='D':D[args[0]]=parse(int(args[1]))
    if tag=='P':P.append(args)
assert set(D)==F and len(F)==73
assert all(len(t)==3 and ''.join(sorted(set(t)))==t and sides(t)<=set(E) for t in F)
assert set.union(*(sides(t) for t in F))==set(E)
for t in F:assert {s for s in F if not sides(s)&D[t]}=={t}
for a in P:
    assert len(a)==13 and set(a)<=F
    used=set.union(*(sides(t) for t in a))
    assert len(used)==39
    omit.update(choose(sorted(set(E)-used),2))
assert omit==set(choose(E,2))
# Rank upper by even degrees in the union of packed triangles: at most 40 edges.
# Cost upper by 5+5 partition, this also puts any requested triple in one part.
sides_by_row=[tuple(E.index(e) for e in sorted(sides(t))) for t in sorted(F)]
stars=[sum(1<<i for i,a in enumerate(sides_by_row) if e in a) for e in range(len(E))]
full=(1<<len(F))-1
visits=0
def bits(n):
    while n:
        b=n&-n
        yield b.bit_length()-1
        n^=b
def test(R,k):
    global visits
    visits+=1
    if not R:return True
    if k==0:return False
    price=[(b&R).bit_count() for b in stars]
    if sum(sorted(price,reverse=True)[:k])<R.bit_count():return False
    # In the residual incidence system a side hitting a superset dominates the other.
    # Branch on the row with the smallest sum of residual side degrees.
    best=None;score=100
    for i in bits(R):
        a,b,c=sides_by_row[i]
        z=price[a]+price[b]+price[c]
        if z<score:score=z;best=(a,b,c)
    a=sorted(best,key=lambda i:-price[i])
    for j,e in enumerate(a):
        if not j or price[e]>1:
            if test(R&~stars[e],k-1):return True
    return False
if __name__=='__main__':
    print('all primal witnesses pass',len(P),len(omit),len(D),flush=True)
    assert not test(full,19)
    print('19 excluded',visits,'calls')
