"""Historical diagnostic only. No certified output."""
from fourpaths import *
c=Counter();bad=[]
for A in gen():
    X=list(possible(A))
    G={e:{f for f in X if not augment(A,[e,f]) and not iscycle(A,[e,f])} for e in X}
    for W in genmax(G,X):
        opts=[C for C in (1,2,3) if any(all(charged(A,e,C,sz) for e in W) for sz in product((0,1),repeat=4))]
        n=min(sum(survive(A,e,C) for e in W) for C in opts)
        c[len(opts),n]+=1
        if n:bad.append((A,W,opts))
print(c,len(bad))
for A,W,opts in bad[:10]:print(A,W,opts,[tuple(e for e in W if survive(A,e,C)) for C in (1,2,3)])
