"""Small projected matching searches. TUZA-29 private."""
from itertools import combinations as pairs, product
def instance(n,E,C):
    C=tuple(C)
    U=set(E)-set(C)
    V=C+tuple(sorted(U))
    def ix(a,b):
        return V.index((a,b)) if (a,b) in V else None
    allfaces=[(ix(a,b),ix(a,c),ix(b,c)) for a,b,c in pairs(range(n),3)]
    Q=sorted(tuple(sorted(f)) for f in allfaces if None not in f)
    S=[[ (a,b) for a,b in pairs(f,2) if a<len(C) ] for f in Q]
    return V,Q,S

def matching(k,Q,F,kind="forest",bound=10**6):
    opt=[[(j,b) for j,(a,b) in enumerate(F) if a==i] for i in range(k)]
    order=sorted(range(k),key=lambda i:len(opt[i]))
    used=set()
    faces=[]
    def good(state):
        graph={}
        for f in state:
            for a,b in pairs(f,2):
                pass
            H=[i for i,g in enumerate(state) if g!=f and set(f)&set(g)]
            graph[state.index(f)]=H
        seen={}
        def dfs(i,p,c):
            if i in seen:
                return kind=="bip" and c==seen[i]
            seen[i]=c
            return all(dfs(j,i,1-c) for j in graph[i] if j!=p)
        return all(i in seen or dfs(i,None,0) for i in graph)
    def visit(d):
        nonlocal bound
        bound-=1
        if d==k or bound<0: return tuple(faces)
        for j,b in opt[order[d]]:
            if b in used: continue
            faces.append(Q[j]);used.add(b)
            if good(faces) and (ok:=visit(d+1)):
                return ok
            used.remove(b);faces.pop()
    return visit(0)

def check(n,E,C,kind="forest",through=True):
    V,Q,S=instance(n,E,C)
    if through:
        for i,f in enumerate(Q):
            if f[1]<len(C) and f[2]>=len(C):
                S[i]=[(f[0],f[1])]
    for F in product(*S):
        if not matching(len(C),Q,F,kind):
            print("witness",kind,V,Q,F,flush=True)
            return F
    print("pass",kind)

def complete(n):
    return n,list(pairs(range(n),2)),[*pairs(range((n+1)//2),2),*pairs(range((n+1)//2,n),2)]
if __name__=="__main__":
    for n in range(4,7):
        check(*complete(n));check(*complete(n),kind="bip")
