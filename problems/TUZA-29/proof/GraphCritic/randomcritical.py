from relax import *
import random
def shrink(g):
    z=Relax(g,False)
    U=z.V
    L=list(bits(z.M)); random.shuffle(L)
    for b in L:
        if z.tau(U&~z.S[b])==z.t:
            U&=~z.S[b]
            g.remove_edge(*z.show(b)[0])
    g.remove_nodes_from(list(nx.isolates(g)))
    return nx.convert_node_labels_to_integers(g)
if __name__=='__main__':
    N=Counter()
    random.seed(331)
    for attempt in range(10000):
        n=random.choice([8,8,9,9,10])
        p=random.uniform(.46,.85)
        g=nx.fast_gnp_random_graph(n,p,seed=random.randint(0,2**32-1))
        if sum(nx.triangles(g).values())>105: continue
        g=shrink(g)
        if len(g)<=7 or not nx.is_connected(g): continue
        z=Relax(g)
        try:
            J=z.solve()
            if J==None:
                print('FAIL',g,z.t,z.edges,z.tried,[z.show(P) for P in z.forbidden],flush=True)
                break
            N[n]+=1
        except OverflowError: N['skips']+=1
        if attempt%100==0: print(attempt,N,flush=True)
    print('done',N)
