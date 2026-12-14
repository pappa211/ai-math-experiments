from itertools import combinations,product
from collections import Counter
from functools import lru_cache
U=range(17)
R=(1,2,4,8)
S=set(R)|{17-d for d in R}
E={e for e in combinations(U,2) if e[1]-e[0] in S}
T={t for t in combinations(U,3) if set(combinations(t,2))<=E}
middle=lambda t: next(x for x in t if (sum(t)-3*x)%17==0)
assert len(E)==len(T)==68
assert all(sum(set(e)<=set(t) for t in T)==3 for e in E)
assert all(sum((middle(t)==v) for t in T if set(e)<=set(t))==1 for e in E for v in e)
assert all(not set(combinations(t,2))<=E for t in combinations(U,4))
def tri(i,d):return tuple(sorted((i,(i+d)%17,(i+2*d)%17)))
def ed(i,d):return tuple(sorted((i,(i+d)%17)))
def nxt(d):return d*2%17 if d!=8 else 1
def cover():
 # d=1,2,4,8 starting at widths (5,7,5,7); or (5,7,6,6) or uniform
 def recurse(allrows,w):
  depth=len(allrows)
  d=R[depth%4]
  if depth==0:
   for row in combinations(U,w[0]):yield from recurse([set(row)],w)
  else:
   pd=R[depth-1]
   prev=allrows[-1]
   forced={(i-(d if d==1 else 0))%17 for i in U if i not in prev and (i+pd)%17 not in prev}
   if depth==4:
    if forced<=allrows[0]:
     edges={ed(i,di) for di,row in zip(R,allrows) for i in row}
     assert len(edges)==24 and all(any(e in edges for e in combinations(t,2)) for t in T)
     if any(set(combinations(t,2))<=edges for t in T):yield allrows
   elif len(forced)<=w[depth]:
    for extras in combinations(set(U)-forced,w[depth]-len(forced)):yield from recurse(allrows+[forced.union(extras)],w)
 for w in [(5,7,5,7),(5,7,6,6),(6,6,6,6)]:
  res=next(recurse([],w),None)
  if res:return res
if __name__=='__main__':
 print('cover',cover())
 for ds in product(S,repeat=5):
  if sum(ds)%17!=0:continue
  h=[sum(min(d,17-d)==k for d in ds) for k in (1,8,4,2)]
  b=[17-l for l in h]
  assert (8*b[0]-4*b[1]+2*b[2]-b[3])%15
 print('closed walk test passes')
 print('link expansion',[(X,len({y for x in X for y in S if (x-y)%17 in S})) for k in range(1,9) for X in combinations(S,k) if all((x-y)%17 not in S for x,y in combinations(X,2))])
