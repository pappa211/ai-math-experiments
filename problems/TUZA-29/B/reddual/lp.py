# Exploratory search for a mixture of threshold proofs
import numpy as np,sys
def constraints(n=18,kind=1):
 a=np.arange(1,n+1,dtype=float);p=np.arange(1,2*n+1,dtype=float)
 def F(x):return a>x+1e-8
 def H(x):return p>x+1e-8
 def w(r):return max(r/2,2*r-n)
 seen=set()
 def row(k,f,h):
    z=np.concatenate([f*1.,h*(-1.)])
    key=z.tobytes()
    if key in seen or np.max(z)<1e-9:return
    seen.add(key);L.append((k,z))
 L=[]
 for t in range(2*n+1):
    for u in range(2*n+1):
        r=max(t/2,t+u-n)
        s=max(2*t-n,2*u-n,t/2,u-r,2*n-2*r,2*n/3)
        if kind<1:s=n
        row(('cut',t,u,r,s),1.*F(r)+F(s),1.*H(t)+H(u))
        if kind>=2:
            r=max(r,u-max(t/2,2*max(t,u)-n))
            s=max(2*t-n,2*u-n,t/2,u-r)
            row(('mix',t,u,r,s),a/n*(1.*F(r)+F(s)),1.*H(t)+H(u))
        if kind>=3:
            for r_ in range(int(np.ceil(max(t/2,t+u-n))),n):
                s=max(2*t-n,2*u-n,t/2,u-r_)
                row(('mix2',t,u,r_,s),a/n*(1.*F(r_)+F(s)),1.*H(t)+H(u))
                if kind>=4:
                    row(('boost',t,u,r_,s), np.maximum(a/n*F(r_),F(max(r_,2*n-s-r_)))+np.maximum(a/n*F(s),F(max(s,2*n-2*min(s,r_)))),1.*H(t)+H(u))
                s=max(s,2*n-2*r_,2*n/3)
                row(('cut2',t,u,r_,s),1.*F(r_)+F(s),1.*H(t)+H(u))
 for t in range(n+1):
    if kind>=1:row(('red',t),a/n*F(w(t)),H(t))
 return L,a,p
def solve(n=8,kind=1):
 L,a,p=constraints(n,kind)
 b=np.array([z for k,z in L]+[np.concatenate([a*0,p])])
 b=np.vstack([b,np.concatenate([-a,p*0])])
 D=np.array([0.]*(len(L))+[1.,0.]);b=np.column_stack([b,D])
 rows,cols=b.shape[0]-1,b.shape[1]-1
 B=np.arange(rows)+cols;N=np.arange(cols)
 for it in range(10000):
    R=np.nonzero(b[rows,:cols]<-1e-8)[0]
    if R.size==0:break
    s=R[np.argmin(N[R])]
    J=np.nonzero(b[:rows,s]>1e-8)[0]
    if J.size==0:raise ValueError('unbounded')
    rat=b[J,cols]/b[J,s]
    W=J[rat<=rat.min()+1e-10]
    i=W[np.argmin(B[W])]
    tmp=b[i,:].copy()
    v=b[:,s].copy()/b[i,s]
    b-=v[:,None]*tmp[None,:]
    b[i,:]=tmp/tmp[s]
    b[:,s]=-v;b[i,s]=1/tmp[s]
    B[i],N[s]=N[s],B[i]
 else:print('limit')
 print(n,kind,len(L),it,round(b[-1,-1],7))
 x=np.zeros(cols+rows);x[B]=b[:-1,-1]
 print('a',[(i+1,round(float(x[i]),5)) for i in range(n) if x[i]>1e-7])
 print('p',[(i+1,round(float(x[n+i]),5)) for i in range(2*n) if x[n+i]>1e-7])
 for j,w in enumerate(N):
    if w>=cols and w-cols<len(L) and b[rows,j]>1e-6:print(L[w-cols][0],round(b[rows,j],5))
if __name__=='__main__':solve(*map(int,sys.argv[1:]))
