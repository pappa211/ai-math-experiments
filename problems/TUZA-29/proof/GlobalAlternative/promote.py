from forced import *
def get_t(E):
    return tau(tuple(sum(1<<i for i in row) for row in E))
def examine(n):
    ts=list(combinations(range(n),3));tt=triples(n)
    for R in reps(n):
        E=[tt[i] for i in R]
        if not connected(E):continue
        t=af(E,n)
        if get_t(E)!=t-1:continue
        support=set(j for e in E for j in e)
        plus={}
        for e in tt:
            if e in E:continue
            if not launch(E+[e],t+1)[0]:
                for j in set(e)-support:plus.setdefault(j,[]).append(e)
        for j,d in plus.items():
            if get_t(E+d)==t:
                print(t,' '.join(''.join(map(str,ts[i])) for i in R),'promote',label(j),[''.join(map(str,ts[tt.index(e)])) for e in d])
if __name__=='__main__':examine(6)
