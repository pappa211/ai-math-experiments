// Explore a two-port extension of the two-layer claim. H chosen critical by
// deletion. C is minimum, p and q outside C. We ask if there is an assignment
// with p excluded in the first layer and q in the second, provided p,q are
// ground-disjoint and deleting both lowers the cover cost by at most one.
// Compile with clang++ -O3 -std=c++17. First arg number of points <=10,
// second trial count (0 to exhaust all families, n<=6 only), optional seed.
#include <algorithm>
#include <iostream>
#include <numeric>
#include <random>
#include <unordered_map>
#include <vector>
#include <cstdint>
#include <cassert>
using namespace std;
using F=__uint128_t; using E=uint64_t;
inline int ix(F f) {return E(f)?__builtin_ctzll(E(f)):64+__builtin_ctzll(E(f>>64));}
inline int pc(F f) {return __builtin_popcountll(E(f))+__builtin_popcountll(E(f>>64));}
struct Hash {size_t operator()(F f)const{return E(f)^(E(f>>64)*0xc0590cc6bf36a15bULL);}};
unordered_map<F,int,Hash> tab;
int n,e,m; E pairbit[11][11],sides[128],indep[64],points[64]; string face[128],res[64];
F star[64],over[128],H;
long long nc,n2,ne,na,nb,ncalls;
void initialize(){
 for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){
    res[e]=to_string(i)+to_string(j);pairbit[i][j]=E(1)<<e;
    points[e++]=(E(1)<<i)|(E(1)<<j);
 }
 for(int i=0;i<e;++i)for(int j=0;j<e;++j)if(!(points[i]&points[j]))indep[i]|=E(1)<<j;
 for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)for(int k=j+1;k<n;++k){
    face[m]=to_string(i)+to_string(j)+to_string(k);
    sides[m]=pairbit[i][j]|pairbit[j][k]|pairbit[i][k];
    for(E b=sides[m];b;b&=b-1)star[ix(b)]|=F(1)<<m;
    m++;
 }
 for(int i=0;i<m;++i)for(E b=sides[i];b;b&=b-1)over[i]|=star[ix(b)];
}
int cost(F h){
 if(!h)return 0;
 auto it=tab.find(h);if(it!=tab.end())return it->second;
 int t=100;
 for(E b=sides[ix(h)];b;b&=b-1)t=min(t,1+cost(h&~star[ix(b)]));
 tab[h]=t;return t;
}
bool assign(E c,F l,F r){
 ncalls++;
 if(!c)return true;
 int k=999,x=-1;
 for(E b=c;b;b&=b-1){
    int a=ix(b); int h=pc(star[a]&l)+pc(star[a]&r); if(!h)return false;
    if(h<k)k=h,x=a;
 }
 c^=E(1)<<x;
 for(F b=l&star[x];b;b&=b-1)if(assign(c,l&~over[ix(b)],r))return true;
 if(l!=r)for(F b=r&star[x];b;b&=b-1)if(assign(c,l,r&~over[ix(b)]))return true;
 return false;
}
void report(const char*what,E c,int p,int q){
 cout<<what<<" H";
 for(F b=H;b;b&=b-1)cout<<" "<<face[ix(b)];
 cout<<" C";for(E b=c;b;b&=b-1)cout<<" "<<res[ix(b)];
 cout<<" p,q "<<res[p]<<" "<<res[q]<<endl;
}
void check(E c){
 nc++;E required=0;int t=pc(c);
 for(int p=0;p<e;p++)if(!(c&(E(1)<<p)) && (star[p]&H) && cost(H&~star[p])==t-1 && !assign(c,H&~star[p],H&~star[p])){
    required|=E(1)<<p;
    if(!assign(c,H&~star[p],H)) {if(nb++<5)report("DUPLICATE",c,p,p);}
 }
 for(E i=required;i;i&=i-1)for(E j=(i&(i-1));j;j&=j-1){
    int p=ix(i),q=ix(j);
    if(cost(H&~star[p]&~star[q])!=t-1)continue;
    n2++;
    bool disjoint=bool(indep[p]&(E(1)<<q));
    if(disjoint)ne++;
    if(!assign(c,H&~star[p],H&~star[q])){
      if(disjoint){report("SPLIT FAIL",c,p,q);exit(0);}
      if(!(star[p]&star[q]&H)&&na++<5)report("ADJ FAIL",c,p,q);
    }
 }
}
void covers(F h,E c,E ban){
 if(!h)return check(c);
 int t=cost(h);
 for(E b=sides[ix(h)]&~ban;b;b&=b-1){
    F r=h&~star[ix(b)];
    if(cost(r)==t-1)covers(r,c|(b&-b),ban);
    ban|=b&-b;
 }
}
int main(int argc,char**argv){
 assert(argc>=3);n=atoi(argv[1]);int N=atoi(argv[2]);assert(n>=3&&n<=10);initialize();
 mt19937_64 rng(argc>3?atoi(argv[3]):7017);
 int crit=0;
 if(!N){
    assert(n<=6);
    for(H=1;H<(F(1)<<m);H++){
      int t=cost(H);bool ok=true;
      for(F b=H;b;b&=b-1)if(cost(H^(b&-b))==t){ok=false;break;}
      if(ok)crit++,covers(H,0,0);
    }
 }else{
    vector<int>ord(m);iota(ord.begin(),ord.end(),0);
    for(int i=0;i<N;i++){
      if(tab.size()>2000000)tab.clear();
      H=0; int density=7+rng()%min(84,530/n);
      for(int j=0;j<m;j++)if(rng()%100<density)H|=F(1)<<j;
      int t=cost(H);shuffle(ord.begin(),ord.end(),rng);
      for(int j:ord)if((H>>j&1)&&cost(H^(F(1)<<j))==t)H^=F(1)<<j;
      if(H)crit++,covers(H,0,0);
    }
 }
 cout<<"n="<<n<<" critical="<<crit<<" covers="<<nc<<" forcedpairs="<<n2<<" disjoint="<<ne<<" adjfail="<<na<<" dup="<<nb<<" calls="<<ncalls<<endl;
}
