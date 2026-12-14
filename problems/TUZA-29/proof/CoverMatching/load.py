from itertools import product
n=5
def check(bo,bi,bx,by,bz):
    for O in (0,1):
      for S in product([0,1], repeat=n):
        cost=O*bo+bi*sum(S)
        def opt(i,a,b):
            f=-1
            for X,Y,Z in product([0,1], repeat=3):
                pts=[O,X,Y,Z,S[(i+1)%n]]
                for c,d,e,g in product([0,1],repeat=4):
                    h=[a,c,d,e,g]
                    if any(t>p or t>S[i] for p,t in zip(pts,h)):continue
                    if a*g*b:continue
                    w=sum(h)+sum(pts[j]*pts[j+1]*(1-h[j]*h[j+1]) for j in range(4))-bx*X-by*Y-bz*Z
                    f=max(f,w)
            return f
        opts=[{(a,b):opt(i,a,b) for a,b in product([0,1],repeat=2)} for i in range(n)]
        for A in product([0,1],repeat=n):
            if any(a and (not O or not v) for v,a in zip(S,A)):continue
            now=sum(opts[i][A[i],A[(i+1)%n]] for i in range(n))
            if now>cost+1e-6:
                return False,(O,S,A,cost,now)
    return True,None
for vals in [(2,3,1,1,1),(4.5,2.5,1,1,1),(4,2.6,1,1,1)]:
    print(vals,check(*vals))
