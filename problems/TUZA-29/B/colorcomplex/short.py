from eta import *
def short(z,checkall=False):
    @lru_cache(None)
    def feasible(S,V):
        if not S:return ()
        b=min(bits(S),key=lambda b:(V&z.S[b]).bit_count())
        for mask in bits(z.S[b]&V):
            i=mask.bit_length()-1
            if not z.T[i]&(S^b):
                p=feasible(S^b,V&~(mask|z.A[i]))
                if p!=None:return ((b,z.T[i]),)+p
        return None
    def face(C):
        labels=list(bits(C));t=len(labels)
        for k in range((t-1)//2,0,-1):
            for f in combinations(labels,k):
                S=sum(f)
                p=feasible(S,z.V)
                if p==None:continue
                if all(feasible(S|b,z.V)==None for b in bits(C^S)):
                    return z.show(C),z.show(S),[z.show(x[1]) for x in p]
    for C in z.mincovers():
        r=face(C)
        if r:return r
        if not checkall:return
def rand(n,N):
    random.seed(756)
    for i in range(N):
        g=nx.fast_gnp_random_graph(n,random.uniform(0.35,0.87),seed=i)
        z=Relax(g,False)
        if i%250==0:print(i,flush=True)
        if 4<=z.t<=11:
            r=short(z)
            if r:print('FAIL',i,z.t,z.edges,r,flush=True);break
if __name__=='__main__':
    for g in nx.graph_atlas_g():
        if list(nx.isolates(g)) or not g.size() or not all(set(g[x])&set(g[y]) for x,y in g.edges):continue
        z=Relax(g,False)
        r=short(z,True)
        if r:print('FAIL',g.name,z.t,z.edges,r,flush=True)
    if len(sys.argv)>1:rand(int(sys.argv[1]),int(sys.argv[2]))
