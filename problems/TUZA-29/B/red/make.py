src=open('B/forest/label.cpp').read()
A=src.index(' bool af(')
B=src.index(' void dfs(',A)
src=src[:A]+r'''
 int cost(Mask R){
    if(!R)return 0;
    int res=64;
    for(Mask s=E[ix(R)];s;s-=low(s))
        res=min(res,1+cost(R&~T[ix(s)]));
    return res;
 }
 bool enough(int need,Mask A,Mask R){
    ++calls;
    if(need<=0||need<=cost(R))return true;
    while(2*cnt(A)+cnt(R)>=need&&A){
        Mask f=low(A);A^=f;
        if(enough(need-2,A&~Adj[ix(f)],R&~Adj[ix(f)]))return true;
    }
    return false;
 }
 bool assign(Mask left,Mask A,Mask B){
    Mask R=0;
    for(Mask z=A;z;z-=low(z))if(!(E[ix(z)]&~left))R|=low(z);
    return enough(k,A^R,R);
 }
''' + src[B:]
open('B/red/red.cpp','w').write(src)
open('B/red/run.py','w').write(open('B/forest/label.py').read().replace('scratch/label','scratch/red'))
