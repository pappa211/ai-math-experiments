from block import *
from avoidable import *
def examine(n):
    ts=list(combinations(range(n),3));tt=triples(n)
    stats={}
    for R in reps(n):
        E=[tt[i] for i in R]
        if not connected(E):continue
        t=af(E,n)
        tr=tuple(sum(1<<i for i in row) for row in E)
        if tau(tr)!=t-1: continue
        fs=list(forests(E,t))
        m={j for e in E for j in e}
        forced=[z for z in m if all(sum(z in e for e in F)==2 for F in fs)]
        stats[len(forced)]=stats.get(len(forced),0)+1
        if len(forced)>=3:
            price=tau(tuple(row for e,row in zip(E,tr) if set(e).isdisjoint(forced)))+len(forced)
            print(t-1,price,' '.join(''.join(map(str,ts[i])) for i in R), list(map(label,forced)))
    print(stats)
if __name__=='__main__':examine(6)
