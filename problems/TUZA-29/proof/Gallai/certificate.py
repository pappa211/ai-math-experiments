"""Integral witness for homology of the circulant matching complex."""
from itertools import combinations, product
from fractions import Fraction
from math import gcd,lcm
E=tuple((a,b) for a,b in combinations(range(13),2) if min(b-a,13-(b-a)) in [1,5])
def matchings(k,start=0,used=0):
 if k==0:
  yield ()
  return
 for i in range(start,len(E)):
  a,b=E[i]
  m=(1<<a)+(1<<b)
  if not used & m:
   for w in matchings(k-1,i+1,used|m):
    yield (i,)+w
def boundary(w):
 return {w[:i]+w[i+1:]:(-1)**i for i in range(len(w))}
def subtract(x,y,f):
 for z,t in y.items():
  a=x.get(z,0)-t*f
  if a:x[z]=a
  else:x.pop(z,None)
def evaluate(c,x):return sum(c.get(z,0)*v for z,v in x.items())
def normalize(x):
 m=lcm(*(a.denominator for a in x.values()))
 y={z:int(v*m) for z,v in x.items()}
 g=gcd(*y.values())
 assert g
 return {z:a//g for z,a in y.items()}
def witness():
 # The explicit 16-term product from topology.md.
 f=[((0,5),(0,1)),((2,7),(2,3)),((4,12),(4,9)),((10,11),(6,11))]
 y={tuple(E.index(p[t]) for p,t in zip(f,b)):(-1)**sum(b) for b in product((0,1),repeat=4)}
 # Extract a cocycle by evaluating the indicated free coordinate after elimination.
 B={}
 for w in matchings(5):
  x={z:Fraction(t) for z,t in boundary(w).items()}
  while x and max(x) in B:
   a=max(x)
   subtract(x,B[a],x[a]/B[a][a])
  if x:B[max(x)]=x
 c={(1,8,15,24):Fraction(1)}
 for p in sorted(B):
  f=-evaluate(c,B[p])/B[p][p]
  if f:c[p]=f
 return y,normalize(c)
def verify(y,c):
 M=set(matchings(4))
 assert set(c)|set(y)<=M
 s={}
 for w,f in y.items():subtract(s,boundary(w),-f)
 assert not s
 assert all(not evaluate(c,boundary(w)) for w in matchings(5))
 assert evaluate(c,y)==1
 print('cycle terms',len(y),'cocycle terms',len(c),'verified integer pairing',evaluate(c,y))
if __name__=="__main__":
 y,c=witness()
 verify(y,c)
