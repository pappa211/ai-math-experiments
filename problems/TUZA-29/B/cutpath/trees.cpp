// Random matched dual trees realized in K4-free graphs, possibly with repeated vertices.
#include <cstdio>
#include <vector>
#include <set>
#include <map>
#include <algorithm>
#include <random>
#include <array>
#include <cassert>
using namespace std;
using Z=unsigned long long;
using tri=array<int,3>;
constexpr int N=60;
int key(int a,int b){return min(a,b)*N+max(a,b);}
int i1(int e){return e/N;}int i2(int e){return e%N;}
int count(Z w){return __builtin_popcountll(w);}
Z bit(int i){return 1ULL<<i;}
int fst(Z w){return __builtin_ctzll(w);}
mt19937 gen;
struct Tree{
 int n=0,k=0;
 Z nbr[N]={},X[N*N]={},Y[N*N]={},forward[N]={};
 int xy[N]={};
 bool center[N*N]={};
 vector<int> S;
 bool link(int u,int v,int color,int i){
    if(u==v)return false;
    int e=key(u,v);
    if(color==0){
        if(X[e]||Y[e])return false;
        center[e]=true;xy[i]=e; X[e]=Y[e]=bit(i);
    }
    if(color==1){if(X[e])return false;X[e]=bit(i);}
    if(color==2){if(Y[e])return false;Y[e]=bit(i);}
    if(!(nbr[u]&bit(v))){
        if(forms4(u,v))return false;
        nbr[u]|=bit(v);nbr[v]|=bit(u);S.push_back(e);
    }else{
        if(!X[e]||!Y[e])return false;
        forward[fst(X[e])]|=Y[e];
    }
    return true;
 }
 bool forms4(int u,int v){
    Z a=nbr[u]&nbr[v];
    for(Z b=a;b;b&=b-1)if(nbr[fst(b)]&a)return true;
    return false;
 }
 bool add(int a,int b,int p,int q,int h){
   if(p==q)return false;
   forward[k]=bit(k);
   if(!link(a,b,0,k)||!link(a,p,h,k)||!link(b,p,h,k)||!link(a,q,3-h,k)||!link(b,q,3-h,k))return false;
   for(int j=0;j<=k;j++)for(int i=0;i<=k;i++)if(forward[i]&bit(j))forward[i]|=forward[j];
   k++;n=max(n,max(p,max(a,max(b,q)))+1);return true;
 }
 bool blocked(int e,int f,int g){
    Z src=Y[e]|Y[f]|Y[g],dst=X[e]|X[f]|X[g];
    for(;src;src&=src-1)if(forward[fst(src)]&dst)return true;
    return false;
 }
 bool valid(){
    for(int e:S){
        int a=i1(e),b=i2(e);for(Z z=nbr[a]&nbr[b];z;z&=z-1){
           int c=fst(z);if(c>b&&!blocked(e,key(a,c),key(b,c)))return false;
        }
    }return true;
 }
 void print(){
    printf("k%d n%d\n",k,n);
    for(int i=0;i<k;i++){
        printf(" %d [",i);for(int e:S)if(X[e]&bit(i))printf(" %d.%d",i1(e),i2(e));
        printf("] [");for(int e:S)if(Y[e]&bit(i))printf(" %d.%d",i1(e),i2(e));printf("]\n");
    }
 }
 vector<tri> wants(bool weak){
    vector<tri> ans;
    for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){
      int e=key(a,b);
      if(center[e])continue;
      bool add=!(nbr[a]&bit(b));
      if(add&&forms4(a,b))continue;
      if(add&&!weak){
        bool ok=true;
        for(Z r=nbr[a]&nbr[b];r;r&=r-1){
            int c=fst(r);if(!blocked(e,key(a,c),key(b,c))){ok=false;break;}
        }
        if(!ok)continue;
      }
      for(Z r=nbr[a]&nbr[b];r;r&=r-1){
         int c=fst(r),f=key(a,c),g=key(b,c);
         if(center[f]||center[g]||(!add&&c<b)||!blocked(e,f,g))continue;
         ans.push_back({e,f,g});
      }
    }return ans;
 }
};
int effort;
bool cover(const vector<tri>& q,int w){
    if(int(q.size())<=w)return true;
    if(w==0)return false;
    if(++effort>30000)return true; // pruning only, no proof from absence of hits
    int d[N*N]={};int p=0;
    for(auto t:q)for(int z:t)p=max(p,++d[z]);
    if(p*w<int(q.size()))return false;
    tri b;int best=100000;
    for(auto t:q){
       int l=d[t[0]]+d[t[1]]+d[t[2]];
       if(l<best)best=l,b=t;
    }
    sort(b.begin(),b.end(),[&](int x,int y){return d[x]>d[y];});
    for(int e:b){
       vector<tri> nn;for(auto t:q)if(e!=t[0]&&e!=t[1]&&e!=t[2])nn.push_back(t);
       if(cover(nn,w-1))return true;
    }return false;
}
int main(int argc,char**argv){
    int K=atoi(argv[1]),T=atoi(argv[2]),pct=atoi(argv[3]);gen.seed(atoi(argv[4]));
    int cnt[6]={},maxraw=-1;
    for(int it=0;it<T;it++){
       Tree s;if(!s.add(0,1,2,3,1))return 22;
       int mode=gen()%4;
       for(;s.k<K;){
         bool done=false;
         for(int step=0;step<100&&!done;step++){
             int e;
             for(;;){
                e=s.S[gen()%s.S.size()];
                if(s.X[e]&&s.Y[e])continue;
                if(step<50&&mode<3&&!s.X[e])continue;
                if(step<35&&mode<2&&!(s.X[e]&bit(s.k-1)))continue;
                break;
             }
             int a=i1(e),p=i2(e);if(gen()%2)swap(a,p);
             int h=s.X[e]?2:1;
             int b=(step<85&&int(gen()%100)<pct)?gen()%s.n:s.n;
             int n=max(s.n,b+1);int q=(step<85&&int(gen()%100)<pct)?gen()%s.n:n;
             if(s.X[key(b,p)]||s.Y[key(b,p)]||s.X[key(q,b)]||s.Y[key(q,b)]||s.X[key(q,a)]||s.Y[key(q,a)]||s.X[key(a,b)]||s.Y[key(a,b)])continue;
             Tree t=s;
             if(t.add(a,b,p,q,h)&&t.valid()){s=t;done=true;}
         }
         if(!done)break;
       }
       if(s.k<K)continue;
       ++cnt[4];
       for(int weak=1;weak>=0;weak--){
          auto q=s.wants(weak);maxraw=max(maxraw,int(q.size()));
          if(int(q.size())<K)break;
          effort=0;
          if(!cover(q,K-1)){
             for(int h=0;h<=1;h++){
                 if(h&&cover(q,K))break;
                 if(cnt[2*weak+h]++==0){
                    printf("price>%d weak=%d turn=%d q=%zu\n",K-1+h,weak,it,q.size());s.print();
                    for(auto t:q)printf(" %d.%d.%d",i1(t[0]),i2(t[0]),i1(t[1])==i1(t[0])?i2(t[1]):i1(t[1]));printf("\n");fflush(stdout);
                 }
             }
          }else break;
       }
    }
    printf("K%d wanted%d actual%d maxraw%d bad=%d,%d weakbad=%d,%d\n",K,T,cnt[4],maxraw,cnt[0],cnt[1],cnt[2],cnt[3]);
    return 0;
}
