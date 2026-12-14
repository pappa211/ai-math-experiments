"""Color multiplicity two obstruction. TUZA-29 private."""
from itertools import product, combinations
from collections import Counter
V=[(6*(i//2)+(i%2))%13 for i in range(26)]
E=[(V[j],V[(j+1)%26]) for j in range(26)]
bits=range(2)
def mask(xs):return sum(1<<i for i in xs)
def unpack(m):return tuple(i for i in range(m.bit_length()) if m>>i&1)
def square_cost(pat):
 if pat==15:return 0
 if any((pat | (1<<i) | (1<<((i+1)%4)))==15 for i in range(4)):return 1
 return 2
def flags(a,b,c,d):return a+2*b+4*c+8*d
def boundary(d):
 correction=1<<d if d is not None else 0
 seen={}
 for x in range(8192):
  y=mask(i for i,(a,b) in enumerate(E) if (x>>a)&(x>>b)&1) &~correction
  cost=(13-x.bit_count())*2+y.bit_count()
  if cost>(16 if d is not None else 18):continue
  for j in range(1+18-cost if d is None else 1):
   for extra in combinations((i for i in range(26) if not (y>>i)&1),j):
    z=y|mask(extra)
    if z not in seen or seen[z].bit_count()<x.bit_count():seen[z]=x
 return sorted(seen.items(),key=lambda t:2*(13-t[1].bit_count())+t[0].bit_count())
def transitions(B,d):
 tr=[]
 for left,right in product(range(4),repeat=2):
  a,u=left&1,left>>1
  c,v=right&1,right>>1
  opt=[]
  for b,p,q in product(bits,repeat=3):
   # Outer sides (boundary, right radial, inner cycle, left radial).
   # Cap sides (inner even, inner odd, right hub, left hub).
   w=[flags(B&1,b,p,a),flags(B>>1,c,q,b),flags(p,q,v,u)]
   cost=a+b+p+q+u+sum(square_cost(f|e) for f,e in zip(w,d))
   opt.append((cost,flags(a,b,p,q)+16*u))
  tr.append(min(opt))
 return tr
def solve(Y,d):
 for start in range(4):
  ans={start:(0,())}
  for j in range(13):
   t=d[j==0][(Y>>(2*j))&3]
   ans={r:min((x+t[4*l+r][0],A+(t[4*l+r][1],)) for l,(x,A) in ans.items()) for r in range(4)}
  yield ans[start]
def critical(Ys,case):
 pre={first:[transitions(B,tuple(1<<case[1] if first and case[0]==i else 0 for i in range(3))) for B in range(4)] for first in [True,False]}
 for Y,X in Ys:
  extra=13-X.bit_count()+Y.bit_count()
  for t,w in solve(Y,pre):
   if extra+t<=86:return extra+t,X,Y,w
def check():
 print(V,E)
 assert {tuple(sorted(e)) for e in E}=={(a,b) for a,b in combinations(range(13),2) if min(b-a,13-(b-a)) in (1,5)}
 data=Counter()
 for x in range(8192):
  y=mask(i for i,(a,b) in enumerate(E) if (x>>a)&(x>>b)&1)
  cost=(13-x.bit_count())*2+y.bit_count()
  assert cost>=16
  if cost==16:data[x.bit_count(),sum(1 for i in unpack(y) if not i%2),sum(1 for i in unpack(y) if i%2)]+=1
 print(data)
 for p in range(16):
  w=2*square_cost(p)+p.bit_count()
  assert w>=4 and (w==4)==(sum((-1)**i for i in unpack(p))==0)
 normal=boundary(None)
 print('boundary',len(normal),flush=True)
 for c in range(2):
  print('base delete',c,critical(boundary(c),(-1,0)),flush=True)
 for c in product(range(3),range(4)):
  print('square delete',c,critical(normal,c),flush=True)
if __name__=="__main__":check()
