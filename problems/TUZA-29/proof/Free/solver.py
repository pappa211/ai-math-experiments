from itertools import combinations
q={x*x%17 for x in range(1,17)}
G=[(i,j) for i,j in combinations(range(17),2) if (i-j)%17 in q]
T=[tuple(G.index(e) for e in combinations(t,2)) for t in combinations(range(17),3) if all(e in G for e in combinations(t,2))]


from fractions import Fraction
n=len(T)
M=[[int(j in t) for t in T]+[int(i==j) for i in range(n)] for j in range(n)]
d=1
for j in range(n):
 if not any(M[i][j] for i in range(j,n)):
  print("singular",j);break
 i=next(i for i in range(j,n) if M[i][j])
 M[j],M[i]=M[i],M[j]
 x=M[j][j];d*=x
 M[j]=[Fraction(v,x) for v in M[j]]
 for i in range(n):
  if i!=j and M[i][j]:
   M[i]=[a-M[i][j]*b for a,b in zip(M[i],M[j])]

import random,sys,time,json
from itertools import product
rng=random.Random(9917)
inv=[[int(30*v) for v in r[n:]] for r in M]
def edge(i,j):
 a,b=sorted((i,j))
 return 4*G.index((a//2,b//2))+2*(a%2)+b%2
def mask(t):return sum(1<<edge(i,j) for i,j in combinations(t,2))
N={i:[j for j in range(34) if (i//2-j//2)%17 in q] for i in range(34)}
V=[sorted({x for e in t for x in G[e]}) for t in T]
valid=[]
for t in V:
 S=[tuple(2*x+b for x,b in zip(t,lab)) for lab in product(range(2),repeat=3)]
 opts=[]
 for j in range(5):
  d={}
  for ts in combinations(S,j):
   z=0
   for tt in ts:z|=mask(tt)
   if z.bit_count()==3*j:d[z]=ts
  opts.append(d)
 valid.append(opts)
def solve(leave,lim=100):
 l=[i//4 for i in leave]
 ct=[40-sum(row[i] for i in l) for row in inv]
 if any(c%30 or c<0 or c>120 for c in ct):return
 s=sum(1<<i for i in leave)
 domains={i:[p for p in valid[i][c//30] if not p&s] for i,c in enumerate(ct) if c}
 if not all(domains.values()):return
 for vals in domains.values():rng.shuffle(vals)
 global ntests
 ntests+=1
 budget=[lim]
 def rec(dom,s):
  budget[0]-=1
  if budget[0]<0:return
  sol=[]
  while dom:
   good={}
   used=0
   fixed=[]
   for i,vals in dom.items():
    v=[x for x in vals if not x&s]
    if not v:return
    if len(v)==1:
     s|=v[0];sol.extend(valid[i][ct[i]//30][v[0]]);fixed.append(i)
    else:good[i]=v
   dom=good
   if fixed:continue
   one=0;many=0
   for v in good.values():
    for x in v:many|=one&x;one|=x
   if (one|s).bit_count()!=272:return
   uniq=one&~many
   if uniq:
    for i,v in dom.items():
     for y in v:
      if y&uniq:dom[i]=[y];break
    continue
   i=min(dom,key=lambda i:len(dom[i]))
   choices=dom.pop(i)
   for p in choices:
    if budget[0]<0:return
    sub=rec(dom,s|p)
    if sub:return sol+list(valid[i][ct[i]//30][p])+sub
   return
  if s.bit_count()==272:return sol
 result=rec(domains,s)
 return result
def cy(c):
 return frozenset(edge(i,j) for i,j in zip(c,c[1:]+c[:1]))
C4=list({cy([i,j,k,l]) for i in range(34) for j in N[i] if j>i for k in N[j] if k>i for l in N[k] if l>j and i in N[l]})
rng.shuffle(C4)
C0=[z for z in C4 if 0 in z]
print(len(C4),len(C0),flush=True)
ntests=0
ans={}
start=time.monotonic()
for b in [1,2,4,8,9,13,15,16]:
 i=edge(1,2*b)
 if b==1:i=edge(1,3)
 mo=[z for z in C0 if i in z];rng.shuffle(mo)
 print('begin',b,len(mo),ntests,flush=True)
 sol=None
 end=time.monotonic()+4
 for first in mo:
  for second in C4:
   if time.monotonic() >end:break
   if first&second:continue
   W=first|second
   sol=solve(W,300)
   if sol:
    ans[b]=sol;break
  if sol:break
 if b in ans:
  print('OK',b,ntests,sorted(W),flush=True)
 else:print('FAIL',b,ntests,flush=True)
json.dump(ans,open("proof/Free/double.json","w"))
import networkx as nx
base={}
G0=nx.Graph()
for i,t in enumerate(T):
 for j,u in enumerate(T[:i]):
  if not set(t)&set(u):G0.add_edge(i,j)
for j,e in enumerate(G):
 if any(all(f not in T[t] for t in vv for f in [0,j]) for vv in base.values()):continue
 g=G0.subgraph(i for i,t in enumerate(T) if not {0,j}.intersection(t)).copy()
 sol,k=nx.max_weight_clique(g,weight=None)
 if k==20:base[j]=sol
 else:print('baseFAIL',j,G[j],k,flush=True)
print("base",len(base))
json.dump(base,open("proof/Free/base.json","w"))


