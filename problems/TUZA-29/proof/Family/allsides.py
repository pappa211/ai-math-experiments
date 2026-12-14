from itertools import combinations,permutations
from collections import Counter
v=range(6)
tri=list(combinations(v,3))
p={e:sum(1<<i for i,t in enumerate(tri) if set(e)<=set(t)) for e in combinations(v,2)}
B={1<<i:[p[e] for e in combinations(t,2)] for i,t in enumerate(tri)}
N={k:a|b|c for k,(a,b,c) in B.items()}
T=bytearray(1<<len(tri))
M=bytearray(1<<len(tri))
summ=Counter()
def bits(A):
    while A:
        yield A&-A
        A&=A-1
seen=set()
for A in range(1,len(T)):
    i=A&-A
    a,b,c=B[i]
    t=T[A]=1+min(T[A&~a],T[A&~b],T[A&~c])
    m=M[A]=max(M[A^i],1+M[A&~N[i]])
    if t<3 or A in seen or any(T[A&~N[j]]>t-3 for j in bits(A)):continue
    if any(T[A^j]>=t for j in bits(A)): continue
    R=i
    while (R1:=R|sum( (j for j in bits(A&~R) if N[j]&R),0))!=R:R=R1
    if R!=A:continue
    fam=[tri[j.bit_length()-1] for j in bits(A)]
    vt=set().union(*fam)
    print(t,m,len(fam),' '.join(''.join(map(str,tt)) for tt in fam))
    summ[(m,len(fam),len(vt))]+=1
    for pi in permutations(v):
        seen.add(sum(1<<tri.index(tuple(sorted(pi[w] for w in f))) for f in fam))
print(summ)
