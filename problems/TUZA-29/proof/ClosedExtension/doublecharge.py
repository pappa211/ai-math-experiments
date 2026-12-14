"""Local symbolic experiment, full old four-set version."""
from itertools import product,combinations as comb
from collections import Counter
def labels(L,base):
    if not L:
        yield ()
        return
    for z in range(base+1):
        for t in labels(L-1,max(base,z+1)): yield (z,)+t
def sides(u,t):return [{u,t},{u^1,t}]
def may_add(B,S):
    return len({i//2 for i in S if i<6})==len([i for i in S if i<6]) and all(len(b&S)<2 for b in B)
def forbid(B,idx,v,a,b):
    """x idx,v between i and j, pages at i with tip a and at j with tip b"""
    if a==v or b==idx or (a==v^1 and b==idx^1):return True
    P=sides(idx,a)
    Q=sides(v,b)
    X={idx,v}
    if a==b:
        T={idx,v,a}
        return any(T<=b for b in B) or may_add(B,T)
    return any((any(P1|Q1==b for b in B) or may_add(B,P1|Q1)) and len(P1|Q1)==4 for P1,Q1 in product(P,Q))
def may_obstruct(B,E):
    S=[]
    for b in B:
        marks=[edge for edge in E if edge<=b]
        if marks and not set.intersection(*marks):return True
    for d in [2,3]:
        for sub in comb(E,d):
            support=set.union(*sub)
            if len(support)>5 or not may_add(B,support):continue
            # two disjoint in a four-set, or at least 3 in a five-set
            if d==2 and len(support)==4:return True
            if d==3 and not (len(support)==4 and not set.intersection(*sub)):return True
    return False
def run():
    for k in (2,3,4):
        for (t,s,y,r) in labels(4,6):
            if t in {0,1,2,3} or s in {0,1,2,3} or t==s:continue
            if y in {0,1,k,k^1} or r in {0,1,k,k^1} or y==r:continue
            if k<4 and max(4,4 in (t,s,y,r)) and (4 in (t,s,y,r) or 5 in (t,s,y,r)):continue
            for m in (0,1):
                B=[{0,2,t,s},{m,k,y,r}]
                if not may_add(B[:1],B[1]):continue
                for a,b in product((2,s),(k,r)):
                    paid=[{0,a},B[0]-{0,a},{m,b},B[1]-{m,b}]
                    if any(z in paid for z in sides(0,t)+sides(2,s)+sides(0,y)+sides(k,r)):continue
                    for q,j,l in product((0,1),(2,3),(k,k^1)):
                        E=[{q,j},{1-q,l}]
                        if any(e in paid for e in E):continue
                        I={t,a,y,b}
                        J={s} if k>=4 else {s,r}
                        K={r} if k>=4 else {s,r}
                        if any(not forbid(B,q,j,d,f) for d,f in product(I,J)):continue
                        if any(not forbid(B,1-q,l,d,f) for d,f in product(I,K)):continue
                        if k<4 and j!=l:continue
                        if k>=4:
                            TEST=E+sides(2,s)+sides(k,r)
                            if len(set(map(frozenset,TEST)))==6 and not may_obstruct(B,TEST):continue
                        yield B,a,b,E,t,s,y,r
if __name__=="__main__":
    sols=list(run())
    print(len(sols))
    for sol in sols[:50]:print(sol)
