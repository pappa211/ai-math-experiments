from lattice import *
import itertools
from functools import cache
def edge_id(e):return EE.index(tuple(sorted([v//2 for v in e])))*4+2*(min(e)%2)+max(e)%2
def edge_bits(pts):return sum(1<<edge_id(e) for e in combinations(pts,2))
@cache
def solutions(t,n):
 ts=[tuple(2*i+j for i,j in zip(t,bits)) for bits in itertools.product((0,1),repeat=3)]
 return [(mask,comb) for comb in combinations(ts,n) if (mask:=sum(edge_bits(pt) for pt in comb)).bit_count()==3*n]
def solve(ls,timeout=10000):
 counts=signature([tuple(sorted(v//2 for v in e)) for e in ls])
 assert counts is not None and min(counts)>=0
 used=sum(1<<edge_id(e) for e in ls)
 assert used.bit_count()==8
 masks=[]; reps=[]; cols=[0]*340
 for i,(t,n) in enumerate(zip(TT,counts)):
  for mask,comb in solutions(t,n):
   if used&mask:continue
   m=mask|(1<<(272+i))
   b=1<<len(masks)
   masks.append(m);reps.append(comb)
   while m:
    lo=m&-m; m-=lo
    cols[lo.bit_length()-1]|=b
 forbidden=[]
 for m in masks:
  cur=0
  while m:
   lo=m&-m;m-=lo;cur|=cols[lo.bit_length()-1]
  forbidden.append(cur)
 nodes=0
 def branch(unfilled,alive,sol):
  nonlocal nodes
  nodes+=1
  if nodes>timeout:return None
  if not unfilled:return sol
  test=unfilled
  bestn=999
  while test:
   lo=test&-test;test-=lo
   options=alive&cols[lo.bit_length()-1]
   count=options.bit_count()
   if count<bestn:
    bestn=count;best=options
    if bestn<2:break
  while best:
   lo=best&-best;best-=lo
   j=lo.bit_length()-1
   ret=branch(unfilled^masks[j],alive&~forbidden[j],sol+list(reps[j]))
   if ret:return ret
  return None
 result=branch(((1<<340)-1)^used,(1<<len(masks))-1,[])
 return nodes,result
def pairs(walk):
 return [tuple(sorted(e)) for e in zip(walk,walk[1:]+[walk[0]])]
def witness(w):
 c=Counter()
 pts=[]
 for i in w:
  pts.append(2*i+c[i]);c[i]+=1
 if max(c.values())>2:return None
 return pairs(pts)
if __name__=='__main__':
 for w in [[0,1,2,3,5,7,9,1],[0,1,2,3,5,1,0,8],[0,1,2,3,5,9,0,4],[0,1,2,4,6,8,0,16],[0,1,3,5,9,13,0,2]]:
  print(w,flush=True)
  n,sol=solve(witness(w),50000)
  print(n,sol and len(sol),flush=True)
