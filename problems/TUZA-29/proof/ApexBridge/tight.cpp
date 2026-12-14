#define main original_main
#include "active.cpp"
#undef main

Mask freeEdge;
bool canKeep(Mask active){
    for(Mask d:demands)if(!(d&(active^freeEdge)))return true;
    return false;
}
bool findTight(Mask active,Mask avail){
    ++numberTested;
    Mask choose=0;int best=100;
    bool canKeepFree=false;
    for(Mask d:demands){
        if(!(d&(active^freeEdge)))canKeepFree=true;
        if(d&active)continue;
        Mask x=d&avail;if(!x)return false;
        if(sizeOf(x)<best){choose=x;best=sizeOf(x);}
    }
    if(!canKeepFree)return false;
    if(!choose){theAnswer=active;return true;}
    while(choose){
        Mask e=bit(choose);choose^=e;
        avail^=e;
        int i=first(e);
        if(!feasibleAdd(active&~incident[i],e))continue;
        Mask next=avail;
        for(Mask r:trianglesOn[i])if(r&active)next&=~r;
        if(findTight(active|e,next))return true;
    }
    return false;
}
bool tightCheck(bool oneOnly){
    k=0;m=n*(n-1)/2;
    for(int i=0;i<m;++i){trianglesOn[i].clear();incident[i]=0;}
    for(int a=0;a<n;++a)for(int b=0;b<a;++b){
        int i=first(edge(a,b));
        pairVertices[i]=(1<<a)|(1<<b);
        for(int c=0;c<b;++c){
            Mask r=edge(a,b)|edge(b,c)|edge(a,c);
            if((graph&r)==r)triangle[k++]=r;
            for(Mask u=r;u;u^=bit(u))trianglesOn[first(u)].push_back(r);
        }
    }
    for(int i=0;i<m;++i)for(int j=0;j<m;++j)if(pairVertices[i]&pairVertices[j])incident[i]|=Mask(1)<<j;
    packCache.clear();costCache.clear();
    p=pack(graph);t=cost(graph);
    Mask all=(Mask(1)<<m)-1;
    if(2*p<t){theAnswer=0;target=0;budget=p;return true;}
    Mask supp=supported(graph);
    for(budget=p+1; (target=2*budget-t)<=n-1;budget++){
        if(target>=(n-1)&&n>=3)break;
        demands.clear();
        for(int s=0;s<1<<n;++s)if(sizeOf(s)==n-target+1){
            Mask d=0;
            for(Mask u=all;u;u^=bit(u))if((s&pairVertices[first(u)])==pairVertices[first(u)])d|=bit(u);
            demands.push_back(d);
        }
        for(Mask u=all^graph;u;u^=bit(u)){
            freeEdge=bit(u);
            Mask choices=oneOnly?supp:all^freeEdge;
            if(findTight(freeEdge,choices))return true;
        }
    }
    return false;
}
int main(int argc,char**argv){
    int cases=0;
    while(cin>>n>>graph){
        assert(n<=11&&n>=1);
        if(tightCheck(argc==1)){
            cout<<"FAIL n="<<n<<" F="<<graph<<" A="<<theAnswer<<" e="<<freeEdge<<" tau="<<t<<" nu="<<p<<" v>="<<target<<" combined<="<<budget<<endl;
            return 1;
        }
        ++cases;
        if(cases%5000==0)cerr<<"cases="<<cases<<" nodes="<<numberTested<<endl;
    }
    cout<<"PASS cases="<<cases<<" nodes="<<numberTested<<endl;
}
