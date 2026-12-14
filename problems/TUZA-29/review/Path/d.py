from t import assemble,get_opt
from itertools import combinations
L,M,N=5,2,2
nodes,edges=assemble(5,2,2,2,2,1,1)
triangles=['sta','stb','sbc','scd','sda','tau','tuf','tfb','fbg','fgh','fhu']
ps=['p4','T','p1','p2','p3','p5','V','q1','q2','q3','q4']
qs=['p7','U','p10','p9','p8','p6','W','r1','r2','r3','r4']
tris={p:set(t) for p,t in zip(ps,triangles)}
tris.update({q:{v.upper() if v not in 'au' else v for v in t} for q,t in zip(qs,triangles)})
V=sorted(set.union(*tris.values()))
E=set.union(*[{frozenset(e) for e in combinations(t,2)} for t in tris.values()])
for m in [3,4]:
    cliques=[set(t) for t in combinations(V,m) if all(frozenset(e) in E for e in combinations(t,2))]
    print('extra',m,[t for t in cliques if t not in tris.values()])
R={frozenset((a,b)) for a,b in combinations(nodes,2) if len(tris[a]&tris[b])==2}
assert R==set(map(frozenset,edges))
assert len(R)==27
print('V,E,R',len(V),len(E),len(R))
print(get_opt(nodes,edges))
def independent(S):return all(not e<=set(S) for e in R)
for k in [6,5,4]:
    sols=[s for s in combinations(ps,k) if independent(s)]
    print(k,len(sols),sols if k>4 else '')
print('degree3',[(x,sum(x in e for e in R)) for x in ps if sum(x in e for e in R)==3])
D=[x for x in ps if sum(x in e for e in R)==3]
for k in [3,2,1]:
    sols=[s for s in combinations(D,k) if independent(s)]
    print(k,len(sols),sols)
    for C in sols:
        if not all(e.intersection(C) for e in [set(L) for L in [('p1','p2','p3','p4','T'), ('p4','p5','V','q1','T'),('q1','q2','q3','q4','V')]]):continue
        print(C,'high degree', [x for x in D if x not in C and not any({x,y} in R for y in C)])

