from equality import *
def forests(R,t):
    for F in combinations(R,t):
        Q=list(F)
        while Q:
            r=next((p for p in Q if sum(1 for q in Q if not set(p).isdisjoint(q))<=2),None)
            if not r:break
            Q.remove(r)
        else: yield F
def label(j):
    z=1
    while z*(z+1)//2<=j:z+=1
    return (j-z*(z-1)//2,z)
def summarize(n):
    ts=list(combinations(range(n),3));tt=triples(n)
    for R in reps(n):
        E=[tt[i] for i in R]
        t=crit(E,False)
        if not t: continue
        print('block',' '.join(''.join(map(str,ts[i])) for i in R))
        supports=set(s for r in E for s in r)
        fs=list(forests(E,t))
        for s in sorted(supports):
            avoid=[F for F in fs if not any(s in e for e in F)]
            if avoid:
                dbl=[j for j in supports if all(sum(j in e for e in F)==2 for F in avoid)]
                if dbl:print('  avoid',label(s),'dbl',[label(j) for j in dbl])
if __name__=='__main__':summarize(6)
