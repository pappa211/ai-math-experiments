/* TUZA-29, private. Solve strong active-edge inequality for supplied F.
Input one graph per line: n then mask on pairs ij indexed by C(j,2)+i for 0<=i<j<n. */
#include <algorithm>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <cstdint>
#include <cstdlib>
#include <cassert>
using namespace std;
using Mask=uint64_t;
using CountMap = unordered_map<Mask,int>;
int sizeOf(Mask u){ return __builtin_popcountll(u); }
int first(Mask u){ return __builtin_ctzll(u); }
Mask bit(Mask u){ return u&-u;}
Mask edge(int i,int j){ if(i>j)swap(i,j); return Mask(1)<<(j*(j-1)/2+i);}
Mask graph, available, theAnswer;
int n,m,k,t,p,target,budget;
Mask triangle[220], incident[64], pairVertices[64];
vector<Mask> trianglesOn[64], demands;
CountMap packCache,costCache;
int numberTested=0;
Mask supported(Mask h){
    Mask s=0;
    for(int i=0;i<k;++i) if((triangle[i]&h)==triangle[i])s|=triangle[i];
    return s;
}
int pack(Mask h){
    h=supported(h);
    if(!h)return 0;
    auto it=packCache.find(h);
    if(it!=packCache.end())return it->second;
    int i=first(h),best=0,bound=sizeOf(h)/3;
    for(auto f:trianglesOn[i]) if((h&f)==f){
        best=max(best,1+pack(h^f));
        if(best>=bound)break;
    }
    if(best<bound)best=max(best,pack(h^bit(h)));
    if(packCache.size()<350000)packCache[h]=best;
    return best;
}
int cost(Mask h){
    h=supported(h);
    if(!h)return 0;
    auto it=costCache.find(h);
    if(it!=costCache.end())return it->second;
    Mask f=0;for(int i=0;i<k;++i)if((triangle[i]&h)==triangle[i]){f=triangle[i];break;}
    int result=64;
    for(;f;f^=bit(f))result=min(result,1+cost(h^bit(f)));
    if(costCache.size()<250000)costCache[h]=result;
    return result;
}
bool feasibleAdd(Mask edges,Mask picks){
    if(sizeOf(picks)+pack(graph^picks)>budget)return false;
    while(edges){
        Mask e=bit(edges);edges^=e;
        if(!feasibleAdd(edges&~incident[first(e)],picks|e))return false;
    }
    return true;
}
bool findActive(Mask active,Mask avail){
    ++numberTested;
    Mask choose=0;int best=100;
    for(Mask d:demands){
        if(d&active)continue;
        Mask x=d&avail;if(!x)return false;
        if(sizeOf(x)<best){choose=x;best=sizeOf(x);}
    }
    if(!choose){theAnswer=active;return true;}
    while(choose){
        Mask e=bit(choose);choose^=e;
        avail^=e;
        int i=first(e);
        if(!feasibleAdd(active&~incident[i],e))continue;
        Mask next=avail;
        for(Mask r:trianglesOn[i])if(r&active)next&=~r;
        if(findActive(active|e,next))return true;
    }
    return false;
}
bool check(){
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
    if(2*p<t){theAnswer=0;target=0;budget=p;return true;}
    for(budget=p; (target=2*budget-t+1)<=n-1;budget++){
        if(target>=(n-1)&&n>=3)break;
        demands.clear();
        for(int s=0;s<1<<n;++s)if(sizeOf(s)==n-target+1){
            Mask d=0;
            for(Mask u=graph;u;u^=bit(u))if((s&pairVertices[first(u)])==pairVertices[first(u)])d|=bit(u);
            demands.push_back(d);
            if(!d)break;
        }
        if(findActive(0,graph))return true;
    }
    return false;
}
int main(){
    int cases=0;
    while(cin>>n>>graph){
        assert(n<=11&&n>=1);
        if(check()){
            cout<<"FAIL n="<<n<<" F="<<graph<<" A="<<theAnswer<<" tau="<<t<<" nu="<<p<<" v>="<<target<<" combined<="<<budget<<endl;
            return 1;
        }
        ++cases;
        if(cases%5000==0)cerr<<"cases="<<cases<<" nodes="<<numberTested<<endl;
    }
    cout<<"PASS cases="<<cases<<" nodes="<<numberTested<<endl;
}
