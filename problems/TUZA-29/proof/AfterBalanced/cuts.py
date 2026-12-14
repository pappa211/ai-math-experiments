from itertools import product, combinations
n=5
def sh(x,y):return (x%n)+n*(y%n)
E=[(sh(x,y),sh(x+dx,y+dy)) for dx,dy in [(1,0),(0,1)] for y in range(n) for x in range(n)]
Em=[(1<<i)|(1<<j) for i,j in E]
def act(X):return sum(1<<i for i,e in enumerate(Em) if X&e==e)
def rowval(i):return 2*i.bit_count() - sum(i>>j&i>>((j+1)%n)&1 for j in range(n))
# enumerate all near-optimal states by row DP
def states(loss=1):
 r=range(1<<n)
 cost=[rowval(i) for i in r]
 w=[[cost[i]+cost[j]-2*(i&j).bit_count() for i in r] for j in r]
 # for arbitrary pair this ≤2n-2=8?
 best=max(map(max,w));print('max pair gain',best)
 def rec(a,t,x,s):
  if t==n:
   y=s+w[x>>(n*(n-1))][a]
   if y>=40-2*loss:yield (20-y//2,x,act(x))
   return
  z=x>>(n*(t-1))
  for h,c in enumerate(w[z]):
   if s+c+(n-t)*best>=40-2*loss:yield from rec(a,t+1,x|(h<<(n*t)),s+c)
 for a in r:yield from rec(a,1,a,0)
if __name__=='__main__':
 from collections import Counter
 S=list(states())
 print(Counter((i,q.bit_count()) for i,x,q in S))
 print('partner for horizontal origin',sorted({(q>>25).bit_length()-1 for i,x,q in S if not i and q.bit_count()==2 and q&1}))
 best=[x for i,x,q in S if not i and not q]
 print('α',len(best))
 for t in range(1,8):
  count=0; good=[]
  for L in combinations(range(1,25),t-1):
   mask=1+sum(1<<i for i in L)
   if any(not x&mask for x in best):continue
   if any(not i and not x&mask for i,x,q in S):continue
   count+=1
   atom={q for i,x,q in S if i==1 and not x&mask}
   if not atom:continue
   m=0
   for q in atom:m|=q
   if m==sum(1<<i for i,e in enumerate(Em) if not e&mask):
    good.append((mask,[q.bit_length()-1 for q in atom if q.bit_count()==1]))
    if len(good)==3:break
  print('t',t,'fails',count,'good',good); 
  if good:break

