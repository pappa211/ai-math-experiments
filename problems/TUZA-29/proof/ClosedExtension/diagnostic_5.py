"""Historical diagnostic only. No certified output."""
from fourpaths import *
c=Counter()
for A in gen():
    c["templates"]+=1
    X=list(possible(A))
    G={e:{f for f in X if e!=f and not augment(A,[e,f]) and not iscycle(A,[e,f])} for e in X}
    for W in genmax(G,X):
        c["maximal_sets"]+=1
        if not any(all(charged(A,e,C,sz) for e in W) for C in (1,2,3) for sz in product((0,1),repeat=4)):
            c["exceptions"]+=1
print(c)
