from itertools import combinations
from collections import Counter
V=set(range(8))
E=list(combinations(range(8),2))
def check(rows):
    F=[list(combinations([int(x) for x in t],2)) for t in rows.split()]
    assert len(F)==13 and len(set(map(tuple,F)))==13
    L={i:set() for i in range(13)}
    for i,j in combinations(L,2):
        if set(F[i])&set(F[j]):
            L[i].add(j);L[j].add(i)
    seen=set()
    def visit(i,prev):
        assert i not in seen
        seen.add(i)
        return 1+sum(visit(j,i) for j in L[i] if j!=prev)
    sizes=[visit(i,None) for i in L if i not in seen]
    ranks=Counter()
    for r in (3,4):
        for A in combinations(sorted(V),r):
            if r==4 and 0 not in A:continue
            U={e for e in E if len(set(A)&set(e))==1}
            for B in combinations(U,15):
                piv={}
                for t in F:
                    w=set(t)-set(B)
                    while w and min(w) in piv:w ^= piv[min(w)]
                    if w:piv[min(w)]=w
                ranks[len(piv)]+=1
    print(sizes,sorted(ranks.items()),flush=True)
    assert max(ranks)<13 and sum(ranks.values())==616
check("012 016 027 034 056 134 145 157 167 236 245 357 467")
check("014 016 023 045 067 127 135 136 147 236 246 347 567")
