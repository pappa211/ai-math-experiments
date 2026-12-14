import sys
from itertools import combinations
from contextlib import redirect_stdout
from io import StringIO
sys.path.insert(0,'proof/JumpControl')
from check_subfamily import cover
H=open('proof/JumpControl/10725.cert').readline().split()
for v in '09':
    F=[t for t in H if v not in t]
    J=[t.replace(v,'') for t in H if v in t]
    for size in reversed(range(1,5)):
        hit,total=0,0
        for M in combinations(J,size):
            if len(set(''.join(M)))!=2*size:continue
            total+=1
            R=[t for t in F if not any(set(e)<=set(t) for e in M)]
            with redirect_stdout(StringIO()):
                x=cover(R,19-2*size)
            if x is None:
                print(v,M,'suffices',len(R),flush=True);hit+=1;break
        print(v,size,total,hit,flush=True)
        if hit:break
