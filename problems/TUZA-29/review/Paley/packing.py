from preproof import *
def packs():
 @lru_cache(None)
 def rows(k,d):
  return [frozenset(row) for row in combinations(U,k) if all((i+d)%17 not in row for i in row)]
 @lru_cache(None)
 def used_short(row,d):
  return row|frozenset((i+d)%17 for i in row)
 @lru_cache(None)
 def compat(row,d,k):
  j=nxt(d)
  return [r for r in rows(k,j) if row.isdisjoint(used_short(r,j))]
 def recurse(allrows,w):
  depth=len(allrows)
  if depth==4:
   if { (i-1)%17 for i in allrows[3] }.isdisjoint(used_short(allrows[0],1)):
    ts={tri(i,d) for d,row in zip(R,allrows) for i in row}
    edges={e for t in ts for e in combinations(t,2)}
    assert len(edges)==60 and len(ts)==20
    yield (ts,E-edges)
  elif depth==0:
   for row in rows(w[0],1):
    if 0 in row: yield from recurse([row],w)
  else:
   for row in compat(allrows[-1],R[depth-1],w[depth]):yield from recurse(allrows+[row],w)
 for w in product(range(9),repeat=4):
  if sum(w)!=20 or any(2*w[i]+w[i-1]>17 for i in range(4)) or w[0]!=max(w): continue
  if w>max(w[i:]+w[:i] for i in range(4)):continue
  print('try',w,flush=True)
  yield from recurse([],w)
def norm(pair):
 return min(tuple(sorted(tuple(sorted((a*(v-o)%17 for v in e))) for e in pair)) for e in pair for o in e for a in [pow(e[0]+e[1]-2*o,-1,17)])
if __name__=='__main__':
 allp={norm(p) for p in combinations(E,2)}
 print('pairs',len(allp),sorted(allp))
 first=True
 for n,(ts,leave) in enumerate(packs()):
  cur={norm(p) for p in combinations(leave,2)}&allp
  if cur:
   print('leave',sorted(leave),len(cur))
   allp-=cur
   if first: print(sorted(ts));first=False
  if not allp: break
 print('missing',sorted(allp))
