from itertools import combinations
import networkx as nx,subprocess,collections,os
os.chdir(os.path.dirname(os.path.abspath(__file__)))
scans=subprocess.Popen(['./cutscan'],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True)
cache={}
def score(g):
    n=len(g);k=sum(1<<(i*(i-1)//2+j) for i in range(n) for j in range(i) if g.has_edge(i,j))
    if (n,k) not in cache:
        print(n,k,file=scans.stdin,flush=True)
        cache[n,k]=int(scans.stdout.readline().split()[2])
    return cache[n,k]
def clone(g,i,j):
    h=g.copy()
    h.remove_edges_from(list(h.edges(i)))
    h.add_edges_from((i,x) for x in g[j])
    return h
for g in nx.graph_atlas_g():
    if not len(g) or not nx.is_connected(g) or any(not(g[i].keys()&g[j].keys()) for i,j in g.edges): continue
    s=score(g);diff=[];rise=[]
    for i,j in combinations(g,2):
        if g.has_edge(i,j) or set(g[i])==set(g[j]):continue
        l=score(clone(g,i,j));r=score(clone(g,j,i))
        diff.append(l+r-2*s);rise.append(max(l,r)-s)
    if diff:
        print(len(g),s,min(diff),max(diff),min(rise),max(rise),nx.graph_clique_number(g) if hasattr(nx,'graph_clique_number') else max(map(len,nx.find_cliques(g))),list(g.edges))
scans.stdin.close();scans.wait()
