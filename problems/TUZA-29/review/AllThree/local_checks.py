"""Small local checks only. The global simultaneous argument is in audit.md."""
from itertools import combinations, chain


def subsets(items):
    items = tuple(items)
    return (frozenset(s) for size in range(len(items) + 1)
            for s in combinations(items, size))


def edges(vertices):
    return frozenset(map(frozenset, combinations(vertices, 2)))


def faces(vertices, graph):
    return tuple(edges(face) for face in combinations(vertices, 3) if edges(face) <= graph)


def packable(triangles, used=frozenset()):
    available = [f for f in triangles if not f & used]
    return max(len(p) for p in subsets(available) if len(frozenset().union(*p)) == len(p) * 3)


def covers(triangles, purchases):
    return all(purchases & t for t in triangles)


def star(occupied):
    return not occupied or bool(frozenset.intersection(*occupied))


def single_checks():
    q = frozenset('abcd')
    e = edges(q)
    f = faces(q, e)
    for t in e:
        assert covers(f, {t, q - t})
    counts = {}
    for occupied in subsets(e):
        k = len(occupied)
        l = packable(f, occupied)
        assert l == int(star(occupied))
        counts[k, l] = counts.get((k, l), 0) + 1
        if l == 1:
            if k > 0:
                for center in frozenset.intersection(*occupied):
                    for t in e:
                        assert len({s for s in e - {t, q - t} if center not in s}) == 2
            continue
        if k not in (2, 3):
            assert 2 * l - 2 + k / 2 >= 0
            continue
        critical = [t for t in occupied if star(occupied - {t})]
        assert len(critical) in ((2,) if k == 2 else (2, 3))
        for t in critical:
            reserved = occupied - {t}
            assert any(t in face and not face & reserved for face in f)
            if k == 2:
                assert q - t in reserved
                for incoming in e - occupied:
                    assert star(reserved | {incoming})
                    assert len([s for s in e - occupied
                                if not star(reserved | {incoming, s})]) <= 2
            else:
                c, = frozenset.intersection(*reserved)
                d, = q - t - {c}
                dangerous = {s for s in e - occupied if not star(reserved | {s})}
                assert dangerous == {frozenset([a, d]) for a in t}
    for t, s in combinations(e, 2):
        if t & s:
            assert len([u for u in e - {t, s, q - t} if not star({t, s, u})]) == 2
        else:
            assert s == q - t
    print('Single block counts by (occupied, rank)', sorted(counts.items()))


def double_checks():
    q = frozenset('abcde')
    core = frozenset('abc')
    e = edges(q) - {frozenset('de')}
    f = faces(q, e)
    assert len(f) == 7
    spokes = e - edges(core)
    covers3 = [{core - {c}, frozenset([c, 'd']), frozenset([c, 'e'])} for c in core]
    assert all(covers(f, bought) for bought in covers3)
    assert all(sum(s in bought for bought in covers3) == 1 for s in spokes)
    allowed = [frozenset([a, b]) for a, b in combinations(spokes, 2) if not a & b]
    counts = {}
    for occupied in subsets(spokes):
        k = len(occupied)
        l = packable(f, occupied)
        counts[k, l] = counts.get((k, l), 0) + 1
        assert l == 1 + int(any(occupied <= p for p in allowed))
        if l == 1:
            assert k >= 2 and k / 2 - 1 >= (k >= 4)
            continue
        for p in allowed:
            if not occupied <= p:
                continue
            if k == 0:
                assert any(len(spokes - p - bought) == 2 for bought in covers3)
            else:
                for bought in covers3:
                    assert len(spokes - p - bought) / 2 <= 1 + k / 2
    print('Double block counts by (occupied, rank)', sorted(counts.items()))


if __name__ == '__main__':
    single_checks()
    double_checks()
    q = frozenset('abcde')
    f = faces(q, edges(q))
    assert packable(f) == 2
    assert covers(f, edges('abc') | {frozenset('de')})
    print('All local assertions passed.')
