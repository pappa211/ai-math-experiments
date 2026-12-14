#define main original_main
#include "../ApexBridge/active.cpp"
#undef main

long total=0, nontriv=0;
bool checkCore(Mask A, Mask avail){
    Mask choose=0, crit=0;int best=100;
    for(Mask d:demands){
        Mask hit=d&A;
        if(hit){if(!(hit&(hit-1)))crit|=hit;continue;}
        Mask x=d&avail;if(!x)return false;
        if(sizeOf(x)<best){choose=x;best=sizeOf(x);}
    }
    if(crit!=A)return false;
    if(!choose){
        ++total;
        if(sizeOf(A)>target)++nontriv;
        if(cost(graph^A)!=t-target||pack(graph^A)!=budget-target){theAnswer=A;return true;}
        return false;
    }
    while(choose){
        Mask e=bit(choose);choose^=e;
        avail^=e;
        int i=first(e);
        if(!feasibleAdd(A&~incident[i],e))continue;
        Mask next=avail;
        for(Mask r:trianglesOn[i])if(r&A)next&=~r;
        if(checkCore(A|e,next))return true;
    }
    return false;
}
bool solve(){
    k=0;m=n*(n-1)/2;
    for(int i=0;i<m;++i){trianglesOn[i].clear();incident[i]=0;}
    for(int a=0;a<n;++a)for(int b=0;b<a;++b){
        int i=first(edge(a,b));
        pairVertices[i]=(1<<a)|(1<<b);
        for(int c=0;c<b;++c){
            Mask r=edge(a,b)|edge(b,c)|edge(a,c);
            if((graph&r)==r){triangle[k++]=r;for(Mask u=r;u;u^=bit(u))trianglesOn[first(u)].push_back(r);}
        }
    }
    for(int i=0;i<m;++i)for(int j=0;j<m;++j)if(pairVertices[i]&pairVertices[j])incident[i]|=Mask(1)<<j;
    packCache.clear();costCache.clear();
    p=pack(graph);t=cost(graph);
    for(budget=p; (target=2*budget-t)<=n-1;budget++){
        if(target<3)continue;
        demands.clear();
        for(int s=0;s<1<<n;++s)if(sizeOf(s)==n-target+1){
            Mask d=0;
            for(Mask u=graph;u;u^=bit(u))if((s&pairVertices[first(u)])==pairVertices[first(u)])d|=bit(u);
            demands.push_back(d);
            if(!d)break;
        }
        if(checkCore(0,graph))return true;
    }
    return false;
}
int main(){
    int cases=0;
    while(cin>>n>>graph){
        assert(n<=11&&n>=1);
        if(solve()){
            cout<<"FAIL n="<<n<<" F="<<graph<<" A="<<theAnswer<<" tau="<<t<<" nu="<<p<<" vc="<<target<<" p="<<budget<<" tau0="<<cost(graph^theAnswer)<<" nu0="<<pack(graph^theAnswer)<<endl;
            return 1;
        }
        ++cases;
    }
    cout<<"PASS cases="<<cases<<" cores="<<total<<" nontrivial="<<nontriv<<endl;
}
