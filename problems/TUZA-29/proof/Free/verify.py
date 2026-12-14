"""Independent checker of the small Paley packing certificates. Standard library only."""
from itertools import combinations
from pathlib import Path
import json

def require(ok):
    if not ok:
        raise ValueError("certificate check failed")

Q = {1,2,4,8,9,13,15,16}
root = Path(__file__).resolve().parent
base_edges = [(i,j) for i,j in combinations(range(17),2) if (i-j)%17 in Q]
base_tri = [t for t in combinations(range(17),3)
            if all(e in base_edges for e in combinations(t,2))]
require(len(base_edges)==len(base_tri)==68)

def check(m, triangles, n):
    require(len(triangles)==n)
    used=set()
    for t in triangles:
        require(len(t)==3 and len(set(t))==3)
        require(all(isinstance(i,int) and 0<=i<17*m for i in t))
        for u,v in combinations(sorted(t),2):
            require((u//m-v//m)%17 in Q)
            require((u,v) not in used)
            used.add((u,v))
    return {(u,v) for u,v in combinations(range(17*m),2)
            if (u//m-v//m)%17 in Q and (u,v) not in used}

covered=set()
base=json.loads((root/'base.json').read_text())
for rows in base.values():
    require(all(isinstance(k,int) and 0<=k<68 for k in rows))
    leave=check(1,[base_tri[k] for k in rows],20)
    require(len(leave)==8 and (0,1) in leave)
    covered.update(leave)
require(covered==set(base_edges))
print(f'{len(base)} base witnesses cover every pair normalized at edge 0-1')

double=json.loads((root/'double.json').read_text())
require(set(map(int,double))==Q)
for b0, triangles in double.items():
    b=int(b0)
    leave=check(2,triangles,88)
    require(len(leave)==8 and (0,2) in leave)
    if b==1:
        require({(0,2),(0,3),(1,2),(1,3)}<=leave)
    else:
        require((1,2*b) in leave)
print(f'{len(double)} doubled witnesses cover all split-endpoint cases')

