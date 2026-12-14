from eta import *
def family(n,N):
    random.seed(645241)
    z=Relax(nx.complete_graph(n),False)
    for t in range(N):
        if t%1000==0:print(t,flush=True)
        z.V=random.getrandbits(len(z.T))
        if t%3==1:z.V|=random.getrandbits(len(z.T))
        if t%3==2:z.V&=random.getrandbits(len(z.T))
        z.tau.cache_clear()
        z.t=z.tau(z.V)
        if t%5>0:
            e=list(bits(z.V))
            random.shuffle(e)
            for b in e:
                if z.tau(z.V^b)==z.t:z.V^=b
        r=test(z,n<=6)
        if r:
            print('FAIL',n, t, z.t,[''.join(map(str,sorted(set(sum(z.show(x),()))))) for i,x in enumerate(z.T) if z.V>>i&1],r,flush=True)
            break
if __name__=='__main__':family(int(sys.argv[1]),int(sys.argv[2]))
