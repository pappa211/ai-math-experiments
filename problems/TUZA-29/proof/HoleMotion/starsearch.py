from itertools import combinations
import random

def test(mx,my,edges,ters,check=True):
 n=mx+my;A=[[] for _ in range(n)]
 for a,b in edges:A[a].append(b);A[b].append(a)
 for i,t in enumerate(ters):
  for a in t:A[a].append(i+n)
 order=sorted(range(n),key=lambda a:len(A[a]))
 choice=[-1]*(n+len(ters)); first=True
 def feasible(i,used,skip):
  if i==n:return True
  a=order[i]
  for b in A[a]:
   if choice[b]==a or (used>>b)&1:continue
   choice[a]=b
   if feasible(i+1,used|(1<<b),skip):return True
   choice[a]=-1
  if skip and feasible(i+1,used,False):return True
  return False
 if feasible(0,0,True):return
 for mask in range(1,(1<<n)):
  s={i for i in range(n) if mask>>i&1}
  N={b for a in s for b in A[a]}-s
  k=-len(N)
  while s:
   u=s.pop()
   stack=[u];v=e=0
   while stack:
    a=stack.pop();v+=1
    for b in A[a]:
     if b>=n or not ((mask>>b)&1):continue
     e+=1
     if b in s:s.remove(b);stack.append(b)
   k+=e==2*(v-1)
  if k>=2:return
 print('FAIL',mx,my,edges,ters,flush=True);quit()
for mx,my in [(2,2),(2,3),(3,3),(3,4),(4,4),(4,5),(5,5),(5,6)]:
 print(mx,my,flush=True)
 sides=[list(range(mx)),list(range(mx,mx+my))]
 E=[(a,b) for a in sides[0] for b in sides[1]]
 if mx+my<=7:
  T=[z for s in sides for i in range(1,len(s)+1) for z in combinations(s,i)]
  for a in range(1<<len(E)):
   edges=[e for i,e in enumerate(E) if a>>i&1]
   for t in T:test(mx,my,edges,[t])
 for _ in range(200000):
  p=random.uniform(.18,.62)
  edges=[e for e in E if random.random()<p]
  ters=[tuple(i for i in random.choice(sides) if random.random()<.5) for _ in range(random.choice([1,1,2,3]))]
  test(mx,my,edges,ters)
