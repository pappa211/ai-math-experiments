"""Independent finite checks for the two local multiplicity theorems.

Python 3.10+ standard library. Vertices are numbered from zero. A clique
is a sorted tuple of vertices. Its sides are sorted pairs. No solver,
network or third-party code is used.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from pathlib import Path
from fractions import Fraction
import json


def check(value, reason):
    if not value:
        raise ValueError(reason)


def sides(group):
    return set(combinations(sorted(group), 2))


def pairs(rows):
    return {tuple(sorted(e)) for e in rows}


def faces(n, g, size=3):
    # Test every vertex tuple directly. Stop at the first missing side.
    return [t for t in combinations(range(n), size)
            if all(e in g for e in combinations(t, 2))]


def inspect(n, g):
    check(all(0 <= x < y < n for x, y in g), "edge labels")
    ts, fours = faces(n, g), faces(n, g, 4)
    inc = {e: [] for e in sorted(g)}
    for i, t in enumerate(ts):
        for e in sides(t):
            inc[e].append(i)
    counts = {e: len(rows) for e, rows in inc.items()}
    # Merge components at repeated sides.
    components = list(range(len(ts)))
    for group in inc.values():
        labels = {components[i] for i in group}
        if len(labels) > 1:
            components = [min(labels) if c in labels else c for c in components]
    data = dict(n=n, m=len(g), triangles=len(ts), fours=fours,
                multiplicities=sorted(Counter(counts.values()).items()),
                components=len(set(components)))
    return ts, counts, data


def verify_packing(ts, packing, size):
    p = sorted(tuple(sorted(t)) for t in packing)
    check(len(p) == size and set(p) <= set(ts) and
          len(set().union(*(sides(t) for t in p))) == 3*size, "packing certificate")
    return p


def verify_cover(ts, g, cover):
    c = set(cover)
    check(c <= g and all(sides(t) & c for t in ts), "cover certificate")
    return sorted(c)


def small(n, g, optimum):
    ts, counts, data = inspect(n, g)
    # Independent sets in the triangle conflict graph. At iteration i
    # we have all packings drawn from exactly the first i triangles.
    masks = [0]
    for i, t in enumerate(ts):
        forbidden = sum(1 << j for j in range(i) if len(set(t) & set(ts[j])) >= 2)
        masks += [mask | (1 << i) for mask in masks if not (mask & forbidden)]
    win = max(masks, key=int.bit_count)
    p = [t for i, t in enumerate(ts) if win & (1 << i)]
    # Layered shortest paths in the graph of covered subfamilies. A step
    # adds the incidence column of any graph edge, regardless of order.
    columns = {sum(1 << i for i, t in enumerate(ts) if set(e) <= set(t)): e
               for e in sorted(g)}
    full = (1 << len(ts)) - 1
    queue, seen, layers = {0: ()}, {0}, []
    while full not in queue:
        layers.append(len(queue))
        nxt = {}
        for mask, path in queue.items():
            for col, e in columns.items():
                new = mask | col
                if new not in seen:
                    nxt[new] = path + (e,)
                    seen.add(new)
        check(nxt, "cover not reached")
        queue = nxt
    c = queue[full]
    check((len(p), len(c)) == optimum, "optima")
    data.update(nu=len(p), tau=len(c), packing=verify_packing(ts, p, len(p)),
                cover=verify_cover(ts, g, c), packings=len(masks), levels=layers)
    check(max(counts.values(), default=0) <= 3, "small cap")
    return data


def wheel(rim, hub):
    return pairs(zip(rim, rim[1:]+rim[:1])) | pairs((x, hub) for x in rim)


def small_graphs():
    s, z = 0, 10
    left, right = sides((s, 1, 2, 3)), sides((s, 4, 5, 6))
    g = left | right | {(s, z)}
    for i in range(1, 4):
        g.update(pairs((7+i-1, x) for x in [s, i, i+3, z]))
    data = small(11, g, (5, 7))
    check(data["fours"] == [(0, 1, 2, 3), (0, 4, 5, 6)] and not left & right, "two cliques")
    deletions = []
    for e, f in product(sorted(left), sorted(right)):
        d = small(11, g - {e, f}, (5, 5))
        check(d["components"] == 1 and not d["fours"] and
              2 + 353*d["nu"]//177 == 11 > 2*data["nu"], "minimum deletion")
        deletions.append(dict(removed=[e, f], result=d))
    check(len(deletions) == 36, "deletion count")
    core = sides(range(4))
    g = core.copy()
    for port, u in [(1, 4), (2, 10)]:
        g.update(wheel(list(range(u, u+5)), u+5))
        g.update({(0, u), (0, u+1), (port, u)})
    whole = small(16, g, (7, 9))
    rest = small(16, g-core, (6, 6))
    check(whole["fours"] == [tuple(range(4))] and not rest["fours"], "wheel cliques")
    check(whole["tau"]-rest["tau"] > 2*(whole["nu"]-rest["nu"]), "marginal bound")
    return dict(two=data, deletions=deletions, wheel=whole, stripped=rest)


def partite_base():
    # The nonzero squares modulo 17, symmetric under negation.
    steps = {i*i % 17 for i in range(1, 17)}
    g = {(x, y) for x, y in combinations(range(51), 2)
         if x//17 != y//17 and (x-y) % 17 in steps}
    p = {(i, 17+(i+d) % 17, 34+(i+2*d) % 17) for i in range(17) for d in steps}
    check(len(g) == 408 and len(p) == 136 and set().union(*map(sides, p)) == g, "partition")
    return g, p


def dense(n, g, expected):
    ts, b, data = inspect(n, g)
    check((len(g), len(ts), len(data["fours"])) == expected and
          min(b.values()) >= 1 and data["components"] == 1, "modular graph")
    high = {e for e in g if e[1] < 51 and b[e] >= 3}
    minimum = min(sum(x in e for e in high) for x in range(51))
    inside = sum(y < 51 for x, y in g)
    check(minimum >= 4 and Fraction(2*inside, 51) > Fraction(25, 2)+Fraction(2, 56775),
          "initial high-overlap subgraph and induced density")
    data.update(internal=inside, minimum=minimum)
    return ts, b, data


def graph_a():
    base, _ = partite_base()
    omit = {(18, 50), (21, 36), (0, 19), (0, 21), (3, 35), (0, 38), (0, 50), (33, 49),
            (19, 34), (22, 37), (1, 20), (1, 22), (4, 36), (1, 39), (1, 34), (17, 50)}
    check(len(omit) == 16 and omit <= base, "sixteen deletions")
    g = (base-omit) | {(0, 3), (1, 4)}
    ts, b, data = dense(51, g, (394, 372, 2))
    check(data["fours"] == [(0, 3, 18, 36), (1, 4, 19, 37)] and max(b.values()) == 3 and
          all(b[e] == 3 for f in data["fours"] for e in sides(f)), "A contacts")
    check(large_packing(ts, 127) is None, "A upper bound")
    data.update(nu=126, packing=verify_packing(ts, large_packing(ts, 126), 126))
    return data


def graph_b(three):
    g, p = partite_base()
    if three:
        hubs, rim, center = [(0, 42), (1, 43), (2, 44)], [18, 36, 60, 61, 62], 63
        g -= {(i, 17+i+d) for i in range(3) for d in [1, 2, 4, 8]}
        p = {t for t in p if sides(t) <= g}
        check(len(p) == 124, "old packing")
        attach = [(i, 51+3*i+j, c, 34+(i+off) % 17)
                  for i, c in hubs for j, off in enumerate((2, 4, 16))]
        expected, target = (432, 395, 0), 135
    else:
        hubs, rim, center = [(0, 18)], [0, 36, 57, 58, 59], 60
        g.discard((18, 36))
        p = {t for t in p if sides(t) <= g}
        attach = [(0, j, 18, j+1) for j in [51, 53, 55]]
        expected, target = (428, 416, 0), 140
    old = g.copy()
    tags = set()
    for i, v, h, end in attach:
        g.update(pairs([(i, v), (v, h), (v, end), (i, end)]))
        p.add(tuple(sorted([i, v, end])))
        tags.add((i, v))
    g.update(wheel(rim, center))
    p.update([(rim[1], rim[2], center), (rim[3], rim[4], center)])
    ts, b, data = dense(center+1, g, expected)
    heavy = {e for e in g if b[e] > 3}
    check(heavy == set(hubs) and all(b[e] == 5 for e in hubs) and
          len(set().union(*map(set, hubs))) == 2*len(hubs), "heavy edges")
    check(not set().union(*map(sides, p)) & heavy, "simultaneous avoidance")
    wheel_faces = [t for t in ts if center in t]
    check(len(wheel_faces) == 5 and all(len(set(t) & set(rim)) == 2 for t in wheel_faces),
          "at most two by the five spokes")
    other = set(ts)-set(wheel_faces)
    if three:
        ab = {(x, y) for x, y in old if x < 17 <= y < 34}
        check(len(ab) == 124 and len(tags) == 9 and
              all(len(sides(t) & (ab | tags)) == 1 for t in other), "124 + 9")
        bound = len(ab | tags) + len(rim)//2
    else:
        check(len(old) == 407 and len(tags) == 3 and
              all(sides(t) <= old or sides(t) & tags for t in other), "407 edges and 3 pairs")
        bound = len(old)//3 + len(tags) + len(rim)//2
    check(bound == target, "packing upper bound")
    data.update(nu=bound, packing=verify_packing(ts, p, bound), heavy=hubs)
    if three:
        rt, rb, res = inspect(64, g-heavy)
        check(len(rt) == 380 and set(rt) == {t for t in ts if not sides(t) & heavy}
              and p <= set(rt) and max(rb.values()) <= 3 and res["components"] == 1
              and list(rb.values()).count(0) == 9, "residual")
        check(3+353*bound//177 == 272 > 270 == 2*bound, "conditional estimate")
        data["residual"] = res
    return data


def large_packing(ts, target):
    # Split off the only two same-part edges. Once their use has
    # been decided, every remaining triangle uses each part once.
    at = [0]*51
    through = {}
    for i, t in enumerate(ts):
        for v in t:
            at[v] |= 1 << i
        for e in sides(t):
            through[e] = through.get(e, 0) | (1 << i)
    conflict = [0]*len(ts)
    for i, t in enumerate(ts):
        for e in sides(t):
            conflict[i] |= through[e]
    special = [(0, 3), (1, 4)]
    start = ((1 << len(ts))-1) & ~(through[special[0]] | through[special[1]])

    def bits(mask):
        while mask:
            low = mask & -mask
            yield low.bit_length()-1
            mask ^= low

    @lru_cache(maxsize=100000)
    def link(mask):
        # Cardinality and intersection of all largest compatible
        # subsets among triangles incident to one fixed vertex.
        if not mask:
            return 0, 0
        bit = mask & -mask
        x, s = link(mask ^ bit)
        y, t = link(mask & ~conflict[bit.bit_length()-1])
        if x > y+1:
            return x, s
        if x < y+1:
            return y+1, t | bit
        return x, s & t

    def solve(mask, k):
        if k == 0:
            return []
        forced = 0
        for part in (2, 1, 0):
            bound, required = 0, 0
            for v in range(17*part, 17*part+17):
                size, common = link(mask & at[v])
                bound += size
                required |= common
            if bound < k:
                return None
            if bound == k:
                forced |= required
        if forced:
            for i in bits(forced):
                if (conflict[i] & forced).bit_count() > 1:
                    return None
                mask &= ~conflict[i]
            r = solve(mask, k-forced.bit_count())
            return list(bits(forced))+r if r is not None else None
        # Try a low-incidence remaining edge and all its options.
        choices = min((mask & e for e in through.values() if mask & e), key=int.bit_count)
        for i in bits(choices):
            r = solve(mask & ~conflict[i], k-1)
            if r is not None:
                return [i]+r
        return solve(mask & ~choices, k)

    for a, b in product(*[list(bits(through[e]))+[None] for e in special]):
        chosen = [i for i in (a, b) if i is not None]
        if len(chosen) == 2 and conflict[a] & (1 << b):
            continue
        remaining = start
        for i in chosen:
            remaining &= ~conflict[i]
        res = solve(remaining, target-len(chosen))
        if res is not None:
            return [ts[i] for i in chosen+res]
    return None


def other_examples():
    steps = {0, 1, 3}
    g, p = set(), set()
    for i in range(7):
        for d in steps:
            a, b, c = 3*i, 21+3*((i+d) % 7), 42+3*((i+2*d) % 7)
            for x, y in product(range(3), repeat=2):
                t = (a+x, b+y, c+(x+y) % 3)
                p.add(t)
                g.update(sides(t))
    ts, mult, d = inspect(63, g)
    check(len(g) == len(ts) == 567 and set(mult.values()) == {3} and not d["fours"]
          and {sum(v in e for e in g) for v in range(63)} == {18}, "blow-up")
    d.update(nu=len(g)//3, packing=verify_packing(ts, p, len(g)//3))
    rows = []
    for k in range(1, 9):
        g = {(0, 1)}
        spine, alt, cover = [], [], []
        for i in range(1, k+1):
            x, y = 2*i, 2*i+1
            g.update({(0, x), (1, x), (0, y), (x, y)})
            spine.append((0, 1, x))
            alt.append((0, x, y))
            cover.append((0, x))
        ts, mult, a = inspect(2*k+2, g)
        check(not a["fours"] and set(ts) == set(spine + alt) and mult[0, 1] == k, "spine")
        a.update(packing=verify_packing(ts, alt, k), other=verify_packing(ts, [spine[0]]+alt[1:], k),
                 cover=verify_cover(ts, g, cover), nu=k, tau=k)
        rows.append(a)
    g = {(0, 1)} | set(product([0, 1], range(2, 6)))
    ts, mult, book = inspect(6, g)
    check(not book["fours"] and mult[0, 1] == len(ts) == 4, "plain book")
    book.update(nu=1, tau=1, packing=verify_packing(ts, [ts[0]], 1),
                cover=verify_cover(ts, g, [(0, 1)]))
    return dict(blowup=d, spines=rows, book=book)


def compute():
    return dict(small=small_graphs(), A=graph_a(), B=graph_b(True),
                one=graph_b(False), other=other_examples())


if __name__ == "__main__":
    result = compute()
    witness = Path(__file__).with_name("witnesses.json")
    check(json.loads(json.dumps(result)) == json.loads(witness.read_text()), "saved witnesses")
    print("PASS 36 deletions, wheel, books, blow-up, modular graphs and witnesses")
    for key in ("A", "one", "B"):
        print(key, {k: v for k, v in result[key].items() if k != "packing"})
