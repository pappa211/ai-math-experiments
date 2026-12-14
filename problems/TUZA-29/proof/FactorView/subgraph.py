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
for g in nx.graph_atlas_g():
    if not len(g) or not nx.is_connected(g) or any(not(g[i].keys()&g[j].keys()) for i,j in g.edges): continue
    if any(len(cl)>=4 for cl in nx.find_cliques(g)):continue
    s=score(g); dif=[]
    for i,j in list(g.edges):
        g.remove_edge(i,j);dif.append(s-score(g));g.add_edge(i,j)
    if dif and max(dif)>0:print(len(g),s,list(g.edges),min(dif),max(dif),sum(dif))
scans.stdin.close();scans.wait()
