"""Additional positive witnesses and exactness of the three-unit cost jump."""
from pathlib import Path
from check_subfamily import E, cover, mask, packing13, sides

# Each integer is a 19-pair set missing exactly the indexed triple.
critical = {
    "012": 13516834456780,
    "014": 6686672999714,
    "017": 18556637166994,
    "019": 5270575264970,
    "024": 21598520352401,
    "025": 13258879022433,
    "036": 21597413318289,
    "049": 18561275106453,
}

def shift(t, i):
    return ''.join(sorted(str((int(v) + i) % 9) if v != '9' else '9' for v in t))

def main():
    if not __debug__:
        raise SystemExit("Do not disable assertions")
    H = sorted({shift(t,i) for t in critical for i in range(9)})
    assert len(H) == 66
    with Path(__file__).with_name("10725.cert").open() as f:
        assert f.readline().split() == H
    for t,S in critical.items():
        assert 0 <= S < (1 << len(E)) and S.bit_count() == 19
        assert [u for u in H if not S & mask(sides(u))] == [t]
    assert cover(H,19) is None
    print('All 66 single deletions lower the cost to 19.')

    J = [t for t in H if '9' not in t or '0' in t or '1' in t]
    assert len(J) == 55
    P = "027 038 049 056 128 136 147 159 246 357 458 678".split()
    assert set(P) <= set(J)
    assert len(P) == 12 and len({e for t in P for e in sides(t)}) == 36
    assert packing13(J) is None
    assert cover(J,16) is None
    S = cover(J,17)
    assert S is not None and len(S) == 17
    assert all(any(E[e] in S for e in sides(t)) for t in J)
    print('PASS  A 55-triple subfamily has rank 12 and cost 17.')

if __name__ == "__main__":
    main()
