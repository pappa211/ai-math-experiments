from flags import *
import random
def trial(g):
    n=len(g)
    E=sum(pair(*e) for e in g.edges())
    Ts=tuple(pairs(S) for S in combinations(range(n),3) if E&pairs(S)==pairs(S))
    @lru_cache(maxsize=5000)
    def cover(T):
        if not T:return 0
        return min(1+cover(tuple(t for t in T if t&a==0)) for a in bits(T[0]))
    @lru_cache(maxsize=5000)
    def pack(T):
        if not T:return 0
        return max(pack(T[1:]),1+pack(tuple(t for t in T if t&T[0]==0)))
    p=pack(Ts)
    if not p:return None
    def ok(A):
        if A.bit_count()+cover(tuple(t for t in Ts if not t&A))<=2*p:return True
        def rec(T,B,b):
            if b+pack(T)<p:return False
            if not T:return B.bit_count()+cover(tuple(t for t in Ts if not t&B))<=2*b
            return rec(tuple(t for t in T if not t&T[0]),B|(T[0]&A),b+1) or rec(T[1:],B,b)
        return rec(Ts,0,0)
    for i in reversed(range(2,n+1)):
        for X in combinations(range(n),i):
            A=E&pairs(X)
            if any(t&A==t for t in Ts):continue
            if not ok(A):return (list(g.edges()),X,p,cover(Ts))
    cover.cache_clear();pack.cache_clear()
if __name__=='__main__':
    random.seed(3212)
    graphs=nx.graph_atlas_g() if len(sys.argv)==1 else (nx.gnp_random_graph(int(sys.argv[1]),random.uniform(.25,.72)) for _ in range(int(sys.argv[2])))
    tot=0
    for g in graphs:
        if len(g)<4:continue
        if r:=trial(g):
            tot+=1
            if tot<=5:print('bad',r,flush=True)
    print('totalbad',tot)
