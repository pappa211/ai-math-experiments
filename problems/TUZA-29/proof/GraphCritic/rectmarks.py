from rookrect import *
def P(t,a,b,s,c,e):
    m=2*t+1; R=m; H=m+1
    caps=[((4*r-3+t+1+a)%m,(4*r-3+t+1)%m) for r in range(1,t+1)]
    S=[((4*r+b)%m,(4*r)%m) for r in range(1,t)]
    return caps+S+[((-2+s)%m,(-2)%m), (R,R) if c==0 else ((4*t+t+1)%m,R),(0 if e==0 else 2,H)]
def valid(M):
    g=nx.Graph([(x,-y-1) for x,y in M])
    return max(d for x,d in g.degree())<=2 and nx.is_forest(g)
if __name__=='__main__':
    import itertools
    for t in range(1,33):
        g,C,S=rect(t)
        L=endpoints(g)
        ok=[]
        for args in itertools.product([-1,1],[-2,2],[-2,2],[0,1],[0,1]):
            M=P(t,*args)
            if valid(M) and all(len(set(M)&set(c))==1 for c in L): ok.append(args)
        print(t,ok[:4])
