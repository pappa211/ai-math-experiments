from itertools import combinations
V=range(6)
E=[(x,y) for x,y in combinations(V,2) if x//2!=y//2]
rows=[a for a in combinations(range(12),3) if len({v for i in a for v in E[i]})==6]
done=[[r[:2] for r in rows if r[2]==i] for i in range(12)]
result={}
def f(C,k):
    i=len(C)
    if i==12:
        edges=[[E[j] for j in range(12) if C[j]==s] for s in range(k)]
        supports=[set(x for e in p for x in e) for p in edges]
        for i,j,third in rows:
            rr=[i,j,third]
            for v in rr:
                t,u=[e for e in rr if e!=v]
                if C[t]==C[u]!=C[v]:
                    T=set(E[t]+E[u])
                    if sum(set(e)<=T for e in edges[C[t]])==2:return
        groups=[{v//2 for v in a} for a in supports]
        key=max(map(len,supports)),max(map(len,edges)),max(map(len,groups)),k
        if key not in result:result[key]=[0,edges]
        result[key][0]+=1
        return
    for c in range(k+1):
        if all(C[a]==C[b] or c==C[a] or c==C[b] for a,b in done[i]):
            f(C+[c],max(c+1,k))
f([],0)
print('edges',E,'matchings',rows)
print('count',sum(v[0] for v in result.values()))
for k,v in sorted(result.items()):print(k,v)
