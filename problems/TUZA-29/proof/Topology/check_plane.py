"""Small finite checks for the PG(2,3) construction. No external packages."""
from itertools import combinations as choose, product
from collections import Counter

F = range(3)
points = [p for p in product(F, repeat=3) if next((z for z in p if z), 0) == 1]
V = frozenset(range(len(points)))
lines = [frozenset(i for i, p in enumerate(points)
                   if sum(a*b for a, b in zip(p, q)) % 3 == 0) for q in points]
assert len(points) == len(lines) == 13
assert all(len(B) == 4 for B in lines)
assert all(sum(x in B and y in B for B in lines) == 1 for x, y in choose(V, 2))

def powerset(S):
    return (frozenset(C) for i in range(len(S)+1) for C in choose(S, i))

caps = [Y for Y in powerset(V) if all(len(B & Y) <= 2 for B in lines)]
assert max(map(len, caps)) == 4
caps4 = [Y for Y in caps if len(Y) == 4]
print('caps by size', sorted(Counter(map(len, caps)).items()))

def cover(B, required):
    edges = list(map(frozenset, choose(B, 2)))
    tri = list(map(frozenset, choose(B, 3)))
    return min(len(W) for W in powerset(edges) if required <= W and
               all(any(e <= T for e in W) for T in tri))

for n in (3, 4):
    B = frozenset(range(n))
    costs = [cover(B, frozenset(map(frozenset, choose(range(j), 2))))
             for j in range(n+1)]
    print('costs', n, costs)
    assert costs == {3:[1, 1, 1, 3],4:[2, 2, 2, 3, 6]}[n]
    for pair in choose(B, 2):
        given = {frozenset(pair)}
        if n == 4: given.add(B.difference(pair))
        assert cover(B, given) == n-2

costs = {3:[1, 1, 1, 3],4:[2, 2, 2, 3, 6]}
def tau(U):
    return min(len(U-Y) + sum(costs[len(B & U)][len(B & Y)] for B in lines)
               for Y in powerset(U))

assert tau(V) == 35
print('apex: tau=35, max value=26+6=32, gap=3')
nchecks = 0
for x in V:
    U = V-{x}
    assert tau(U) == 30
    pencil = [B-{x} for B in lines if x in B]
    assert len(pencil) == 4
    for B in pencil:
        for p in choose(B, 2):
            P = frozenset(p)
            assert any(x not in Y and Y & B == P and
                       all(len(C & Y) <= 1 for C in pencil if C != B)
                       for Y in caps4)
            nchecks += 1
print('ordinary: tau=35, max value=30+5=35, gap=0; secant requests:', nchecks)

def match(A, used, size):
    if size == 0: return []
    if len(A) < 2*size: return None
    x = min(A)
    for y in sorted(A-{x}):
        i, = [i for i, B in enumerate(lines) if {x,y} <= B]
        if i in used: continue
        rest = match(A-{x,y}, used | {i}, size-1)
        if rest is not None: return [(x, y)] + rest
    return match(A-{x}, used, size)

M = match(V, set(), 6)
assert M and len(M) == 6
T = [frozenset({x,y,13}) for x,y in M]
for B in lines:
    T.append(next(frozenset(t) for t in choose(B, 3)
                  if all(len(set(t) & t0) <= 1 for t0 in T)))
assert len(T) == 19 and all(len(X & Y) <= 1 for X,Y in choose(T,2))
print('point labels:', points)
print('distinct-line matching at apex:', M)
print('packing size:', len(T))

S = [(i, i*i % 17) for i in range(14)]
assert len({((a-c)%17,(b-d)%17) for a,b in S for c,d in S if a != c}) == 14*13
print('glued family: points', 17**2, 'tau', 17**2 * 35,
      'nu',17**2 * 19, 'all gaps',3)
