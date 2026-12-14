from check_ten import *
from itertools import combinations as C
I=sorted(F)
def mask(edges):
    z=full
    for e in edges:z&=~stars[E.index(e)]
    return z
clauses=set()
part=[]
for c in C('123456789',4):
    L=set(c)|{'0'}
    a=[e for e in E if (e[0] in L)==(e[1] in L)]
    # residual components after all but 3 cut-internal pairs are bought
    part.append(set(a))
def learn(d):
    n=len(d)-17
    if n<0:return
    for no in C(d,n):
        clauses.add(mask(d-set(no)))
for d in part+list(D.values()):learn(d)
for i,t in enumerate(I):
    for e in sides(t):learn(D[t]|{e})
print('initial positives',len(clauses),flush=True)
packs=[]
for s in Path('scratch/allmax.txt').read_text().splitlines():
    if not s.startswith('P '):continue
    a=s.split()[1:]
    assert len(a)==13 and len(set.union(*(sides(t) for t in a)))==39
    packs.append([-I.index(t)-1 for t in a])
print('negatives',len(packs),flush=True)
def save():
    with open('scratch/crit.cnf','w') as f:
        print('p cnf',len(I),len(clauses)+len(packs),file=f)
        for c in sorted(clauses,key=int.bit_count):print(*(x+1 for x in bits(c)),0,file=f)
        for a in packs: print(*a,0,file=f)
if __name__=='__main__':save()
