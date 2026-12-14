from itertools import combinations,product
from pathlib import Path
S=Path(__file__).with_name('cubic-valid.log').read_text().strip().splitlines()
C=[[tuple(map(int,e.split('-'))) for e in L.split()] for L in S[4:13]]
n=18;q=len(C)
T=[sum(1<<v for v in e) for c in C for e in c]
M=[sum(T[i*3:i*3+3]) for i in range(q)]
E=[[1<<j for j,t in enumerate(T) if t>>i&1] for i in range(n)]
allM=[]
def gen(mask,x,k):
 if not mask:
  allM.append(x);return
 y=mask&-mask;i=y.bit_length()-1
 if k:gen(mask^y,x,k-1)
 for z in E[i]:
  h=z.bit_length()-1;t=T[h]
  if mask&t==t and (x|z)&(7<<(3*(h//3)))!=(7<<(3*(h//3))):
   gen(mask^t,x|z,k)
gen((1<<n)-1,0,2)
print(C)
print(len(allM))
for k in [1,2,3]:
 print('pairs',k)
 miss=[]
 for i,j in combinations(range(q),2):
  for x,y in product(combinations(range(3),k),repeat=2):
   z=sum(1<<(3*i+a) for a in x)|sum(1<<(3*j+a) for a in y)
   if not any(not a&z for a in allM):miss.append((i,j,x,y))
 print(len(miss),miss[:3])
print('edge+pair')
miss=[]
for i in range(q):
 for x in combinations(range(3),2):
  z=sum(1<<(3*i+a) for a in x)
  for j in range(3*q):
   if not z>>j&1 and not any(not a&z and a>>j&1 for a in allM):miss.append((i,x,j))
print(len(miss),miss[:5])
def Wvalid(w):
 for i,m in enumerate(M):
  k=(m&w).bit_count()
  if k in (0,1,6):continue
  p=[(t&w).bit_count() for t in T[i*3:i*3+3]]
  if all(x in (0,2) for x in p):continue
  if p==[1,1,1]:continue
  return False
 return True
W=[x for x in range(1,1<<n) if Wvalid(x)]
from collections import Counter
print('all candidate physical vertices',Counter(w.bit_count() for w in W))
H=[[w for w in W if (w&m).bit_count()==3] for m in M]
print('possible hubs',list(map(len,H)))
Cov=[]
for k in range(n):
 for a in combinations(range(n),k):
  x=sum(1<<i for i in a)
  if all(x&m for m in M):Cov.append(x)
 if Cov:break
print('cov',k,len(Cov))
print('external coverage',[(j,sum(x&t==t and (x&M[j//3]).bit_count()>=3 for x in Cov)) for j,t in enumerate(T)])
def cstatus(w):
 return sum(1<<i for i,m in enumerate(M) if (w&m).bit_count()%2)
def hstatus(w):
 return sum(1<<i for i,m in enumerate(M) if (w&m).bit_count()==3)
N=(1<<n)-1
def imask(w):
 return sum(1<<i for i,e in enumerate(T) if w&e==e)
def amask(w):
 return hstatus(w)<<27|imask(w)
Q={w:cstatus(w) for w in W}
A={w:amask(w) for w in W}
W=[w for w in W if A[w] and w!=N]
def compatible(w,y):
 if A[w]&A[y] or (w&y).bit_count()>=2:return False
 if Q[w]&Q[y] and (w&y or (Q[w]&Q[y]).bit_count()>=2):return False
 return True
pairs={w:{y for y in W if compatible(w,y)} for w in W}
options={1<<i:{w for w in W if A[w]>>i&1} for i in range(36)}
nodes=0
def rec(inuse,twice,missing,pool,seq):
 global nodes
 nodes+=1
 if not missing:
  print('candidate',seq);return True
 best=100000
 h=missing
 while h:
  k=h&-h;h^=k
  C=options[k]&pool
  if not C:return False
  if len(C)<best:best=len(C);D=C
 for w in D:
  r=(w&inuse)|twice
  new={y for y in pool&pairs[w] if not y&r}
  if rec(inuse|w,r,missing^A[w],new,seq+[w]):return True
 return False
print('physical orientation check',rec(0,0,(1<<36)-1,set(W),[]),nodes)
