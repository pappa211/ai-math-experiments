from itertools import combinations as cp,product,permutations
from collections import Counter
from testfamily import edges,Model

def normalize(V,pairs):
    l=list(V)
    for x,y in pairs:
        a,b=sorted((l[x],l[y]))
        if a!=b:l=[a if v==b else v for v in l]
    return tuple(l)

def run(profile,orient,cap=20000):
    # 0,1,2 are T corners and 3,4,5 their opposite tips. 6+2j and 7+2j are extra vertices and tips.
    owners=[]; groups=[[],[],[]];bounds=[[] for _ in range(3)]; witnesses=[]
    for i,k in enumerate(profile):
        A,B,X=(i+1)%3,(i+2)%3,i+3
        witnesses.append((A,B,X))
        for bit,t in enumerate([A,B]):
            if (k>>bit)&1:
                j=len(owners)
                q=t if orient[j] else X
                u=X if orient[j] else t
                owners.append([q,u,6+j*2,7+j*2])
                groups[i].append(j)
                bounds[i]+= [(u,7+j*2),(6+j*2,7+j*2)]
            else:bounds[i].append((t,X))
    n=6+len(owners)*2
    P=[[0,1,2]]+[o[:3] for o in owners]
    G=P+witnesses+[o[1:] for o in owners]
    H=sum(bounds,[])
    stats=Counter()
    valid=[]
    seen=set()
    def search(V):
        if V in seen or len(seen)>=cap:return
        seen.add(V)
        if len(set(V[:6]))!=6:return
        def rep(s):return tuple(V[i] for i in s)
        def es(s):return frozenset(rep(s))
        if any(len(es(s))<3 for s in G):return
        if any(len(es(o))<4 for o in owners):return
        F=set().union(*(edges(rep(s)) for s in G))
        if any(edges(L)<=F for L in cp(set(V),4)):return
        packed=set().union(*(edges(rep(s)) for s in P))
        Hset=set(tuple(sorted(rep(s))) for s in H)
        if packed&Hset:return
        for j,k in cp(range(len(owners)),2):
            a,b=owners[j],owners[k]
            if len(es(a[:3])&es(b[:3]))>=2:
                if V[a[0]]!=V[b[0]] or es(a[1:3])!=es(b[1:3]):
                    for r in [b[:3],[b[0],b[2],b[1]]]:
                        W=normalize(V,list(zip(a[:3],r)))
                        if W!=V:search(W)
                    return
        if any(len(es(a[:3])&{0,1,2})>=2 for a in owners):return
        for i,j in cp(range(3),2):
            if not any(es(u)==es(v) for u in bounds[i] for v in bounds[j]):
                for u in bounds[i]:
                    for v in bounds[j]:
                        for p in (v,v[::-1]):search(normalize(V,zip(u,p)))
                return
        for a in cp(set(V),3):
            if edges(a)<=F:
                s=edges(a)&packed
                if not s or len(s)==1 and s<=edges([0,1,2]):return
                if len(s)==1 and any(tuple(sorted(rep(e))) in s for o in owners for e in [o[:2],o[:3:2]]):return
        k=len(set(es(a) for a in P))
        m=Model(F)
        def augment(TE,need):
            if need==0:return True
            if len(TE)<need:return False
            union=0
            for t in TE:union|=t
            if union.bit_count()<3*need:return False
            return any(augment([u for u in TE[i+1:] if not u&t],need-1) for i,t in enumerate(TE))
        if augment(m.T,k+1):stats['nonmax']+=1;return
        valid.append((V,[rep(o) for o in owners],F))
    search(tuple(range(n)))
    return len(seen),valid,stats

if __name__=='__main__':
    for profile in [(1,1,1),(1,1,2),(1,1,3),(1,2,3),(2,1,3),(1,3,3),(3,3,3)]:
        sc=Counter()
        tot=0
        for o in product((0,1),repeat=sum(x.bit_count() for x in profile)):
            n,v,s=run(profile,o,100000)
            sc+=s
            sc['states']+=n
            sc['cap']+=int(n>=100000)
            if v:
                if tot==0:print('example',profile,o,v[0],flush=True)
                tot+=len(v)
        print(profile,sc,tot,flush=True)
