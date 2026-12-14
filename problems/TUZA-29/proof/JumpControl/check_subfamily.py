"""Standalone check of the rank-one drop for the 73-face ten-vertex family."""
from itertools import combinations
from functools import cache

V = "0123456789"
H = """012 013 015 016 018 019 023 024 025 026 034 037 038 039 046 047 048
056 057 058 059 068 078 079 124 127 128 129 134 136 137 145 147 148
156 159 167 169 178 189 235 237 239 245 248 257 258 267 268 269 278
279 345 346 348 357 358 359 367 368 369 459 467 468 469 479 489 567
568 579 589 678 689""".split()
J = """012 013 015 019 023 024 025 026 034 037 038 039 046 047 048 057 058
059 068 078 124 127 128 129 134 137 145 147 148 167 235 237 239 245
248 257 267 269 278 279 345 346 348 357 358 367 368 369 459 467 468
469 479 567 568 579 678""".split()
E = [''.join(e) for e in combinations(V, 2)]
def sides(t):
    return tuple(E.index(''.join(e)) for e in combinations(t, 2))
def mask(a):
    return sum(1 << e for e in a)
def bits(a):
    while a:
        x = a & -a
        yield x.bit_length() - 1
        a -= x

def cover(F, k):
    """Branch on a face, which must be met by one of its three sides."""
    parts = [sides(t) for t in F]
    stars = [mask(i for i,t in enumerate(parts) if e in t) for e in range(45)]
    @cache
    def test(active,k):
        if not active:
            return ()
        degrees = [(active & a).bit_count() for a in stars]
        if sum(sorted(degrees,reverse=True)[:k]) < active.bit_count():
            return None
        def score(i):
            a,b,c=parts[i]
            return degrees[a]+degrees[b]+degrees[c]
        i = min(bits(active),key=score)
        for e in sorted(parts[i],key=degrees.__getitem__,reverse=True):
            witness = test(active & ~stars[e], k-1)
            if witness is not None:
                return (E[e],)+witness
        return None
    ans=test((1<<len(F))-1,k)
    print(len(F), 'faces, cost at most',k,'?',ans,test.cache_info(),flush=True)
    test.cache_clear()
    return ans

def matchings(vertices):
    if not vertices:
        yield 0
        return
    a = min(vertices)
    for b in vertices-{a}:
        for rest in matchings(vertices-{a,b}):
            yield rest | (1<<E.index(a+b))

def leaves():
    # In K10 a 13-packing leaves six unused pairs. All ten unused
    # degrees are odd, so they are 3,1,...,1, a claw and three edges.
    for center in V:
        for tips in combinations(sorted(set(V)-{center}),3):
            claw=mask(E.index(''.join(sorted((center,t)))) for t in tips)
            for rest in matchings(set(V)-{center}-set(tips)):
                yield claw|rest

def packing13(F):
    parts = [mask(sides(t)) for t in F]
    stars = [[t for t in parts if t>>i&1] for i in range(45)]
    # All remaining pairs must belong to a chosen face. Enumerate the
    # possibilities for a side of minimum static multiplicity.
    order = sorted(range(45),key=lambda e:len(stars[e]))
    @cache
    def decompose(pairs):
        if not pairs:
            return ()
        e=next(i for i in order if (pairs>>i)&1)
        for t in stars[e]:
            if pairs&t==t:
                witness=decompose(pairs^t)
                if witness is not None:
                    return (F[parts.index(t)],)+witness
        return None
    unused=set(leaves())
    assert len(unused)==12600
    for leave in sorted(unused):
        ans=decompose(((1<<45)-1)^leave)
        if ans is not None:
            break
    print(len(F),'faces, packing of 13?',ans,decompose.cache_info(),flush=True)
    decompose.cache_clear()
    return ans

if __name__=='__main__':
    if not __debug__:
        raise SystemExit('Do not disable assertions')
    assert len(set(H))==len(H)==73 and len(set(J))==len(J)==57 and set(J)<set(H)
    assert all(len(t)==3 and sorted(set(t))==list(t) and set(t)<=set(V) for t in H)
    witness="015 026 038 129 134 167 245 278 357 369 468 479".split()
    assert set(witness)<=set(J) and len({e for t in witness for e in sides(t)})==36
    assert packing13(J) is None
    assert packing13(H) is not None
    assert cover(J,17) is None
    assert cover(J,18) is not None
    assert cover(H,19) is None
    # The internal pairs of a 5+5 partition cover H.
    assert all(any((e[0]<'5')==(e[1]<'5') for e in combinations(t,2)) for t in H)
    print("PASS  H has rank 13 and cost 20. J has rank 12 and cost 18.")
