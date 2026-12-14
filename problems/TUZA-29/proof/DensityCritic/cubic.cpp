/* Sparse matching obstructions. Diagnostic, UTC 2026-12-14. */
#include <algorithm>
#include <array>
#include <bitset>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using M=uint64_t;
constexpr int N=30;
constexpr int K=192;
using W=bitset<K>;
int n,m,p;
unsigned A[N];
int Z[N][N];
int L[64],R[64];
M S[64];
vector<signed char> pm;
vector<M> P;
vector<pair<M,W>> T;
vector<int> B[K];
vector<int> selected;
long long cnt[15];
int low(M x){return __builtin_ctzll(x);}
int bits(M x){return __builtin_popcountll(x);}
int perfect(unsigned a){
 if(!a)return 1;
 if(pm[a]>=0)return pm[a];
 int i=low(a); unsigned b=a&(a-1);
 for(unsigned z=b&A[i];z;z&=z-1)if(perfect(b^(z&-z)))return pm[a]=1;
 return pm[a]=0;
}
void enumerate(unsigned a,M x){
 if(P.size()>K||!perfect(a))return;
 if(!a){P.push_back(x);return;}
 int i=low(a);unsigned b=a&(a-1);
 for(unsigned z=b&A[i];z;z&=z-1)enumerate(b^(z&-z),x|(M(1)<<Z[i][low(z)]));
}

int inc[64],grp[64],f[1<<16];M color[64];
int tr(int s){
 if(!s)return 0;
 if(f[s])return f[s];
 int i=low(s),b=99;
 for(M a=color[i];a;a&=a-1){int j=low(a);
 b=min(b,1+tr(s&~inc[L[j]]));
 b=min(b,1+tr(s&~inc[R[j]]));}
 return f[s]=b;
}
bool extendable(unsigned left,M chosen,int skips){
 if(!left)return true;
 int a=low(left);
 if(skips&&extendable(left^(1U<<a),chosen,skips-1))return true;
 for(unsigned z=left&A[a];z;z&=z-1){
 int j=Z[a][low(z)];M ne=chosen|(M(1)<<j),c=color[grp[j]];
 if((ne&c)!=c&&extendable(left^(1U<<a)^(z&-z),ne,skips))return true;
 }
 return false;
}
bool validate(){
 cnt[5]++;
 for(int i:selected){
 W z=T[i].second;
 for(int j:selected)if(i!=j)z&=~T[j].second;
 if(z.none())return false;
 }
 cnt[6]++;
 fill(inc,inc+n,0);
 for(int i=0;i<m/3;i++){
 color[i]=T[selected[i]].first;
 for(M a=color[i];a;a&=a-1){
  int j=low(a);grp[j]=i;
  inc[L[j]]|=1<<i;inc[R[j]]|=1<<i;
 }
 }
 unsigned full=(1U<<n)-1;
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)
 if(!extendable(full^(1U<<a)^(1U<<b),0,0))return false;
 cnt[7]++;
 for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(!(S[i]&S[j]))
 if(!extendable(full^S[i]^S[j],(M(1)<<i)|(M(1)<<j),2))return false;
 cnt[8]++;
 int mask=(1<<(m/3))-1;
 fill(f,f+mask+1,0);
 int t=tr(mask);
 for(int i=0;i<m;i++)if(2+tr(mask&~(inc[L[i]]|inc[R[i]]))>t)return false;
 cnt[9]++;
 for(int i=0;i<m/3;i++){
 int e[3],k=0;for(M a=color[i];a;a&=a-1)e[k++]=low(a);
 bool ok=false;
 for(int j=0;j<8;j++){
 int y=mask;for(int h=0;h<3;h++)y&=~inc[(j>>h&1)?L[e[h]]:R[e[h]]];
 if(3+tr(y)==t)ok=true;
 }
 if(!ok)return false;
 }
 cnt[10]++;
 return true;
}

bool dfs(M used,W gone){
 if(int(gone.count())==p)return bits(used)==m&&validate();
 int j=-1,k=100000, mx=0;
 W active;
 for(int a=0;a<p;a++)if(!gone[a]){active[a]=true;int d=0;for(int i:B[a])if(!(used&T[i].first))d++;
 if(!d)return false;
 if(d<k)j=a,k=d;}
 for(auto [e,u]:T)if(!(used&e))mx=max(mx,int((u&active).count()));
 if((m-bits(used))/3*mx<int(active.count()))return false;
 for(int i:B[j])if(!(used&T[i].first)){
  bool ok=true;
  for(int z:selected)if((T[z].second&~T[i].second).none()){ok=false;break;}
  if(!ok)continue;
  selected.push_back(i);
  if(dfs(used|T[i].first,gone|T[i].second))return true;
  selected.pop_back();
 }
 return false;
}
void test(mt19937& rng){
 cnt[0]++;
 vector<int> X;for(int i=0;i<n;i++)for(int j=0;j<3;j++)X.push_back(i);
 shuffle(X.begin(),X.end(),rng);
 for(int i=0;i<n;i++)A[i]=0;
 for(int i=0;i<m;i++){
  int a=L[i]=X[2*i],b=R[i]=X[2*i+1];
  if(a==b||(A[a]>>b&1)||(A[a]&A[b]))return;
  A[a]|=1U<<b;A[b]|=1U<<a;Z[a][b]=Z[b][a]=i;S[i]=(M(1)<<a)|(M(1)<<b);
 }
 cnt[1]++;
 unsigned full=(1U<<n)-1;
 fill(pm.begin(),pm.end(),-1);
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(!perfect(full^(1U<<a)^(1U<<b)))return;
 cnt[2]++;
 P.clear();enumerate(full,0);p=P.size();
 if(p>K||p<m/3)return;
 cnt[3]++;
 map<M,W> t;
 for(int h=0;h<p;h++)for(M a=P[h];a;a&=a-1)for(M b=a&(a-1);b;b&=b-1)for(M c=b&(b-1);c;c&=c-1){
  t[(a&-a)|(b&-b)|(c&-c)][h]=true;
 }
 T.assign(t.begin(),t.end());
 sort(T.begin(),T.end(),[](auto a,auto b){return a.second.count()>b.second.count();});
 int sum=0;for(int h=0;h<m/3;h++)sum+=T[h].second.count();
 if(sum<p)return;
 cnt[4]++;
 for(int i=0;i<p;i++)B[i].clear();
 for(int i=0;i<int(T.size());i++)for(int a=0;a<p;a++)if(T[i].second[a])B[a].push_back(i);
 selected.clear();
 if(!dfs(0,W()))return;
 cnt[11]++;
 cout<<"found n "<<n<<" perfect matchings "<<p<<endl;
 for(int i:selected){for(M a=T[i].first;a;a&=a-1)cout<<L[low(a)]<<"-"<<R[low(a)]<<" ";cout<<endl;}
}
int main(int argc,char**argv){
 n=atoi(argv[1]);m=3*n/2;
 pm.resize(1U<<n);
 mt19937 rng(atoi(argv[2]));
 for(int i=0;i<atoi(argv[3])&&!cnt[11];i++)test(rng);
 cout<<n;for(int i=0;i<=11;i++)cout<<" "<<cnt[i];cout<<endl;
}
