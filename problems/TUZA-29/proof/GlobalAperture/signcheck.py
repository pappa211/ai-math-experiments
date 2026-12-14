"""Small exhaustive checks of the sign convention in rational.md, separate from the proof."""
from itertools import permutations, product, combinations
from math import factorial


def sign(sequence):
    return (-1) ** sum(x > y for x, y in combinations(sequence, 2))


def determinant_coefficient(t, w):
    """Dynamic programming in the determinant expansion."""
    state = {(0,) * (t * t): 1}
    for _ in range(t * w):
        step = {}
        for powers, coefficient in state.items():
            for perm in permutations(range(t)):
                key = list(powers)
                for i, j in enumerate(perm):
                    key[i * t + j] += 1
                if max(key) <= w:
                    key = tuple(key)
                    step[key] = step.get(key, 0) + coefficient * sign(perm)
        state = step
    return state[(w,) * (t * t)]


def test(t, w, groups):
    h = t * w - 1
    labels = sorted({i for A, B in groups for i in A + B})
    D = sorted(tuple(sorted((i, j))) for A, B in groups for i in A for j in B)
    assert len(set(D)) == len(D)
    colors = []

    def new(i):
        colors.append(i)
        return len(colors) - 1

    vertical = []
    for A, B in groups:
        assert len(A) == h and len(B) == t and set(A).isdisjoint(B)
        for _ in range(t):
            C = [new(i) for i in A]
            L = [new(j) for j in B for _ in range(w)]
            vertical.append([(sign(pi), tuple(zip(C, pi))) for pi in permutations(L)])
    for i in labels:
        if not any(i in B for A, B in groups):
            new(i)

    def cocycle(matching):
        assigned = {i: {} for i in labels}
        projection = []
        for u, v in matching:
            i, j = colors[u], colors[v]
            e = tuple(sorted((i, j)))
            if e not in D or e in projection:
                return 0
            projection.append(e)
            assigned[i][j] = u
            assigned[j][i] = v
        order = sign(projection)
        for i in labels:
            used = [assigned[i][j] for j in sorted(assigned[i])]
            omitted, = [x for x, c in enumerate(colors) if c == i and x not in used]
            order *= sign(used + [omitted])
        return order

    pairing = supported = coboundaries = 0
    for terms in product(*vertical):
        matching = sum((m for _, m in terms), ())
        coeff = 1
        for sgn, _ in terms:
            coeff *= sgn
        value = cocycle(matching)
        if not value:
            continue
        pairing += coeff * value
        supported += 1
        exposed = [x for x in range(len(colors)) if all(x not in e for e in matching)]
        for u, v in combinations(exposed, 2):
            if tuple(sorted((colors[u], colors[v]))) in D:
                extended = matching + ((u, v),)
                assert not sum((-1)**k * cocycle(extended[:k] + extended[k+1:]) for k in range(len(extended)))
                coboundaries += 1
    formula = (factorial(w) ** (t * t) * determinant_coefficient(t, w)) ** len(groups)
    print(t, w, groups, 'pairing', pairing, 'formula', formula, 'supported', supported, 'extensions', coboundaries)
    assert abs(pairing) == abs(formula)


if __name__ == '__main__':
    test(2, 1, [([0], [1, 2])])
    test(2, 2, [([0, 1, 2], [3, 4])])
    test(2, 3, [([0, 1, 2, 3, 4], [5, 6])])
    test(3, 1, [([0, 1], [2, 3, 4])])
    test(2, 1, [([2], [7, 4]), ([7], [3, 1]), ([7], [0, 6]), ([3], [2, 5])])
