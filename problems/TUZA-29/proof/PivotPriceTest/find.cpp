#include <iostream>
#include <array>
#include <random>
#include <vector>
#include <algorithm>
#include <unordered_map>
using namespace std;
using L=unsigned long long;
const int maxn=16;
int cnt(L b){return __builtin_popcountll(b);}
int f(L b){return __builtin_ctzll(b);}
#define FOR(i,b) for (L it##i=b,i;it##i && (i=f(it##i),true);it##i&=it##i-1)
int n,m,t,nu0,tau0,slack;
L adj[maxn][maxn], tri[64],hits[64],conf[64],full;
int x[64],y[64];
unordered_map<L,int> pn,cn;
int nu(L b){
 if(!b)return 0;
 if(auto it=pn.find(b);it!=pn.end())return it->second;
 if(pn.size()>90000)throw 1;
 int h=0,d=80;
 FOR(i,b)if(auto r=cnt(conf[i]&b);r<d){d=r;h=i;if(r<=2)break;}
 int u=1+nu(b&~conf[h]);
 if(d>=3)u=max(u,nu(b^(1ULL<<h)));
 return pn[b]=u;
}
int tau(L b){
 if(!b)return 0;
 if(auto it=cn.find(b);it!=cn.end())return it->second;
 if(cn.size()>90000)throw 1;
 int h=0,d=80;
 FOR(i,b)if(auto r=cnt(conf[i]&b);r<d){d=r;h=i;if(r<=2)break;}
 int u=80;
 FOR(i,tri[h]){
  bool dom=false;
  FOR(j,tri[h])if(i!=j && !(hits[i]&b&~hits[j]) && (i>j || (hits[j]&b&~hits[i]))){dom=true;break;}
  if(dom)continue;
  u=min(u,1+tau(b&~hits[i]));
 }
 return cn[b]=u;
}
L cap[1<<maxn],delT[1<<maxn];
int maxk[1<<maxn],bestc[1<<maxn],mu[1<<maxn],adjleft[maxn];
int testM(int s,L b,int k,int kmax,bool opt=true){
 if(!k)return 1;
 if(cnt(s)<2*k)return 0;
 int a=f(s);
 s^=1<<a;
 FOR(i,s)if(adj[a][i]){
  L nxt=b&~hits[f(adj[a][i])];
  if(nu(nxt)<kmax)continue;
  if(testM(s^(1<<i),nxt,k-1,kmax))return 1;
 }
 return testM(s,b,k,kmax);
}
long long steps=0,attempts=0,weird=0;
void check(vector<pair<int,int>> E){
 n=0;t=0;m=0;
 for(auto [u,v]:E)n=max({n,u+1,v+1});
 if(n>maxn||E.size()>62||!n)return;
 for(int i=0;i<n;i++)for(int j=0;j<n;j++)adj[i][j]=0;
 for(auto [u,v]:E){
  adj[u][v]=adj[v][u]=1ULL<<m;
  x[m]=u;y[m]=v;hits[m++]=0;
 }
 for(int u=0;u<n;u++)for(int v=0;v<u;v++)if(adj[u][v])for(int w=0;w<v;w++)if(adj[u][w]&&adj[v][w]){
  if(t>=52)return;
  tri[t]=adj[u][v]|adj[u][w]|adj[v][w];
  FOR(i,tri[t])hits[i]|=1ULL<<t;
  t++;
 }
 if(!t)return;
 for(int i=0;i<t;i++){
  conf[i]=0;
  FOR(j,tri[i])conf[i]|=hits[j];
 }
 pn.clear();cn.clear();full=(1ULL<<t)-1;
 nu0=nu(full);tau0=tau(full);slack=2*nu0-tau0;
 ++steps;
 if(slack>=n-1||tau0==nu0)return;
 L remaining=(1ULL<<m)-1;
 for(L b=full;b;){
  int u=nu(b);
  int h=f(b);
  if(1+nu(b&~conf[h])==u){remaining^=tri[h];b&=~conf[h];}
  else b^=1ULL<<h;
 }
 for(int i=0;i<n;i++)adjleft[i]=0;
 FOR(i,remaining){adjleft[x[i]]|=1<<y[i];adjleft[y[i]]|=1<<x[i];}
 for(int s=1;s<(1<<n);s++){
  int a=f(s),b=s^(1<<a);
  cap[s]=cap[b];delT[s]=delT[b];
  int v=mu[b],w=0;
  FOR(i,b){
   if(adj[a][i]){
    cap[s]|=adj[a][i];
    delT[s]|=hits[f(adj[a][i])];
    if(adjleft[a]>>i&1)v=max(v,1+mu[b^(1<<i)]);
   }
  }
  FOR(i,s)w=max(w,maxk[s^(1<<i)]);
  mu[s]=v;
  maxk[s]=w;
  if(w+1==cnt(s)&&cnt(cap[s])<=tau0&&cnt(cap[s])+tau(full&~delT[s])==tau0)maxk[s]++;
  int c=cnt(s)-maxk[s];
  if(c<=2*v+slack)continue;
  attempts++;
  if(testM(s,full,(c-slack+1)/2,nu0))continue;
  cout<<"witness E";
  for(auto [u,v]:E)cout<<" ("<<u<<","<<v<<")";
  cout<<" S";FOR(i,s)cout<<" "<<i;
  cout<<" nu tau slack C "<<nu0<<" "<<tau0<<" "<<slack<<" "<<c<<endl;
  int cc=c,pp=0,qq=0;
  for(int r=s;;r=(r-1)&s){
   cc=min(cc,cnt(s^r)+cnt(cap[r])+tau(full&~delT[r])-tau0);
   if(!r)break;
  }
  for(int j=0;j<=cnt(s)/2;j++)for(int k=nu0;k>=0;k--)if(testM(s,full,j,k)){
   if(k==nu0)pp=max(pp,j);
   qq=max(qq,j+k-nu0);
   break;
  }
  cout<<"bestC free bestP "<<cc<<" "<<pp<<" "<<qq<<endl;
  exit(0);
 }
}
int main(int argc,char**argv){
 mt19937 rng(2385);
 if(argc>1&&string(argv[1])=="atlas"){
  int mask;
  while(cin>>mask){
   vector<pair<int,int>> E;
   for(int i=0,k=0;i<7;i++)for(int j=0;j<i;j++,k++)if(mask>>k&1)E.emplace_back(j,i);
   for(int s=1;s<128;s++){
    auto EE=E;
    FOR(i,s)EE.emplace_back(i,7);
    try{check(EE);}catch(int){}
   }
  }
 }else for(int r=1;r<=1000000;r++){
  int v=8+rng()%6;
  double p=0.28+0.46*(rng()%100)/100.;
  vector<pair<int,int>> E;
  for(int i=0;i<v;i++)for(int j=0;j<i;j++)if(rng()%10000<10000*p)E.emplace_back(j,i);
  try{check(E);}catch(int){}
  if(r%50000==0)cerr<<r<<" checked "<<steps<<" attempts "<<attempts<<endl;
 }
 cerr<<"checked "<<steps<<" attempts "<<attempts<<endl;
}
