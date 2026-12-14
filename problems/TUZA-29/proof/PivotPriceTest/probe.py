import networkx as nx
from itertools import combinations
from functools import lru_cache

def check(G):
 n=len(G)
 if n<3:return
 E=list(G.edges)
 m=len(E)
 a=[[0]*n for _ in range(n)]
 for i,(x,y) in enumerate(E):a[x][y]=a[y][x]=1<<i
 tr=[a[i][j]|a[i][k]|a[j][k] for i,j,k in combinations(range(n),3) if a[i][j] and a[j][k] and a[i][k]]
 allg=(1<<m)-1
 @lru_cache(None)
 def nu(e):
  t=next((t for t in tr if e&t==t),0)
  if not t:return 0
  b=t&-t
  return max(nu(e^b),*(1+nu(e^h) for h in tr if b&h and e&h==h))
 @lru_cache(None)
 def tau(e):
  t=next((t for t in tr if e&t==t),0)
  if not t:return 0
  return 1+min(tau(e^(1<<b)) for b in range(m) if (1<<b)&t)
 N=nu(allg)
 T=tau(allg)
 slack=2*N-T
 if slack>=n-1:return
 @lru_cache(None)
 def cap(s):
  if not s:return 0
  b=s&-s
  return cap(s^b)|sum(e for i,e in enumerate(a[b.bit_length()-1]) if s>>i&1)
 @lru_cache(None)
 def mats(s):
  if not s:return (0,)
  b=s&-s
  return mats(s^b)+tuple(M|e for i,e in enumerate(a[b.bit_length()-1]) if e and s>>i&1 for M in mats(s^b^(1<<i)))
 good=[0]*(1<<n)
 for s in range(1,1<<n):
  h=cap(s)
  if h.bit_count()+tau(allg^h)==T:good[s]=s.bit_count()
  else:good[s]=max(good[s^(1<<i)] for i in range(n) if s>>i&1)
  cost=s.bit_count()-good[s]
  if cost<=slack:continue
  free=0
  for M in reversed(mats(s)):
   if M.bit_count()<=free:continue
   if nu(allg^M)==N:free=M.bit_count()
   if 2*free+slack>=cost:break
  else:
   bestP=max(M.bit_count()+nu(allg^M) for M in mats(s))-N
   bestC=min((s^t).bit_count()+cap(t).bit_count()+tau(allg^cap(t)) for t in range(s+1) if t&s==t)-T
   print(E, 'S',[i for i in range(n) if s>>i&1], 'nu tau slack cost free bestC bestP:',N,T,slack,cost,free,bestC,bestP,flush=True)
   return True
if __name__=='__main__':
 for g in nx.graph_atlas_g():
  if check(g):break
 else:print('atlas passed')
