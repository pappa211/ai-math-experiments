from itertools import combinations as cp,product
from functools import cache

def edges(clique):
    return frozenset(cp(sorted(clique),2))

def fixtures():
    yield '20-C01', edges(range(6))-{(3,5),(4,5)}
    yield '20-C02', edges([0,1,2,4,5]).union(*map(edges,[(0,1,3),(0,3,6),(1,6,7),(6,7,8),(1,8,9),(8,9,10),(1,10,11),(3,10,11)]))
    yield '21-switch', edges(range(4)).union(*map(edges,[((i-1)%4,i,(i+1)%4,4+i) for i in range(4)]))
    yield '19-star',edges([0,1,2,3,4,5,7])-{(0,5),(5,7),(1,3),(2,4)}

class Model:
    def __init__(self,G):
        V=sorted(set().union(*G))
        self.names=sorted(G)
        self.pos={e:1<<i for i,e in enumerate(self.names)}
        self.G=(1<<len(G))-1
        self.label={self.mask(edges(C)):C for k in (4,3) for C in cp(V,k) if edges(C)<=G}
        self.B=list(self.label)
        self.T=[B for B in self.B if B.bit_count()==3]
        self.through={1<<i:[B for B in self.B if B&(1<<i)] for i in range(len(G))}
        self.pairs={B:list({self.mask([e,f]) for e,f in cp(edges(self.label[B]),2) if set(e).isdisjoint(f)}) for B in self.B if B.bit_count()==6}
    def mask(self,E): return sum(self.pos[e] for e in E)
    def nameset(self,F): return [e for e in self.names if self.pos[e]&F]
    def maxfamilies(self):
        @cache
        def solve(F):
            b=next((b for b in self.B if F&b==b),0)
            if not b: return (0,0),[()]
            e=b&-b
            best,L=solve(F^e)
            for Q in self.through[e]:
                if F&Q!=Q: continue
                (m,k),L1=solve(F^Q)
                score=m+1,k+int(Q in self.pairs)
                if score<best: continue
                blocks=[P+(Q,) for P in L1]
                if score==best: L=L+blocks
                else: best,L=score,blocks
            return best,L
        R=solve(self.G)
        solve.cache_clear()
        return R
    def cover(self,P):
        support=sum(Q for Q in P if Q not in self.pairs)
        budget=2*support.bit_count()//3
        allpairs=[self.pairs[Q] for Q in P if Q in self.pairs]
        def branch(tee,ctr):
            if not tee: return 0
            if ctr==0: return None
            t=min(tee,key=int.bit_count)
            while t:
                e=t&-t
                t^=e
                S=branch([x for x in tee if not x&e],ctr-1)
                if S is not None: return S|e
        for choice in product(*allpairs):
            K=sum(choice)
            z=branch([t&support for t in self.T if not t&K],budget)
            if z is not None:
                C=K|z
                assert C.bit_count()<=2*len(P) and all(t&C for t in self.T)
                return C
    def report(self):
        score,L=self.maxfamilies()
        R=[self.cover(P) for P in L]
        bad=R.count(None)
        print('score',score,'maximizers',len(L),'bad',bad)
        for flag in [False,True]:
            for P,C in zip(L,R):
                if (C is None)==flag:
                    print('Family',[self.label[Q] for Q in P],'cover', self.nameset(C) if C is not None else 'NONE')
                    break

if __name__=='__main__':
    for name,G in fixtures():
        print(name)
        Model(G).report()
