from subgraph import *
class Relax(Sub):
    def works(self,J):
        def inside(W): return sum(1<<i for i,(u,v) in enumerate(self.edges) if W>>u&1 and W>>v&1 and J>>i&1)
        @lru_cache(None)
        def vc(W):
            E=inside(W)
            if not E: return 0
            x,y=self.edges[(E&-E).bit_length()-1]
            return 1+min(vc(W^(1<<x)),vc(W^(1<<y)))
        for k in range(2,self.n+1):
            for vs in combinations(range(self.n),k):
                W=sum(1<<x for x in vs)
                E=inside(W)
                target=vc(W)
                if not target: continue
                if any(vc(W^(1<<x))==target for x in vs): continue
                if not any(self.forest(P) for P in self.LF(E) if P.bit_count()==target):
                    self.fail=(W,E,target)
                    return False
        return True
    def mincovers(self):
        def go(U,C):
            if not U:
                yield C; return
            t=self.T[(U&-U).bit_length()-1]
            for b in bits(t):
                w=U&~self.S[b]
                if self.tau(w)+1==self.tau(U): yield from go(w,C|b)
        return set(go(self.V,0))
    def find(self):
        def go(J,H):
            U=[X&H for X in self.bad if not X&J]
            if U:
                L=min(U,key=int.bit_count)
                for b in sorted(bits(L),key=lambda b:-sum(bool(b&y) for y in U)):
                    H^=b
                    ans=go(J|b,H)
                    if ans!=None: return ans
                return
            if self.works(J): return J
        return go(0,self.M)
if __name__=='__main__':
    N=Counter()
    for g in nx.graph_atlas_g():
        if list(nx.isolates(g)): continue
        if not g.size() or not all(set(g[x])&set(g[y]) for x,y in g.edges): continue
        z=Relax(g)
        n=m=0
        for C in z.mincovers():
            n+=1
            if z.works(z.M^C): m+=1
            else: bad=C
        N[n==m,m>0]+=1
        if n>m: print(g.name,z.t,m,n,z.show(bad),z.fail,flush=True)
        if m==0:
            J=z.find()
            if J==None: print('FAIL',g.name,z.t,z.edges,z.fail,flush=True); break
            else: print('alternative J',z.show(J))
    print(N)
