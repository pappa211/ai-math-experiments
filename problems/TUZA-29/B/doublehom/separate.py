"""Separated cover cost across single apex. Exploratory graph probes."""
from B.doublehom.dummy import *
def check(g,cap=35,tf=True,anylink=False):
    E=[tuple(sorted(e)) for e in g.edges]
    ids={e:1<<i for i,e in enumerate(E)}
    tris=[]
    for c in nx.enumerate_all_cliques(g):
        if len(c)>3:break
        if len(c)==3:tris.append((c,sum(ids[e] for e in itertools.combinations(sorted(c),2))))
    if not tris or len(tris)>cap:return
    rows=[t for c,t in tris];allr=(1<<len(rows))-1
    S=sumset(rows)
    incident={b:sum(1<<i for i,t in enumerate(rows) if t&b) for b in bits(S)}
    adj={1<<i:sumset(incident[b] for b in bits(t)) for i,t in enumerate(rows)}
    @lru_cache(50000)
    def pack(Y):
        if not Y:return 0
        b=Y&-Y
        return max(1+pack(Y&~adj[b]),pack(Y^b))
    @lru_cache(50000)
    def tau(Y):
        if not Y:return 0
        b=Y&-Y
        return 1+min(tau(Y&~incident[i]) for i in bits(rows[b.bit_length()-1]))
    k=pack(allr);full=None
    root=Counter()
    for x in g:
        links=sum(1<<i for i,(t,r) in enumerate(tris) if x in t)
        if not links or (not anylink and any(x in c and len(c)>3 for c in nx.find_cliques(g))):continue
        c=tau(allr^links)
        h=tau(links)
        root[c+h-2*k]+=1
        if c+h>2*k:
            if full==None:full=tau(allr)
            print('FAIL',k,c,h,full,'x',x,'E',[e for e,z in ids.items() if z&S],flush=True)
            break
    pack.cache_clear();tau.cache_clear()
    return root
if __name__=='__main__':
    n,num,seed,tf,anylink=map(int,sys.argv[1:]);fn=Counter();tic=time.monotonic()
    for i,g in enumerate(graphs(n,num,seed,tf)):
        h=check(g,tf=tf,anylink=anylink)
        if h:fn.update(h)
        if sum(x for k,x in fn.items() if k>0)>=5:break
        if i%1000==999:print(i+1,fn,round(time.monotonic()-tic,1),flush=True)
    print('done',i+1,fn,round(time.monotonic()-tic,1))
