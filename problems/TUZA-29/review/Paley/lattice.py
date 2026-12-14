from packing import *
import numpy as np
import math
EE=sorted(E)
TT=sorted(T)
A=np.array([[int(set(e)<=set(t)) for t in TT] for e in EE])
Ainv=(np.linalg.inv(A)*983040).round().astype(int)
div=math.gcd(*Ainv.ravel())
Ainv=Ainv//div
mod=983040//div
assert np.array_equal(A@Ainv,np.eye(68,dtype=int)*mod)
def signature(ls):
 ans=Ainv@(np.ones(68,dtype=int)*4-np.bincount([EE.index(e) for e in ls],minlength=68))
 if np.all(ans%mod==0):
  return ans//mod
def walks(count):
 def recur(path):
  if len(path)==count:
   if (path[-1]-path[0])%17 in S:
    yield [tuple(sorted(e)) for e in zip(path,path[1:]+[path[0]])]
   return
  if len(path)<count: 
   for d in S:yield from recur(path+[(path[-1]+d)%17])
 yield from recur([0,1])
if __name__=='__main__':
 print('mod',mod)
 todo={'shared0','shared1','parallel',2,4,8,16}
 n=0
 for ls in walks(8):
  degrees=Counter(i for e in ls for i in e)
  if max(degrees.values())<4:continue
  ans=signature(ls)
  if ans is None or min(ans)<0:continue
  n+=1
  if ls.count((0,1))>=2:
   if 'parallel' in todo:
    print('repeat',ls)
    todo.remove('parallel')
  for i in list(todo):
   if isinstance(i,int) and (0,i) in ls and degrees[0]>=4:
    print('high',i,ls)
    todo.remove(i)
  if len(todo)==2:break
 print('n',n,todo)
