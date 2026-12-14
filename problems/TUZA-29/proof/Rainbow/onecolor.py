import itertools,random,sys
from functools import cache
def system(n):
    E=list(itertools.combinations(range(n),2))
    X={e:1<<i for i,e in enumerate(E)}
    T=[(X[a,b]|X[a,c]|X[b,c],(a,b,c)) for a,b,c in itertools.combinations(range(n),3)]
    Q=[t for t,abc in T if not t&1]
    w=[X[0,v]|X[1,v] for v in range(2,n)]
    def pack():
        random.shuffle(Q)
        S=0; P=[]
        for t in Q:
            if not t&S and random.random()<0.9:
                S|=t; P.append(t)
        return S,P
    def cut(S):
        Z=[x for x in w if x&S==x]
        if len(Z)<2: return
        A=[t for t in Q if t&S==t]
        B=[[] for _ in E]
        for i,t in enumerate(A):
            r=t
            while r:
                bit=r&-r; r^=bit
                B[bit.bit_length()-1].append(1<<i)
        B=[sum(row) for row in B]
        def get(t):
            while t:
                bit=t&-t; t^=bit
                yield B[bit.bit_length()-1]
        H=[list(get(t)) for t in A]
        @cache
        def solve(D):
            if not D:return 0
            R=H[(D&-D).bit_length()-1]
            return 1+min(solve(D&~m) for m in R)
        K=2**len(A)-1
        t=solve(K)
        if any(solve(K&~p&~q)+2!=t for p,q in map(get,Z)): return
        mask={K}
        for p,q in map(get,Z):
            mask={D&~m for D in mask for m in (p,q)}
        if min(solve(D) for D in mask)+len(Z)>t:return t,Z
    for i in range(int(sys.argv[1])):
        S,P=pack()
        data=cut(S)
        if data:
            print('found',n, i,[abc for t,abc in T if t in P],data,flush=True)
            break
    else:print('none',n,flush=True)
random.seed(20261214)
for n in map(int,sys.argv[2:]):system(n)
