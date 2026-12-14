from relax import *
def attack(z,C):
    t=C.bit_count()
    if t<=z.t or t*2>=z.M.bit_count():return
    if any(not T&C for T in z.T):return
    opts={b:[T for T in z.T if T&b] for b in bits(C)}
    if any(not any((T&C)==b for T in opts[b]) for b in opts): return
    def forest(colors,co):
        if not colors:return True
        opts2={b:[T for T in opts[b] if all((c&T).bit_count()<2 for c in co)] for b in colors}
        b=min(colors,key=lambda x:len(opts2[x]))
        for T in opts2[b]:
            # co stores components of triangles, must retain multiplicities of edges as saturated
            if any(c&T&z.M and (c>>z.M.bit_length())&T for c in co): continue
            Q=[c for c in co if c&T]
            U=sum(Q)
            W=U|T|((U&T)<<z.M.bit_length())
            if forest([e for e in colors if e!=b],[c for c in co if not c&T]+[W]):return True
        return False
    if forest(list(opts),[]): return
    @lru_cache(None)
    def vc(L):
        if not L:return 0
        p=L[0]
        return 1+min(vc(tuple(t for t in L if not t&b)) for b in bits(p))
    for k in range(t,0,-1):
        for X in combinations(opts,k):
            L=tuple(T^b for b in X for T in opts[b])
            if vc(L)<k:return
            seen=sum(b for b in bits(z.M^C) if any(t&b for t in L))
            if seen.bit_count()<k+1:return
            graph=nx.Graph(z.show(seen|sum(X)))
            if seen.bit_count()<k+len(nx.max_weight_matching(graph,maxcardinality=True)):return
    return z.show(C)
def cover_candidates(z,U,C=0):
    if U==0:
        yield C
        return
    if C.bit_count()>=z.M.bit_count()//2: return
    t=z.T[(U&-U).bit_length()-1]
    for b in bits(t):
        yield from cover_candidates(z,U&~z.S[b],C|b)
if __name__=='__main__':
    N=Counter()
    for g in nx.graph_atlas_g():
        if list(nx.isolates(g)):continue
        if not g.size() or not all(set(g[x])&set(g[y]) for x,y in g.edges):continue
        z=Relax(g,False)
        for C in set(cover_candidates(z,z.V)):
            a=attack(z,C)
            N[len(g)]+=1
            if a: print('FAIL',g.name,z.t,z.edges,a,flush=True); exit()
    print('done',N)
