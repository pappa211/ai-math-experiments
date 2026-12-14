// Exploratory search. On n=10 test pair-avoidance on 20-critical systems.
// H represented by up to 120 triples, each covering 3 binomial(n,2) indices.
#include <cstdint>
#include <algorithm>
#include <vector>
#include <iostream>
#include <iomanip>
#include <random>
#include <cassert>
using namespace std;
using E=uint64_t;
using T=__uint128_t;
constexpr int N=10, M=N*(N-1)/2, B=N*(N-1)*(N-2)/6;
constexpr E all=(1ull<<M)-1;
constexpr T whole=(T(1)<<B)-1;
int bit(E x){return __builtin_ctzll(x);}
int pc(E x){return __builtin_popcountll(x);}
int id(T x){return E(x)?bit(E(x)):64+bit(E(x>>64));}
int count_t(T x){return pc(E(x))+pc(E(x>>64));}
int p[N][N];
string text[B];
T stars[M], closed[B];
E sides[B],spokes[N];
long long nodes=0,packnodes=0;
E result=0;
bool cover(T H,E forbid,int b, E chosen=0){
 ++nodes;
 while(H && b>0){
   int n=count_t(H);
   if(n<=b){E s=chosen;while(H){int i=id(H);E ok=sides[i]&~forbid;if(!ok)return false;int e=bit(ok);s|=1ull<<e;H&=~stars[e];}result=s;return true;}
   int best=-1,d=0;
   int freq[N]={};
   for(E a=all&~forbid;a;a&=a-1){
     int e=bit(a);int c=count_t(H&stars[e]); ++freq[c];if(c>d){best=e;d=c;}
   }
   int need=n;
   for(int j=d,left=b;j>=1 && left;--j){int k=min(left,freq[j]);need-=j*k;left-=k;}
   if(need>0)return false;
   if(d==1)return false;
   E x=1ull<<best;
   if(cover(H&~stars[best],forbid,b-1,chosen|x))return true;
   forbid|=x;
   E forced=0;
   for(T h=H&stars[best];h;h&=h-1){
      E z=sides[id(h)]&~forbid;
      if(!z)return false;
      if((z&(z-1))==0)forced|=z;
   }
   for(E z=forced;z;z&=z-1)H&=~stars[bit(z)];
   chosen|=forced;
   b-=pc(forced);
 }
 if(!H){result=chosen;return b>=0;}
 return false;
}
T packresult=0;
bool decomp(T H,E missing,T P){
 ++packnodes;
 if(!missing){packresult=P;return true;}
 T choices=0;
 int d=100;
 for(E a=missing;a;a&=a-1){
    T t=stars[bit(a)]&H;
    int c=count_t(t);
    if(!c)return false;
    if(c<d){d=c;choices=t;if(c==1)break;}
 }
 for(T a=choices;a;a&=a-1){
    int i=id(a);
    if(decomp(H&~closed[i],missing&~sides[i],P|(T(1)<<i)))return true;
 }
 return false;
}
vector<E> leaves;
void gen(int v,E used){
 if(v==N){if(pc(used)==6)leaves.push_back(used);return;}
 if(used&spokes[v])return gen(v+1,used);
 for(int u=v+1;u<N;++u)if(!(used&spokes[u]))gen(v+1,used|(1ull<<p[u][v]));
}
void print(T F){for(T a=F;a;a&=a-1) cout<<' '<<text[id(a)]; cout<<'\n';}
int main(int argc,char**argv){
 int m=0,b=0;
 for(int i=0;i<N;++i)for(int j=i+1;j<N;++j){
    p[i][j]=p[j][i]=m; spokes[i]|=1ull<<m; spokes[j]|=1ull<<m;++m;
 }
 for(int i=0;i<N;++i)for(int j=i+1;j<N;++j)for(int k=j+1;k<N;++k){
    text[b]=to_string(i)+to_string(j)+to_string(k);
    E z=(1ull<<p[i][j])|(1ull<<p[i][k])|(1ull<<p[j][k]);sides[b]=z;
    for(E a=z;a;a&=a-1)stars[bit(a)]|=T(1)<<b;
    ++b;
 }
 for(int i=0;i<B;++i)for(E a=sides[i];a;a&=a-1)closed[i]|=stars[bit(a)];
 for(int i=0;i<N;++i)for(E z=spokes[i];z;z=(z-1)&spokes[i])if(pc(z)==3)gen(0,z);
 assert(leaves.size()==12600);
 mt19937 rng(101229);
 int iter=argc>1?atoi(argv[1]):1;
 for(int a=0;a<iter;++a){
   vector<int> seq;
   for(int i=0;i<B;++i)seq.push_back(i);
   shuffle(seq.begin(),seq.end(),rng);
   T F=whole;
   for(int i:seq){
     if(!cover(F^(T(1)<<i),0,19))F^=T(1)<<i;
   }
   assert(!cover(F,0,19));
   cout<<"iteration "<<a<<" nodes "<<nodes<<" members "<<count_t(F)<<" seconds "<<double(clock())/CLOCKS_PER_SEC<<"\n"<<flush;
   int pass=0;
   E ok[M]={};
   vector<T> cert;
   shuffle(leaves.begin(),leaves.end(),rng);
   for(E z:leaves){
     bool test=false;
     for(E x=z;x;x&=x-1)if(z&~ok[bit(x)]){test=true;break;}
     if(!test)continue;
     T H=F;
     for(E x=z;x;x&=x-1)H&=~stars[bit(x)];
     if(!decomp(H,all^z,0))continue;
     cert.push_back(packresult);
     for(E x=z;x;x&=x-1)ok[bit(x)]|=z;
   }
   for(int i=0;i<M;++i)pass+=pc(ok[i]);
   cout<<"covered "<<pass<<" / "<<M*M<<" certificates "<<cert.size()<<" packnodes "<<packnodes<<"\n"<<flush;
   if(pass==M*M){
     cout<<"F";print(F);
     for(T t:cert){cout<<"P";print(t);}
     return 0;
   }
 }
 return 0;
}
