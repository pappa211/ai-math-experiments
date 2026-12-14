"""Independent elementary checks of fan.md on small finite instances. Python 3.12."""
from itertools import combinations
from collections import Counter
from math import comb


def bits(x):
    while x:
        i = x & -x
        yield i
        x ^= i


def prepare(n):
    triples = [frozenset(t) for t in combinations(range(n),3)]
    sides = [frozenset(s) for s in combinations(range(n),2)]
    full = (1 << len(triples)) - 1
    side_stars = {s: sum(1 << i for i,t in enumerate(triples) if s <= t) for s in sides}
    star = [sum(1 << i for i,t in enumerate(triples) if v in t) for v in range(n)]
    incident = {1<<i: [side_stars[s] for s in sides if s <= t] for i,t in enumerate(triples)}
    neighbors = {b: a|c|d for b,(a,c,d) in incident.items()}
    rank, cost = bytearray(full+1), bytearray(full+1)
    for f in range(1,full+1):
        b = f & -f
        a,c,d = incident[b]
        rank[f] = max(rank[f ^ b], 1 + rank[f & ~neighbors[b]])
        cost[f] = 1 + min(cost[f & ~a],cost[f & ~c],cost[f & ~d])
    return triples,sides,full,side_stars,star,neighbors,rank,cost


def check_large_five(triples,sides,full,side_stars,star,neighbors,rank,cost):
    blocks = choices = tests = 0
    for f in range(full+1):
        if f.bit_count() < 8: continue
        if f.bit_count() == 8 and rank[f ^ full] != 2: continue
        assert (rank[f],cost[f]) == (2,4)
        assert all(rank[f & st] == 2 for st in star)
        blocks += 1
        choices_here = []
        for D in sides:
            if any(not (f & (1<<i)) for i,t in enumerate(triples) if len(D & t) != 1): continue
            free = [s for s in sides if len(s & D) == 1]
            choices_here.append(free)
            choices += 1
            assert len(free) == 6
            for k in [1,2,3]:
                for marks in combinations(free,k):
                    if k == 3 and max(sum(v in s for s in marks) for v in range(5)) > 2: continue
                    # Three-edge paths, plus paths of two edges with an isolated edge.
                    residual = f
                    for s in marks:
                        residual &= ~side_stars[s]
                    if k == 3 and len(set.union(*map(set, marks))) != 4: continue
                    assert rank[residual] == 2
                    tests += 1
        assert set().union(*choices_here) == set(sides)
    print('five-point old blocks',blocks,'choices',choices,'avoidance tests',tests)


def check_all(n):
    data = prepare(n)
    triples,sides,full,side_stars,star,neighbors,rank,cost = data
    if n == 5: check_large_five(*data)
    def blocks_ok(f):
        while f:
            tail = component = f & -f
            while tail:
                b = tail & -tail
                tail ^= b
                add = f & neighbors[b] & ~component
                tail |= add
                component |= add
            f ^= component
            points = frozenset.union(*(triples[b.bit_length()-1] for b in bits(component)))
            order = len(points)
            tcount = component.bit_count()
            if order == 4 and tcount in (3,4): continue
            if order % 2 == 0 and tcount == comb(order-1,2) and any(component & st == component for st in star): continue
            if order == 5 and tcount >= 8:
                miss = [t for j,t in enumerate(triples) if t <= points and not (component & (1 << j))]
                if len(miss) < 2 or len(miss[0] & miss[1]) == 1: continue
            return False
        return True
    stats = Counter()
    equality = Counter()
    for f in range(1,full+1):
        r = rank[f]
        if not any(rank[f & st] == r for st in star): continue
        stats[r] += 1
        assert cost[f] <= 2*r
        if cost[f] == 2*r:
            equality[r] += 1
            assert blocks_ok(f)
    print('n',n,'families incl empty',full+1,'fan by rank',dict(stats),'equality',dict(equality))


for n in range(3,7): check_all(n)
