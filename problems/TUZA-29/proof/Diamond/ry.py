"""Small candidate search for the rainbow price inequality. No timeout proves a claim."""
import networkx as nx
from itertools import combinations, permutations
from pathlib import Path
from functools import lru_cache
import subprocess,sys
from collections import Counter
cadical=str(Path(subprocess.check_output(['lean','--print-prefix'],text=True).strip())/'bin/cadical')
def solve(cnf,sz):
    data="p cnf %d %d\n"%(sz,len(cnf))+"".join(" ".join(map(str,row))+" 0\n" for row in cnf)
    p=subprocess.run([cadical,"-q"],input=data,text=True,capture_output=True)
    if p.returncode==20: return None
    if p.returncode!=10:raise RuntimeError((p.returncode,p.stderr,p.stdout[:150]))
    return set(int(x) for line in p.stdout.splitlines() if line.startswith('v ') for x in line.split()[1:] if int(x)>0)
def search(g,bonus):
    n=len(g)
    E=list(g.edges())
    m=len(E)
    if m<n+bonus:return None
    e={frozenset(v):i for i,v in enumerate(E)}
    I=range(m)
    q={p:i+1 for i,p in enumerate(combinations(I,2))}
    def Q(a,b):return q[min(a,b),max(a,b)]
    def path_clique(T):
        commons=set(E[T[0]])
        for a in T[1:]: commons &=set(E[a])
        types={bool(set(E[a])&set(E[b])) for a,b in combinations(T,2)}
        return bool(commons) or types=={False}
    # Three intersecting pages need a common resource (there are no loose triangles).
    cnf=[]
    for T in combinations(I,3):
        if path_clique(T):
            for a,b,c in permutations(T):
                if a<c:cnf.append([-Q(a,b),-Q(b,c),Q(a,c)])
        else:
            cnf.append([-Q(a,b) for a,b in combinations(T,2)])
            # If adjacent at one shared owner, same two local labels force the third.
            for a,b,c in permutations(T):
                if a<c and not (set(E[a])&set(E[b])) and not(set(E[b])&set(E[c])):
                    cnf.append([-Q(a,b),-Q(b,c)])
    # Physically, in a triangle of the owner graph the three owners share a vertex.
    # Thus no vertex joined to both endpoints of an edge can also support its colour.
    for (a,b),qv in q.items():
        if set(E[a])&set(E[b]):continue
        for i,j in [(a,b),(b,a)]:
            if any(all(g.has_edge(x,y) for y in E[i]) for x in E[j]):
                cnf.append([-qv])
                break
    # Every owner has at most three distinct locally used labels.
    for v in g:
        for T in combinations([i for i in I if v in E[i]],4):
            cnf.append([Q(a,b) for a,b in combinations(T,2)])
    for cyc in nx.simple_cycles(g):
        C=[e[frozenset([cyc[j-1],cyc[j]])] for j in range(len(cyc))]
        cnf.append([Q(a,b) for a,b in combinations(C,2)])
    # Force a global-color obstruction. Otherwise local Yeo applies.
    cnf.append([Q(a,b) for a,b in combinations(I,2) if not set(E[a])&set(E[b])])
    solves=0
    while True:
        solves+=1
        ans=solve(cnf,len(q))
        if ans is None:return None
        x=nx.Graph();x.add_nodes_from(I)
        x.add_edges_from(pair for pair,var in q.items() if var in ans)
        cls=sorted([frozenset(S) for S in nx.find_cliques(x)],key=len,reverse=True)
        # A clique of candidate pages is exactly one set with a common resource.
        assert all(path_clique(list(S)) for S in cls if len(S)>2)
        @lru_cache(None)
        def cover(V,k):
            if not V:return ()
            if k<=0 or len(V)>k*len(cls[0]):return None
            v=min(V,key=lambda a:sum(a in S for S in cls))
            for S in cls:
                if v in S:
                    W=S&V
                    h=cover(V-W,k-1)
                    if h is not None:return (W,)+h
            return None
        p=cover(frozenset(I),n+bonus-1)
        if p is None:
            return dict(n=n,m=m,edges=E,obstructions=[sorted(S) for S in cls if len(S)>1],threshold=n+bonus,solves=solves)
        # Forbid every current partition by cliques of size <= n+bonus−1.
        # Splitting superfluous parts avoids a long clause.
        p=list(p)
        while len(p)<n+bonus-1:
            j=max(range(len(p)),key=lambda i:len(p[i]))
            a=min(p[j])
            p[j]=p[j]-{a}
            p.append({a})
        cnf.append([-Q(a,b) for S in p for a,b in combinations(S,2)])
if __name__=='__main__':
    lo,hi,bonus=map(int,sys.argv[1:])
    stats=Counter()
    for g in nx.graph_atlas_g():
        if not lo<=len(g)<=hi: continue
        if not nx.is_biconnected(g):continue
        h=search(g,bonus)
        if h:
            print(h,flush=True)
            break
        stats[len(g)]+=1
        if stats[len(g)]%25==0:print(stats,flush=True)
    print('Finished',stats,flush=True)
