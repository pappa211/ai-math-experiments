"""Finite check of the local costs in the Petersen graph, using only Python."""
from collections import Counter
from itertools import combinations

vertices = [frozenset(pair) for pair in combinations(range(5), 2)]
edges = tuple((i, j) for i, j in combinations(range(10), 2) if not vertices[i] & vertices[j])
assert len(edges) == 15
assert not any(set(combinations(triple, 2)) <= set(edges)
               for triple in combinations(range(10), 3))

def vc(remaining):
    if not remaining:
        return 0
    return 1 + min(vc(tuple(e for e in remaining if v not in e))
                   for v in remaining[0])

table = Counter()
for k in range(1, 6):
    for matching in combinations(edges, k):
        endpoints = set().union(*matching)
        if len(endpoints) != 2*k:
            continue
        incident = tuple(e for e in edges if e not in matching and endpoints.intersection(e))
        cost = vc(incident)
        assert cost > k
        table[k, cost] += 1
for row in sorted(table):
    print(*row, table[row])
