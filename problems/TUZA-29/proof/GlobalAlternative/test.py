from forest import *
from h import tau
import random, networkx as nx
def run(E,full=False):
    t=tau(tuple(sum(1<<r for r in e) for e in E))
    f,c=launch(E,t,10000)
    if not f and t: print('FAIL',t,E,flush=True); raise SystemExit
    if isinstance(f,list): test(E,f)
    return t,f,c
if __name__=='__main__':
    for G in nx.graph_atlas_g():
        E=[e for v,e in zip(combinations(range(len(G)),3),triples(len(G))) if all(G.has_edge(*f) for f in combinations(v,2))]
        t,f,c=run(E)
    print('atlas pass')
    random.seed(49)
    for n in range(6,10):
        a=0
        for _ in range(10000):
            p=random.random()
            E=[e for e in triples(n) if random.random()<p]
            if not (0<len(E)<36): continue
            t,f,c=run(E)
            a=max(a,c)
        print(n,a,flush=True)
