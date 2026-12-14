"""Exact finite checks on the prism control, with explicit upper/lower certificates."""
from itertools import combinations
from functools import lru_cache
from collections import Counter

def run(q):
    X,Z,D=0,1,2
    names=set(range(3+15*q))
    def t(a,b,c):return frozenset((a,b,c))
    def e(a,b):return tuple(sorted((a,b)))
    def sides(T):return set(combinations(sorted(T),2))
    owners=set()
    private=set()
    cross=set()
    bases=set()
    spokes=set()
    H={e(X,D),e(Z,D)}
    ordinary={e(X,D),e(Z,D)}
    restricted=set()
    cert=set()
    for j in range(q):
        y,c,h=([3+j*15+s+i for i in range(5)] for s in (0,5,10))
        for i in range(5):
            k=(i+1)%5
            owners.update((t(X,y[i],c[i]),t(Z,y[i],h[i])))
            private.update((t(X,D,y[i]),t(Z,D,y[i])))
            cross.update((t(X,c[i],c[k]),t(Z,h[i],h[k]),t(y[i],c[i],h[i])))
            H.update((e(D,y[i]),e(c[i],c[k]),e(h[i],h[k]),e(c[i],h[i])))
            bases.update((e(X,y[i]),e(Z,y[i])))
            spokes.update((e(X,c[i]),e(Z,h[i]),e(y[i],c[i]),e(y[i],h[i])))
            cov={e(y[i],h[i] if i in (0,2,4) else c[i])}
            if i in (0,2,4):cov.add(e(X,c[i]))
            if i in (1,3,4):cov.add(e(Z,h[i]))
            ordinary.update(cov)
            restricted.update(cov)
            if j!=0 or i>1:cert.update((t(X,y[i],c[i]),t(Z,y[i],h[i])))
        if not j:
            cert.update((t(X,c[0],c[1]),t(Z,h[0],h[1]),t(y[0],c[0],h[0]),t(y[1],c[1],h[1]),t(X,D,y[0]),t(Z,D,y[1])))
    restricted|=bases
    G=H|bases|spokes
    actual={frozenset(T) for T in combinations(names,3) if sides(T)<=G}
    assert actual==owners|private|cross and len(actual)==35*q
    assert all(not any(all(e(a,v) in G for a in T) for v in names-T) for T in actual)
    # Each private page pays one scarce edge and every other triangle pays two spokes.
    assert all(len(sides(T)&{e(X,D),e(Z,D)})==1 for T in private)
    assert len(spokes)==20*q and all(len(sides(T)&spokes)==2 for T in owners|cross)
    assert cert<=actual and len(cert)==10*q+2
    assert len(set().union(*(sides(T) for T in cert)))==3*len(cert)
    assert len(restricted)==21*q and not H&restricted and len(ordinary)==11*q+2
    assert all(sides(T)&restricted and sides(T)&ordinary for T in actual)
    # Independent lower prices via support components of cross triangles.
    def price(tris,usable):
        F=[frozenset(sides(T)&usable) for T in tris]
        @lru_cache(None)
        def rec(R):
            if not R:return 0
            return 1+min(rec(tuple(i for i in R if a not in F[i])) for a in F[R[0]])
        return rec(tuple(range(len(F))))
    def groups(tris):
        rest=set(tris)
        while rest:
            part={rest.pop()}
            while True:
                A=set().union(*(sides(T) for T in part))
                more={T for T in rest if sides(T)&A}
                if not more:break
                rest-=more;part|=more
            yield part
    cubes=list(groups(cross))
    assert Counter(len(p) for p in cubes)=={5:2*q,1:5*q}
    assert not (set().union(*(sides(T) for T in cross))&set().union(*(sides(T) for T in private)))
    assert sum(price(p,G) for p in cubes)==sum(price(p,G-H) for p in cubes)==11*q
    assert any(not (sides(t)&sides(u)) for t,u in combinations(private,2))
    assert all(len(sides(t)-H)==1 for t in private) and len(set().union(*(sides(t)-H for t in private)))==10*q
    tested=0
    for d in (1,2):
        for R in combinations(owners,d):
            V=H|set().union(*(sides(T) for T in R))
            choices=[sides(T) for T in actual if sides(T)<=V]
            assert not any(len(set().union(*S))==3*(d+1) for S in combinations(choices,d+1))
            tested+=1
    print(dict(q=q,vertices=len(names),edges=len(G),triangles=len(actual),owners=len(owners),nu=len(cert),tau=len(ordinary),restricted=len(restricted),local_tests=tested))
for q in (1,5):run(q)
