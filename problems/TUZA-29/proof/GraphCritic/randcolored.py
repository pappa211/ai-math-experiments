from colored import *
import random
if __name__=='__main__':
    random.seed(53921)
    N=Counter()
    for trial in range(40000):
        n=random.choice([8,9,10,11,12])
        g=nx.empty_graph(n)
        E=list(combinations(range(n),2))
        random.shuffle(E)
        p=random.uniform(.35,.82)
        for x,y in E:
            if random.random()<p and not set(g[x])&set(g[y]):g.add_edge(x,y)
        q=random.uniform(.35,.94)
        F=[(x,y) for x,y in E if not g.has_edge(x,y) and set(g[x])&set(g[y]) and random.random()<q]
        h=g.copy();h.add_edges_from(F)
        h.remove_edges_from([(x,y) for x,y in h.edges if not set(h[x])&set(h[y])])
        if h.size()<2*len(F)+(n-1)//2 or len(F)>11 or len(F)<5:continue
        z=Relax(h,False)
        C=sum(1<<i for i,e in enumerate(z.edges) if e in F)
        if z.t==len(F):continue
        a=attack(z,C)
        N[n]+=1
        if a:print('FAIL',n,z.t,z.edges,a,flush=True);break
        if trial%500==0:print(trial,N,flush=True)
    print('done',N)
