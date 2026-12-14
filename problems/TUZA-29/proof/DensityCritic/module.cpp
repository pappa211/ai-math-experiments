/* Search terminal gadgets with three labelled ports. See modules.md. */
#include <algorithm>
#include <array>
#include <bitset>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>
#include <unordered_map>
using namespace std;
using M=uint64_t;
constexpr int ncap=11;
M E[ncap][ncap];
int u[64],v[64];
int n,m;
M support;
int degree[64];
vector<M> T, I[64];
long long counts[16];
int low(M x){return __builtin_ctzll(x);}
int sizeM(M x){return __builtin_popcountll(x);}
unordered_map<M,int> R,C;
int pack(M avail){
 auto it=R.find(avail);if(it!=R.end())return it->second;
 M unused=avail; int best=0;
 for(M a=avail;a;a&=a-1){
  int e=low(a); bool ok=false;
  for(auto t:I[e])if((avail&t)==t){ok=true;break;}
  if(!ok) {unused^=(M(1)<<e);continue;}
  best=pack(unused^(M(1)<<e));
  for(auto t:I[e])if((unused&t)==t){
   best=max(best,1+pack(unused^t));
   if(3*(best+1)>sizeM(unused))break;
  }
  break;
 }
 R.emplace(avail,best);return best;
}
int cover(M avail){
 auto it=C.find(avail);if(it!=C.end())return it->second;
 M t=0;for(auto x:T)if((avail&x)==x){t=x;break;}
 if(!t)return 0;
 int b=99;
 for(;t;t&=t-1)b=min(b,1+cover(avail^(t&-t)));
 C.emplace(avail,b);return b;
}
bool coverOK(M port){
 M need;for(auto t:T){
  bool good=false;
  for(M s=port;;s=(s-1)&port){
   if((s&(t&port))==(t&port)&&cover(support^s)==sizeM(t&~s)+cover(support&~(s|t))) {good=true;break;}
   if(!s)break;
  }
  if(!good)return false;
 }
 return true;
}
bool connected(){
 M a=support&-support,b=0;
 while(a!=b){
  b=a;
  for(auto t:T)if(a&t)a|=t;
 }
 return a==support;
}
int excess;
bool found;
void run(M edges){
 counts[0]++;
 m=sizeM(edges); if(m<7)return;
 int limit=(m-excess)/4;
 T.clear();
 M hit=0,twice=0; int greedy=0;M done=0;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(E[i][j]&edges)for(int k=j+1;k<n;k++){
  M t=E[i][j]|E[i][k]|E[j][k];
  if((edges&t)!=t)continue;
  if(!(done&t)){done|=t;if(++greedy>limit)return;}
  T.push_back(t);twice|=hit&t;hit|=t;
 }
 if(hit!=edges||sizeM(edges^twice)>3)return;
 support=edges;
 if(!connected())return;
 counts[1]++;
 R.clear();C.clear();
 for(M a=edges;a;a&=a-1)I[low(a)].clear();
 for(auto t:T)for(M a=t;a;a&=a-1)I[low(a)].push_back(t);
 int r=pack(edges);
 if(r>limit)return;
 counts[2]++;
 for(M a=edges;a;a&=a-1)for(M b=a&(a-1);b;b&=b-1)for(M c=b&(b-1);c;c&=c-1){
  M p=(a&-a)|(b&-b)|(c&-c);
  if((twice|p)!=edges||pack(edges^p)!=r-1)continue;
  bool good=true;
  for(M d=p;d;d&=d-1)if(pack((edges^p)|(d&-d))!=r){good=false;break;}
  if(!good)continue;
  counts[3]++;
  if(!coverOK(p))continue;
  counts[4]++;
  for(M d=p;d&&good;d&=d-1)for(auto t:T)if(!(t&(d&-d))){
   if(pack(edges&~(t|(d&-d)))<r-1&&((t&p)||pack(edges&~(t|p))<r-2)){good=false;break;}
  }
  if(!good)continue;
  counts[5]++;
  for(auto t:T)for(auto x:T)if(!(x&t)){
   if(pack(edges&~(t|x))<r-2&&(((t|x)&p)||pack(edges&~(t|x|p))<r-3)){good=false;break;}
  }
  if(!good)continue;
  counts[6]++;
  for(M z=edges;z&&good;z&=z-1)for(M d=z&(z-1);d;d&=d-1){
   M f=(z&-z)|(d&-d);
   if(pack(edges&~f)<r&&((f&p)||pack(edges&~(f|p))<r-1)){good=false;break;}
  }
  if(!good)continue;
  counts[7]++;
  if(!found){
   cout<<"n "<<n<<" rank "<<r<<" edges "<<m<<", tau "<<cover(edges)<<" J:";
   for(M a=edges;a;a&=a-1)cout<<" "<<u[low(a)]<<v[low(a)];
   cout<<" ports:"; for(M a=p;a;a&=a-1)cout<<" "<<u[low(a)]<<v[low(a)];
   cout<<endl;found=true;
  }
 }
}
int main(int argc,char**argv){
 int add=atoi(argv[1]);excess=atoi(argv[2]);
 n=7+add;int l=0;
 for(int j=1;j<n;j++)for(int i=0;i<j;i++){u[l]=i;v[l]=j;E[i][j]=E[j][i]=M(1)<<l++;}
 M base;
 while(cin>>base){
 
 int d[7]={};
 for(M x=base;x;x&=x-1){d[u[low(x)]]++;d[v[low(x)]]++;}
 int mind=*min_element(d,d+7);
 if(add==0){run(base);continue;}
 if(add==1){
  for(int a=0;a<128;a++){int da=sizeM(a);if(da<2||da>mind+1)continue;
   bool ok=true;for(int i=0;i<7;i++)if(d[i]+((a>>i)&1)<da){ok=false;break;}
   if(ok)run(base|(M(a)<<21));
  }
 } else {
 for(int a=0;a<128;a++)for(int c=0;c<=1;c++){
  int da=sizeM(a)+c;if(da<2||da>mind+2)continue;
  bool ok=true;int req=0;
  for(int i=0;i<7;i++){
   if(d[i]+((a>>i)&1)<da-1){ok=false;break;}
   if(d[i]+((a>>i)&1)==da-1)req|=1<<i;
  }
  if(!ok)continue;
  for(int b=0;b<128;b++){
   int db=sizeM(b)+c;if(db<2||db>da||((b&req)!=req))continue;
   if(da==db&&a>b)continue;
   run(base|(M(a)<<21)|(M(b)<<28)|(M(c)<<35));
  }
 }
 }
 }
 cout<<"stages ";for(int i=0;i<8;i++)cout<<counts[i]<<" ";cout<<endl;
}
