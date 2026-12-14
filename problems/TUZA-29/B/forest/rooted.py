from itertools import combinations
import sys
sys.path.insert(0,'proof/GlobalAlternative')
from equality import reps,connected,triples,tau
from block import forests
def solve(n):
  ts=list(combinations(range(n),3));tt=triples(n); ps=[(i,j) for j in range(n) for i in range(j)]
  def nice(u,v,M):
    return any(ps.index(t) not in M for t in combinations(sorted(set(ps[u]+ps[v])),2))
  def indep(S,M):
    return all(ps.index(t) not in M for t in combinations(sorted(S),2))
  def star(S,M):
    return bool(set.intersection(*(set(ps[j]) for j in S)))
  def centres(S,M):
    return any(all(set(ps[j]).intersection(I) for j in S) and indep(I,M) for r in range(1,n) for I in combinations(range(n),r))
  def match(S,M):
    return len(set().union(*(set(ps[j]) for j in S)))==2*len(S)
  def check(t,FS,S):
    for F in FS:
      Touch=[i for i,E in enumerate(F) if S.intersection(E)]
      seen=set()
      for i in Touch:
        if i in seen:break
        nxt=[i];seen.add(i)
        while nxt:
          z=nxt.pop()
          for j,X in enumerate(F):
            if j not in seen and set(X).intersection(F[z]):seen.add(j);nxt.append(j)
      else:return True
    return False
  best={}; tests=0
  for R in reps(n):
    E=[tt[i] for i in R]
    if not connected(E):continue
    M={j for e in E for j in e}
    t=tau(tuple(sum(1<<i for i in row) for row in E))
    FS=list(forests(E,t))
    def rec(S,possible):
      nonlocal tests
      tests+=1
      if not check(t,FS,set(S)):
        typ=(star(S,M),centres(S,M),match(S,M),len(S))
        if typ not in best or len(E)<best[typ][0]:
          best[typ]=(len(E),t,[ps[j] for j in S],[''.join(map(str,ts[i])) for i in R])
          print(typ,best[typ],flush=True)
        return
      for z in possible:rec(S+[z], [u for u in possible if u>z and nice(z,u,M)])
    rec([],sorted(M))
  print(tests,best)
if __name__=='__main__': solve(int(sys.argv[1]))
