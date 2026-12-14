from four import *
def charged(A,e,C,sz):
    if not survive(A,e,C):return True
    if min(e)>=4:return False
    return any(sz[u%4]==u//4 and len(A[u%4])>=2 and ((u%4)^C) in A[u%4] for u in e)
def iscycle(A,X):
    for u,v in X:
        if min(u,v)<4:continue
        for t,s in X:
            if min(t,s)<4 and max(t,s)<4:continue
            a,b,c,d=u%4,v%4,t%4,s%4
            if len({a,b,c,d})!=4:continue
            for i,j in [(a,b),(b,a)]:
                if c in A[i] and j in A[c] and d in A[j] and i in A[d]:return True
    return False
def genmax(G,N,X=(),Y=()):
    if not N and not Y:yield X
    while N:
        e=N.pop()
        yield from genmax(G,[f for f in N if f in G[e]],X+(e,),[f for f in Y if f in G[e]])
        Y=tuple(Y)+(e,)
def testall():
    bad=[]
    for A in gen():
        X=list(possible(A))
        G={e:{f for f in X if not augment(A,[e,f]) and not iscycle(A,[e,f])} for e in X}
        for W in genmax(G,X):
            if not any(all(charged(A,e,C,sz) for e in W) for C in (1,2,3) for sz in product((0,1),repeat=4)):
                bad.append((A,W))
    print(len(bad))
    for A,W in bad[:20]:print(A,W,[tuple(e for e in W if survive(A,e,C)) for C in (1,2,3)])
if __name__=='__main__':testall()
