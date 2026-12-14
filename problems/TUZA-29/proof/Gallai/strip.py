"""A family of graphs with forced projected books. TUZA-29."""
from itertools import combinations as subsets
def side(a,b):
    assert a!=b
    return tuple(sorted((a,b)))
def book(n):
    # n pages sharing xy. A state (a,b,c) means ab -> ac with pivot a.
    x,y="x","y"
    z=["z"+str(j) for j in range(n)]
    A={y,*z}
    B={x}
    left=set(z)
    blocks=[(z[0],y,x,None)]
    for j in range(n-1):
        u,v,w,p,q,r,s=[a+str(j) for a in "uvwpqrs"]
        A.update((v,p,r))
        B.update((u,w,q,s))
        left.update((u,v,w))
        # a,b,c,d: forward triangle abc, backward abd
        blocks.extend([(z[j],p,u,x),(u,q,v,z[j]),(v,r,w,u),(w,s,z[j+1],v),(z[j+1],y,x,w)])
    T=[]
    C=[]
    heads=[]
    for a,b,c,d in blocks:
        ca=side(a,b)
        assert a in left and b not in left
        C.append(ca)
        if d:
            assert heads[-1]==side(a,d)
            T.append(tuple(sorted((a,b,d))))
        heads.append(side(a,c))
        T.append(tuple(sorted((a,b,c))))
    E={side(a,b) for t in T for a,b in subsets(t,2)}
    V=A|B
    assert not A&B
    assert set(C)=={e for e in E if set(e)<=A or set(e)<=B}
    assert len(C)==len(set(C))==len(set(heads))==5*n-4
    assert all(sum(e in C for e in subsets(t,2))==1 for t in T)
    actual=[t for t in subsets(sorted(V),3) if all(e in E for e in subsets(t,2))]
    assert sorted(T)==actual
    assert all(({e for e in subsets(t,2)}&{e for e in subsets(t2,2)})==({side(x,y)} if i%10==j%10==0 else {heads[i//2]} if j==i+1 and i%2==0 else {C[j//2]} if j==i+1 else set()) for i,t in enumerate(T) for j,t2 in enumerate(T) if i<j)
    # τ = n + (n-1)*4 if the rim excluded. If bought, 1+(n-1)*5.
    assert n+4*(n-1)==len(C)==1+5*(n-1)
    print("pages",n,"vertices",len(V),"edges",len(E),"triangles",len(T),"cost",len(C))
if __name__=="__main__":
    for n in (2,3,4,5,17):book(n)
