"""Ranks over finite fields of the triangle-free 13-point Ramsey graph."""
from itertools import combinations
def boundary(n,dist,mod):
 E=[(a,b) for a,b in combinations(range(n),2) if min(b-a,n-(b-a)) in dist]
 assert not any(set(combinations(t,2))<=set(E) for t in combinations(range(n),3))
 alpha=max(len(s) for t in range(n+1) for s in combinations(range(n),t) if set(combinations(s,2)).isdisjoint(E))
 P={():0}
 r=0
 print("n",n,"edges",len(E),"alpha",alpha,"mod",mod)
 for d in range(1,n//2+2):
  Q={};A={}
  for w in P:
   used={a for i in w for a in E[i]}
   for i in range(w[-1]+1 if w else 0,len(E)):
    x,y=E[i]
    if x in used or y in used:continue
    b=w+(i,)
    Q[b]=len(Q)
    v={P[b[:k]+b[k+1:]]:(-1)**k%mod for k in range(d)}
    while v:
     p=max(v)
     if p not in A:
      f=pow(v[p],-1,mod)
      A[p]={k:f*a%mod for k,a in v.items()}
      break
     f=v[p]
     for k,a in A[p].items():
      t=(v.get(k,0)-f*a)%mod
      if t:v[k]=t
      elif k in v:del v[k]
  print("size",d-1,"chains",len(P),"rank",r,"betti",len(P)-len(A)-r,flush=True)
  P=Q;r=len(A)
if __name__=='__main__':
 for m in (2,3,5,101):
  boundary(13,{1,5},m)
