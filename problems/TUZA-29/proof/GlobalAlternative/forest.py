from itertools import combinations
def triples(n):
    return [tuple(i*(i-1)//2+j for j,i in combinations(t,2)) for t in combinations(range(n),3)]
def launch(E,t,depth=100000):
    m=len(E)
    E=list(E)
    groups={}
    by=[]
    for i,e in enumerate(E):
        for j in e: by.append(j)
    sizes={i:by.count(i) for i in set(by)}
    order=sorted(range(m),key=lambda i:-sum(sizes[j] for j in E[i]))
    E=[E[i] for i in order]
    for i,e in enumerate(E):
        for j in e:groups[j]=groups.get(j,0)|(1<<i)
    adj=[sum(groups[j] for j in e)-(3<<i) for i,e in enumerate(E)]
    calls=0
    def traverse(old,discard,comp,F):
        nonlocal calls
        calls+=1
        if calls>depth: raise TimeoutError
        if len(F)>=t:
            return [order[i] for i in F]
        left=old
        while left.bit_count()+len(F)>=t:
            i=(left&-left).bit_length()-1; left^=1<<i
            merge=1<<i
            no=discard
            touched=[]
            for j,(block,nb) in enumerate(comp):
                if nb&(1<<i):
                    touched.append(j)
                    merge|=block
            no|=sum(0 for _ in ())
            keep=[c for j,c in enumerate(comp) if j not in touched]
            n=adj[i]
            for j in touched:
                no|=n&comp[j][1]
                n|=comp[j][1]
            q=traverse(left&~no,no,keep+[(merge,n)],F+[i])
            if q:return q
        return None
    try: return traverse((1<<m)-1,0,[],[]),calls
    except TimeoutError: return 'TIME', calls
def test(E,f):
    if not isinstance(f,list): return
    C=[{i} for i in f]
    for i,j in combinations(f,2):
        if not set(E[i])&set(E[j]):continue
        a=next(x for x in C if i in x)
        b=next(x for x in C if j in x)
        assert a!=b
        C.remove(a);C.remove(b);C.append(a|b)
    return len(C)
if __name__=='__main__':
    for n in range(4,14):
        E=triples(n)
        f,c=launch(E,n*(n-1)//2-n*n//4,depth=50000)
        print(n, f,c,test(E,f),flush=True)
