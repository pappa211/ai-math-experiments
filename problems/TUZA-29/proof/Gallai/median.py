"""Test median projection for one or all vertex orders."""
from itertools import combinations as pairs, permutations
from functools import lru_cache
from random_test import cover
def instance(n,E):
 T=[[e for e in pairs(p,2)] for p in pairs(range(n),3) if all(e in E for e in pairs(p,2))]
 return T,len(cover(n,E,T))
def alt(o,T):
 a,b,c=sorted(set.union(*map(set,T)),key=o.index)
 return tuple(tuple(sorted(e)) for e in ((a,b),(b,c),(a,c)))
def ok(o,T,k,budget=10000):
 options={}
 for t in T:
  a,b,c=alt(o,t)
  options.setdefault(c,[]).append((a,b))
 def check(h,k):
  nonlocal budget
  if k<=0 or budget<0:return True
  budget-=1
  if len(h)<k or len(set(e for p in h.values() for l in p for e in l))<2*k:return False
  a=min(h,key=lambda x:len(h[x]))
  e=h[a]
  H={x:y for x,y in h.items() if x!=a}
  for p in e:
   r={x:[l for l in y if l[0] not in p and l[1] not in p] for x,y in H.items()}
   if check({x:y for x,y in r.items() if y},k-1):return True
  return check(H,k)
 return check(options,k)
if __name__=="__main__":
 import random,sys
 random.seed(12455)
 for n in range(3,11):
  T,k=instance(n,list(pairs(range(n),2)))
  print("K",n,k,ok(list(range(n)),T,k))
 for j in range(int(sys.argv[1])):
  n=random.randrange(5,11)
  p=random.uniform(.35,.95)
  E=[e for e in pairs(range(n),2) if random.random()<p]
  if len(E)>34:continue
  T,k=instance(n,E)
  if not ok(list(range(n)),T,k):
   print("fixed FAIL",n,k,E,T,flush=True)
   if not any(ok(random.sample(range(n),n),T,k) for _ in range(40)):
    print("possible FAIL",n,k,E,T)
    break
   if len(sys.argv)>2:break
  if j%1000==0:print(j,flush=True)
