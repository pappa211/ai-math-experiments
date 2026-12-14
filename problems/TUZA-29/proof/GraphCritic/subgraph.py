import networkx as nx
from itertools import combinations
from functools import lru_cache
from collections import Counter
def bits(s):
    while s:
        b=s&-s
        yield b
        s^=b
class Sub:
    def __init__(self,g,full=True):
        self.g=g
        self.n=n=len(g)
        self.edges=edges=sorted(tuple(sorted(e)) for e in g.edges)
        self.M=M=(1<<len(edges))-1
        D={e:1<<i for i,e in enumerate(edges)}
        self.T=T=[sum(D[e] for e in combinations(c,2)) for c in combinations(range(n),3) if all(e in D for e in combinations(c,2))]
        self.S=S={b:sum(1<<i for i,t in enumerate(T) if t&b) for b in bits(M)}
        self.V=V=(1<<len(T))-1
        self.A=A=[sum(1<<j for j,u in enumerate(T) if j!=i and t&u) for i,t in enumerate(T)]
        @lru_cache(None)
        def tau(U):
            if not U: return 0
            t=T[(U&-U).bit_length()-1]
            return 1+min(tau(U&~S[b]) for b in bits(t))
        self.tau=tau
        self.t=tau(V)
        self.cache={}
        if full:
            bad=[]
            @lru_cache(None)
            def permitted(E):
                U=V
                for b in bits(E): U&=~S[b]
                return E.bit_count()+tau(U)==self.t
            for k in range(2,n+1):
                for vs in combinations(range(n),k):
                    E=sum(D.get(e,0) for e in combinations(vs,2))
                    if all(x&~E for x in bad) and not permitted(E): bad.append(E)
            self.bad=bad
            self.permitted=permitted
    def show(self,P):
        return [e for i,e in enumerate(self.edges) if P>>i&1]
    def forest(self,P,lim=10**6):
        if P in self.cache: return self.cache[P]
        k=self.t
        T,A,V,S=self.T,self.A,self.V,self.S
        good=[i for i,t in enumerate(T) if (t&P).bit_count()<2]
        good.sort(key=lambda i:bool(T[i]&P))
        avail=sum(1<<i for i in good)
        rank={i:j for j,i in enumerate(good)}
        cnt=0
        root=1<<len(A)
        marks=sum(1<<i for i,t in enumerate(T) if t&P)
        def find(U,co,k):
            nonlocal cnt
            cnt+=1
            if cnt>lim: raise OverflowError
            if not k: return True
            while U.bit_count()>=k:
                i=min((b.bit_length()-1 for b in bits(U)),key=rank.get)
                v=1<<i
                U^=v
                touch=A[i]|(root if marks&v else 0)
                if any((c&touch).bit_count()>1 for c in co): continue
                W=sum(c for c in co if c&touch)|v
                co2=[c for c in co if not c&touch]+[W]
                if find(U,co2,k-1): return True
            return False
        r=find(avail,[root],k)
        self.cache[P]=r
        return r
    def LF(self,E):
        def go(U,P,comp,one,two):
            while U:
                b=U&-U
                U^=b
                u,v=self.edges[b.bit_length()-1]
                pair=(1<<u)|(1<<v)
                if two&pair or any(c&pair==pair for c in comp): continue
                C=[c for c in comp if not c&pair]+[sum(c for c in comp if c&pair)|pair]
                yield from go(U,P|b,C,one^pair,two|(one&pair))
                yield P|b
        yield from go(E,0,[],0,0)
    def solve(self):
        forbidden=[]
        tried=0
        def go(J,H):
            nonlocal tried
            if any(not P&~J for P in forbidden): return
            U=[X&H for X in self.bad if not X&J]
            if U:
                L=min(U,key=int.bit_count)
                for b in sorted(bits(L),key=lambda b:-sum(bool(b&y) for y in U)):
                    H^=b
                    ans=go(J|b,H)
                    if ans!=None: return ans
                return
            tried+=1
            for P in self.LF(J):
                if not self.forest(P):
                    for b in list(bits(P)):
                        if not self.forest(P^b): P^=b
                    forbidden.append(P)
                    return
            return J
        self.forbidden=forbidden
        ans=go(0,self.M)
        self.tried=tried
        return ans
if __name__=='__main__':
    N=Counter()
    for g in nx.graph_atlas_g():
        if list(nx.isolates(g)): continue
        if not g.size() or not all(set(g[x])&set(g[y]) for x,y in g.edges): continue
        z=Sub(g)
        J=z.solve()
        if J==None: print('FAIL',g.name,z.t,z.tried,z.edges,[z.show(P) for P in z.forbidden],flush=True); break
        N[z.tried]+=1
        if z.tried>1: print(g.name,z.t,z.tried,z.show(J),flush=True)
    print(N)
