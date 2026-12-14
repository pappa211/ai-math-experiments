"""Small check of the mixed extension/avoidance witnesses in the existing doubled certificates."""
from itertools import combinations
from pathlib import Path
import json

q = {1, 2, 4, 8, 9, 13, 15, 16}
witness = {1: 4, 2: 1, 4: 2, 8: 1, 9: 2, 13: 1, 15: 2, 16: 1}
packs = json.loads((Path(__file__).resolve().parents[2] / 'proof/Free/double.json').read_text())
edges = {e for e in combinations(range(34), 2) if (e[0] // 2 - e[1] // 2) % 17 in q}
if set(witness) != q or len(edges) != 272:
    raise ValueError('base parameters')
for step, key in witness.items():
    pack = packs[str(key)]
    used = set()
    found = []
    for tri in pack:
        if len(tri) != 3 or len(set(tri)) != 3:
            raise ValueError('wrong triangle')
        for edge in combinations(sorted(tri), 2):
            if edge not in edges or edge in used:
                raise ValueError('edge conflict')
            used.add(edge)
        if 0 in tri and 2 not in tri and {v // 2 for v in tri} == {0, step, 2*step % 17}:
            found.append(tri)
    if (0, 2) in used or len(edges - used) != 8 or not found:
        raise ValueError('mixed witness missing')
    print('step', step, 'packing', key, 'triangle', found[0])
