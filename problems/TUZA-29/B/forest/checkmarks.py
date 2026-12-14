"""Direct tiny checks, independent of the discovery algorithms."""
from itertools import combinations,product
def pairs(T):
    return {''.join(p) for p in combinations(T,2)}
def forest(X):
    X=set(X)
    while X:
        leaf=next((e for e in X if sum(bool(pairs(e)&pairs(f)) for f in X)<=2),None)
        if leaf is None:return False
        X.remove(leaf)
    return True
def check(H,C,T):
    H=H.split(); C=C.split()
    S=set().union(*map(pairs,H))
    assert len(pairs(T)-S)==1
    assert all(pairs(t)&set(C) for t in H)
    assert not any(all(pairs(t)&set(K) for t in H) for K in combinations(S,len(C)-1))
    valid=[F for F in product(*[[t for t in H if c in pairs(t)] for c in C]) if len(set(F))==len(F) and forest(F)]
    assert valid and not any(forest(F+(T,)) for F in valid)
    unlabelled=[F for F in combinations(H,len(C)) if forest(F+(T,))]
    print(C,T,'legal assignments',len(valid),'unlabelled augmented',len(unlabelled))
check('023 024 025 026 035 036 056 235 236 245 246 356','03 04 25 26 56','234')
check('013 014 034 036 045 056 145 156 346','01 06 34 45 56','356')
