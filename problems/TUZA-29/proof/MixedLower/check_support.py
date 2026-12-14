"""Private deterministic check of the K4 support example in support.md."""
from itertools import combinations, product, count
from collections import Counter

def pairs(vertices):
    return {tuple(sorted(pair)) for pair in combinations(vertices, 2)}

supply = count(4)
cliques = [tuple(range(4))]
cover = {(0, 1), (1, 2), (2, 3)}
base_triangles = set()

def module(center, tips):
    parts = [[center], [], [], []]
    for vertex, part in tips:
        parts[part].append(vertex)
    for part in parts:
        assert len(part) <= 3
        while len(part) < 3:
            part.append(next(supply))
    for left, right in ((0,1), (2,3)):
        cover.update(tuple(sorted(edge)) for edge in product(parts[left], parts[right]))
    for x, y in product(range(3), repeat=2):
        cliques.append(tuple(part[i % 3] for part, i in zip(parts, (x,y,x+y,x-y))))
    for triple in combinations(parts, 3):
        base_triangles.update(tuple(sorted(t)) for t in product(*triple))

columns = list(product((2,3), repeat=2))
for u, v in ((0,1), (1,2)):
    tips = {(i,j): next(supply) for i in range(2) for j in columns}
    for i in range(2):
        module(u, [(tips[i,j], 5-j[i]) for j in columns])
    for j in columns:
        module(v, [(tips[i,j], 2+i) for i in range(2)])
    # All 3^6 orientations at module minimum force uv.
    for rotation in product((1,2,3), repeat=6):
        assert any(rotation[i] != 5-j[i] and rotation[2+k] != 2+i
                   for i in range(2) for k,j in enumerate(columns))

n = next(supply)
edges = Counter(e for cl in cliques for e in pairs(cl))
assert len(cliques) == 109 and len(edges) == 654 and max(edges.values()) == 1
assert len(cover) == 219 and cover <= edges.keys()
triangles = {t for t in combinations(range(n), 3) if pairs(t) <= edges.keys()}
assert all(1 <= len(pairs(t) & cover) <= 2 for t in triangles)
support = {tuple(sorted(t)) for cl in cliques for t in combinations(cl, 3)}
assert len(support) == 436 and support <= triangles
loads = Counter(e for t in support for e in pairs(t))
assert set(loads.values()) == {2} and edges.keys() == loads.keys()
connector = next(t for t in triangles if t[:2] == (0,1) and t[2] >= 4)
packing = [connector]
for cl in cliques:
    packing.append(next(t for t in combinations(cl, 3) if not pairs(t) & pairs(connector)))
assert len(packing) == 110 and len(set().union(*(pairs(t) for t in packing))) == 330
print(dict(vertices=n,edges=len(edges),triangles=len(triangles),cover=len(cover),
           fractional=len(support)//2,support_rank=len(cliques),packing=len(packing)))
