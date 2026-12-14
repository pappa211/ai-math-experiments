"""Exact private verification of the 18-vertex obstruction, using only stdlib."""
from collections import Counter
from itertools import combinations, combinations_with_replacement


def edges_of(vertices):
    return {frozenset(e) for e in combinations(vertices, 2)}


def copy_of(word, second):
    return frozenset(ch.upper() if second and ch not in 'au' else ch for ch in word)


def verify():
    words = "stb sbc scd sda sta tfb fbg fgh fhu tuf tau".split()
    given = {copy_of(word, second) for second in (False, True) for word in words}
    vertices = sorted(set.union(*(set(t) for t in given)))
    edges = set.union(*(edges_of(t) for t in given))
    assert len(vertices) == 18 and len(edges) == 39
    assert not any(edges_of(t) <= edges for t in combinations(vertices, 4))
    triangles = [frozenset(t) for t in combinations(vertices, 3) if edges_of(t) <= edges]
    assert len(triangles) == 22 and set(triangles) == given
    rows = [edges_of(t) for t in triangles]
    uses = Counter(e for row in rows for e in row)
    assert max(uses.values()) == 2
    assert sum(v == 2 for v in uses.values()) == 27
    ordinary = {copy_of(word, second) for word in "au tb sc sa fg fu".split()
                for second in (False, True)}
    assert len(ordinary) == 11 and all(row & ordinary for row in rows)
    assert len(ordinary) * max(uses.values()) == len(rows)

    # All independent sets are produced exactly once in increasing row order.
    packings = []
    k = 0

    def extend(indices, covered, start):
        nonlocal k
        if len(indices) > k:
            k = len(indices)
            packings.clear()
        if len(indices) == k:
            packings.append((indices, covered))
        for i in range(start, len(rows)):
            if covered.isdisjoint(rows[i]):
                extend(indices + (i,), covered | rows[i], i + 1)

    extend((), set(), 0)
    assert k == 9
    cmin = min(len(ep & eq) for (_, ep), (_, eq)
               in combinations_with_replacement(packings, 2))
    assert cmin == 15
    winners = 0
    for (p, ep), (q, eq) in combinations_with_replacement(packings, 2):
        common = ep & eq
        if len(common) != cmin:
            continue
        winners += 1
        assert set(p).isdisjoint(q)
        assert not any(rows[i] <= eq for i in p)
        assert not any(rows[i] <= ep for i in q)
        missed = [row for row in rows if row.isdisjoint(common)]
        assert len(missed) == 4
        assert all(x.isdisjoint(y) for x, y in combinations(missed, 2))
        cover = common | {next(iter(row)) for row in missed}
        assert len(cover) == 19 and all(row & cover for row in rows)
    assert winners > 0
    print("K4-free, 18 vertices, 39 edges, 22 triangles")
    print(f"k={k} maximum_packings={len(packings)} optimal_unordered_pairs={winners}")
    print("minimum_c=15 maximum_b_at_minimum_c=0")
    print("minimum_cover_with_C_for_each_optimal_pair=19 2k=18 ordinary_tau=11")


if __name__ == "__main__":
    verify()

