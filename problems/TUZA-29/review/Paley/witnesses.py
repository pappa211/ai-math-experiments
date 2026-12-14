import json, pathlib
from m2 import *
def canonical_pair(pair):
 lo,hi=sorted(pair)
 vals=[]
 for edge,other in [(lo,hi),(hi,lo)]:
  for a,b in [edge,edge[::-1]]:
   inv=pow(b//2-a//2,-1,17)
   val=tuple(sorted(((v//2-a//2)*inv%17,int(v//2 in [a//2,b//2] and v not in edge)) for v in other))
   vals.append(val)
 return min(vals)
def covered_by(leave):
 return set(map(canonical_pair,combinations(leave,2)))
def first():
 return set(map(canonical_pair,(((0,2),other) for i,j in EE for x,y in product(range(2),repeat=2) if (other:=(2*i+x,2*j+y))!=(0,2))))
def run():
 remaining=first()
 print(len(remaining),sorted(remaining))
 answers=[]
 for w in [[0,1,2,3,5,7,9,1],[0,1,2,3,5,1,0,8],[0,1,2,3,5,9,0,4],[0,1,2,4,6,8,0,16],[0,1,3,5,9,13,0,2]]:
  leave=witness(w)
  more=covered_by(leave)&remaining
  if not more:continue
  nodes,sol=solve(leave)
  if not sol:continue
  answers.append(sol)
  remaining-=more
  print('m2',len(more), sorted(more))
 for ts,leave in packs():
  more=covered_by([tuple(2*i for i in e) for e in leave])&remaining
  if more:
   remaining-=more
   answers.append(sorted(ts))
   print('m1',len(more),sorted(more))
  if not remaining:break
 print('remaining',remaining)
 assert not remaining
 pathlib.Path(__file__).with_name('preproof.json').write_text(json.dumps(answers))
if __name__=='__main__':run()
