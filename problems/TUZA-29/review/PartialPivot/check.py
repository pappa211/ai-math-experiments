"""Small exact checks built directly from the definitions."""
from itertools import combinations
from collections import Counter

def subsets(S):
    parts = [frozenset()]
    for i in S:
        parts += [F | {i} for F in parts]
    return parts

def triangles(V, E):
    return [frozenset(combinations(x, 2)) for x in combinations(V, 3)
            if frozenset(combinations(x, 2)) <= E]

V = range(7)
E = frozenset((i,j) for i,j in combinations(V, 2) if j-i <= 2)
T = triangles(V, E)
assert len(T) == 5
ports = frozenset({(0,1),(5,6)})
for D in subsets(ports):
    r = min(len(C) for C in subsets(E - ports) if all(t & (C | D) for t in T))
    assert r == 2 + (not D)
print('Path square has five triangles and the correct cost in four boundary states.')

def kneser(n):
    pairs = list(map(set, combinations(range(n), 2)))
    V = range(len(pairs))
    E = frozenset((i,j) for i,j in combinations(V, 2) if not pairs[i] & pairs[j])
    return V, E, pairs

V,E,_ = kneser(5)
assert not triangles(V,E)
covers = sorted([(len(C), frozenset(e for e in E if C.intersection(e))) for C in subsets(V)], key=lambda z:z[0])
counts = Counter()
for M in subsets(E):
    A = frozenset().union(*M)
    if M and len(A) == 2*len(M):
        R = frozenset(e for e in E-M if A.intersection(e))
        b = next(k for k, covered in covers if covered >= R)
        counts[len(M), b] += 1
assert counts == {(1,2):15, (2,4):75,(3,4):5,(3,5):140,(4,5):60,(4,6):30,(5,6):6}
print('Petersen profile by all 2^15 edge subsets and 2^10 vertex subsets:', sorted(counts.items()))

V,E,pairs = kneser(7)
T = triangles(V,E)
C = {e for e in E if len({bool(pairs[i] & {0,1}) for i in e}) == 1}
assert len(E)==len(T)==105 and len(C)==35
assert all(len(C & t) == 1 for t in T)
assert set(Counter(e for t in T for e in t).values()) == {3}
assert all(sum(not (t & s) for s in T) == 98 for t in T)
print('Seven-point graph incidence, cover and 105 residual counts agree.')

# Validate all optimal-value and worst-decrease identities with the common
# selector price function for a list comprising every deletion set.
V = range(4)
states = 0
for E in subsets(combinations(V,2)):
    T = triangles(V,E)
    for X in subsets(V):
        A = frozenset(e for e in E if X.intersection(e))
        B = E-A
        allowed = [D for D in subsets(B) if all(t & (D|A) for t in T)]
        def q(D, S=frozenset()):
            return min(len(P) for P in subsets(A-S) if all(t & (S|D|P) for t in T))
        h = {D:min(len(Z-D)+q(Z) for Z in allowed if D<=Z) for D in allowed}
        cert = {}
        for S in subsets(E):
            val,D = max(((h[D]-q(D,S),D) for D in allowed if S&B<=D), key=lambda z:z[0])
            cert[S] = (len(S&B) + val, D)
        # Path cost modulo the universal additive K. A missing labelled
        # edge imposes the same constraint as a bought one.
        def adjust(D):
            return -max(h[L] + len(D&L) for _,L in cert.values())
        for S, (target, _) in cert.items():
            res = min(len(D-S) + q(D,S) + adjust(D) for D in allowed if S&B<=D)
            assert res == -target
            states += 1
print('Verified common selector prices for all', states, '(F,X,S) with four labelled vertices.')
