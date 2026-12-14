from relax import *
import random
def check(g,all=False):
    z=Relax(g,False)
    V=z.V
    C=0
    while V:
        t=z.T[(V&-V).bit_length()-1]
        b=random.choice([e for e in bits(t) if z.tau(V&~z.S[e])+1==z.tau(V)])
        C|=b
        V&=~z.S[b]
    if not z.works(z.M^C):
        W,E,target=z.fail
        print('FAIL',g,z.t,z.edges,z.show(C),list(bits(W)),z.show(E),target,flush=True)
        return False
    return True
if __name__=='__main__':
    random.seed(141535)
    N=Counter()
    for attempt in range(10000):
        n=random.choice([8,8,8,9,9,10])
        p=random.uniform(.31,.82)
        g=nx.fast_gnp_random_graph(n,p,seed=random.randint(0,2**32-1))
        g.remove_edges_from([(x,y) for x,y in g.edges if not set(g[x])&set(g[y])])
        if len([x for x in g if g.degree(x)])<=7: continue
        if sum(nx.triangles(g).values())>115: continue
        try:
            if not check(g): break
            N[n]+=1
        except OverflowError: N['skips']+=1
        if attempt%100==0: print(attempt,N,flush=True)
    print('done',N)
