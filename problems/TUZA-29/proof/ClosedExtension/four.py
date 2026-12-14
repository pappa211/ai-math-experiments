"""Local screening experiment only, full old four-sets version."""
from itertools import combinations as comb,product,permutations
from collections import Counter
V=range(4)
pairs=list(comb(V,2))
def possible(A):
    for i,j in pairs:
        I,J=set(A[i])-{j},set(A[j])-{i}
        if not any(a!=b for a in I for b in J): continue
        for u,v in product([i,i+4],[j,j+4]):
            if u!=i and i in A[j]: continue
            if v!=j and j in A[i]: continue
            if I&J and (u==i)!=(v==j):continue
            if len(I&J)>1 and u!=i: continue
            yield (u,v)
def survive(A,e,C):
    u,v=e;i,j=u%4,v%4
    if v==j and u==i and i^j==C:return False
    return any(a!=b and a^i!=C for a in A[i] if a!=j for b in A[j] if b!=i)
def charge(A,e,C):
    if not survive(A,e,C):return True
    return any(u>=4 and len(A[u%4])>=2 and ((u%4)^C) in A[u%4] for u in e)
def augment(A,edges):
    P=sorted({u%4 for edge in edges for u in edge})
    if len({u for edge in edges for u in edge})<4: return False
    marksB=[{u,v} for u,v in edges if max(u,v)<4]
    outside=[{u,v} for u,v in edges if max(u,v)>=4]
    for ports in comb(P,len(P)-1):
        for tips in product(*(A[i] for i in ports)):
            b=marksB+[{i,t} for i,t in zip(ports,tips)]
            z=outside+[{i+4,t} for i,t in zip(ports,tips)]
            if len({tuple(sorted(p)) for p in b})<len(b) or len({tuple(sorted(p)) for p in z})<len(z):continue
            if not set.intersection(*b):continue
            if conflict(z):continue
            return True
    for tips in product(*(A[i] for i in P)):
        b=marksB+[{i,t} for i,t in zip(P,tips)]
        z=outside+[{i+4,t} for i,t in zip(P,tips)]
        if len({tuple(sorted(p)) for p in b})<len(b) or len({tuple(sorted(p)) for p in z})<len(z):continue
        if conflict(z):continue
        return True
    return False
def conflict(z):
    for num in [2,3]:
        for piece in comb(z,num):
            w=set.union(*piece)
            if len(w&set(V))>1 or len({u%4 for u in w})<len(w):continue
            if num==3 or not set.intersection(*piece):return True
    return False
def gen():
    N=list(permutations(V))
    seen=set()
    for k in range(4096):
        A=tuple(tuple(i^j for j in range(1,4) if (k>>(i*3+j-1))&1) for i in V)
        K=lambda A:sum(1<<(i*3+(i^j)-1) for i in V for j in A[i])
        if k in seen: continue
        for p in N:
            seen.add(sum(1<<(p[i]*3+(p[i]^p[j])-1) for i in V for j in A[i]))
        yield A
def test(f):
    count=Counter(); bads=set()
    for A in gen():
        X=list(possible(A))
        nots=[[e for e in X if not f(A,e,C)] for C in (1,2,3)]
        if min(map(len,nots))==0:continue
        for E in set(tuple(sorted(set(P))) for P in product(*nots)):
            if any(augment(A,Y) for Y in comb(E,2)):continue
            if (A,E) in bads: continue
            bads.add((A,E))
            count[len(E)]+=1
    bads=sorted(bads,key=lambda z:(len(z[1]),sum(map(len,z[0]))))
    print(count)
    for A,E in bads[:25]:
        print(A,E, 'survive:',[tuple(e for e in E if survive(A,e,C)) for C in (1,2,3)])
if __name__=='__main__':
    test(charge)
