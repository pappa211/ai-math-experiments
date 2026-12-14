from equality import *
def af(R,n):
    m=len({j for e in R for j in e})
    t=(m-1)//2
    while t>0 and not launch(R,t)[0]: t-=1
    return t
def scan(n):
    ts=list(combinations(range(n),3));tt=triples(n)
    count=0
    kinds={}
    for R in reps(n):
        E=[tt[i] for i in R]
        if not connected(E):continue
        m={j for e in E for j in e}
        pts={j for i in R for j in ts[i]}
        t=af(E,n)
        if not all(launch([e for e in E if j not in e],t)[0] for j in m):continue
        count+=1
        x=tuple(sum(1<<i for i in row) for row in E)
        h=tau(x)
        critical=all(tau(x[:i]+x[i+1:])<h for i in range(len(x)))
        kinds[(len(pts),len(m)-2*t,h-t,critical)]=kinds.get((len(pts),len(m)-2*t,h-t,critical),0)+1
        if 2*(len(m)-2*t)>len(pts) or critical:
            print(n,t,h,len(m),critical,' '.join(''.join(map(str,ts[i])) for i in R))
    print(count,kinds)
if __name__=='__main__':scan(6)
