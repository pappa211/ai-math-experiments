"""Proof exploration. Cost of the all-red core and available private stars."""
from itertools import combinations, product
n = 5
def pair(*args):
    return tuple(sorted(args))
edges, triangles, H, L = [], [], set(), set()
fans = []
for i in range(n):
    pts = [-1, n + 3*i, n + 3*i+1, n+3*i+2, (i+1)%n]
    spokes = [pair(i,x) for x in pts]
    rim = [pair(a,b) for a,b in zip(pts,pts[1:])]
    H.update(spokes)
    L.update(rim)
    edges.extend(spokes + rim)
    fans.append((spokes, rim))
    for j in range(4):
        triangles.append({spokes[j], spokes[j+1],rim[j]})
    triangles.append({spokes[0],spokes[4],pair(-1,(i+1)%n)})
assert H.isdisjoint(L) and len(set(edges)) == 9*n
cost = 2*n+(n+1)//2
allcovers=[]
def search(i,cover):
    if len(cover)+2*(n-i)>cost:
        return
    if i==n:
        if all(cover & tr for tr in triangles):
            assert len(cover)==cost
            allcovers.append(set(cover))
        return
    for k in range(2,cost-len(cover)-2*(n-i-1)+1):
        for choice in combinations(fans[i][0]+fans[i][1],k):
            now=cover.union(choice)
            if not all(now&t for t in triangles[5*i:5*i+4]):
                continue
            if i and not now & triangles[5*i-1]:
                continue
            search(i+1, now)
search(0,set())
print("core covers", len(allcovers))
admissible=[]
for v in range(-1,4*n):
    nbr = [a+b-v for a,b in edges if v in (a,b)]
    for k in range(1,len(nbr)+1):
        for s in combinations(nbr,k):
            if any(pair(a,b) in edges for a,b in combinations(s,2)):
                continue
            star = set(pair(v,x) for x in s)
            if not any(star<=cover for cover in allcovers):
                admissible.append((v,star))
maximal=[(v,t) for v,t in admissible if not any(t<u for w,u in admissible)]
print("admissible maximal stars",len(maximal))
for v,t in maximal:
    if v in (-1,0,n,n+1,n+2):
        print(v,t)
for edge in edges[:9]:
    print("support",edge,sum(edge in t for v,t in maximal))
