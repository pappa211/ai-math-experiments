#define main oldmain
#include "../ApexBridge/active.cpp"
#undef main
Mask ind[2048];
int h,s,na,nv,mn;
int partners[12];
long long passed=0,wanted=0,witness=0;
bool fail;
int jcap;
int olduse;
int bestFree, bestTot;
void evalJ(Mask V,Mask chosen,int sz){
    bestTot=max(bestTot,sz+pack(graph^chosen));
    if(sz>bestFree && pack(graph^chosen)==h)bestFree=sz;
    if(!V||(sz+sizeOf(V)/2<=bestFree && sz+sizeOf(V)/2+h<=bestTot))return;
    int a=first(V);V^=bit(V);
    evalJ(V,chosen,sz);
    for(int W=V&partners[a];W;W&=W-1){
        int b=__builtin_ctz(W);
        evalJ(V^(1<<b),chosen|edge(a,b),sz+1);
    }
}
bool maximalOnly;
bool core(Mask W,Mask U,Mask chosen,Mask vec,int val){
    if(chosen){
        ++wanted;
        bool all=true;
        Mask ext=ind[U];
        for(Mask r=ext;r;r^=bit(r))if(pack(graph^chosen^bit(r))==h){all=false;break;}
        if(all){
            ++witness;
            bestFree=bestTot=0;
            evalJ(U|vec,0,0);
            int q=sizeOf(chosen);
            if(bestFree==q || !maximalOnly){
                int j=bestTot-h-q;
                if(val>2*(h+j)){
                  cout<<"FAIL n="<<nv<<" F="<<graph<<" U="<<U<<" M="<<chosen<<" m="<<q<<" mmax="<<bestFree<<" h="<<h<<" t="<<t<<" k="<<bestTot<<" j="<<j<<" tauU="<<val<<endl;
                  return true;
                }
            }
        }
    }
    for(Mask L=W;L;L^=bit(L)){
        int a=first(L); Mask rem=L^bit(L);
        for(int S=rem&partners[a];S;S&=S-1){
            int b=__builtin_ctz(S);Mask M=chosen|edge(a,b);
            if(pack(graph^M)!=h)continue;
            if(core(rem^(1<<b),U,M,vec|(1<<a)|(1<<b),val))return true;
        }
    }
    return false;
}
bool solve(){
    n=nv+1;k=0;m=n*(n-1)/2;
    for(int i=0;i<n;++i)partners[i]=0;
    for(int i=0;i<m;++i)trianglesOn[i].clear();
    for(int a=0;a<n;++a)for(int b=0;b<a;++b){
        int i=first(edge(a,b));
        pairVertices[i]=(1<<a)|(1<<b);
        if(edge(a,b)&graph)partners[a]|=1<<b,partners[b]|=1<<a;
        for(int c=0;c<b;++c){
            Mask r=edge(a,b)|edge(b,c)|edge(a,c);
            if((graph|((1LL<<m)-(1LL<<(nv*(nv-1)/2))))&r) {
                Mask extras=((1LL<<m)-(1LL<<(nv*(nv-1)/2)));
                if((r&(graph|extras))!=r)continue;
                triangle[k++]=r;for(Mask u=r;u;u^=bit(u))trianglesOn[first(u)].push_back(r);
            }
        }
    }
    packCache.clear();costCache.clear();
    h=pack(graph);t=cost(graph);s=2*h-t;
    int V=(1<<nv)-1;
    if(nv-3<=s)return false;
    for(int U=1;U<=V;U++){
        int r=__builtin_popcount(U);
        if(r<s+2||r>nv-2)continue;
        Mask E=0,sp=0;
        for(Mask w=graph;w;w^=bit(w))if(!(pairVertices[first(w)]&~U))E|=bit(w);
        if(sizeOf(E)<=s)continue;
        ind[U]=E;
        for(int w=U;w;w&=w-1)sp|=edge(__builtin_ctz(w),nv);
        int val=cost(graph|sp);
        if(val<=2*h)continue;
        ++passed;
        if(core(V^U,U,0,0,val))return true;
    }
    return false;
}
int main(int argc,char**argv){
    int cases=0;
    maximalOnly=argc==1;
    while(cin>>nv>>graph){
        assert(nv<=10&&nv>=1);
        if(solve())return 1;
        ++cases;
    }
    cout<<"PASS cases="<<cases<<" suspicious="<<passed<<" free="<<wanted<<" saturated="<<witness<<endl;
}
