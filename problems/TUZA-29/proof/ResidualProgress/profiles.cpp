#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <random>
#include <stdexcept>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
struct Profile{
 int k;
 array<char,24>a;
};
struct Solver{
 int n,t=0;
 bool adj[25][25]={};
 U tri[25][25]={};
 array<U,3> sides[60];
 U conflict[60];
 unordered_map<U,int> cost;
 unordered_map<U,Profile> memo;
 bool init(){
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(adj[i][j])for(int k=j+1;k<n;k++)if(adj[i][k]&&adj[j][k]){
 if(t>=56)return false;
 auto u=U(1)<<t++;
 tri[i][j]|=u;tri[j][k]|=u;tri[i][k]|=u;
 }
 t=0;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(adj[i][j])for(int k=j+1;k<n;k++)if(adj[i][k]&&adj[j][k]){
 sides[t]={tri[i][j],tri[i][k],tri[j][k]};
 conflict[t]=tri[i][j]|tri[i][k]|tri[j][k];t++;
 }
 return true;
 }
 int cover(U m){
 if(!m)return 0;
 auto p=cost.find(m);if(p!=cost.end())return p->second;
 if(cost.size()>600000)throw 0;
 int x=__builtin_ctzll(m);
 int best=999;
 for(auto s:sides[x])best=min(best,cover(m&~s)+1);
 return cost[m]=best;
 }
 Profile recur(U m){
 if(!m)return {};
 auto p=memo.find(m);if(p!=memo.end())return p->second;
 if(memo.size()>60000)throw 0;
 Profile best{};
 for(U a=m;a;a&=a-1){
 int i=__builtin_ctzll(a);
 auto sub=recur(m&~conflict[i]);
 if(sub.k>best.k)best=sub;
 else if(sub.k==best.k)for(int h=0;h<=sub.k;h++)best.a[h]=min(best.a[h],sub.a[h]);
 }
 if(++best.k>=24)throw 0;
 best.a[best.k]=cover(m);
 return memo[m]=best;
 }
};
int key(Profile p){
 int k=p.k,s=0,r=0,f=0,maxred=0,nonconvex=0,reflect=0;
 for(int i=0;i<=k;i++){
 if(2*i-p.a[i]>=s){s=2*i-p.a[i];f=k-i;}
 if(p.a[i]==i)r=i;
 if(p.a[i]==p.a[k]-3*(k-i))maxred=max(maxred,k-i);
 if(i>1&&p.a[i]-p.a[i-1]<p.a[i-1]-p.a[i-2])nonconvex=1;
 }
 if(f>r)for(int d=2;d<=2*k+1;d++)for(int b=1;b<d;b++){
 auto opt=[&](int c){int r=0;for(int i=1;i<=k;i++)if(c*(i-r)>=d*(p.a[i]-p.a[r]))r=i;return r;};
 if(opt(2*d+b)+opt(2*d-b)<k)reflect=1;
 }
 return (f>r)+2*(f>s)+4*(maxred>r)+8*(maxred>s)+16*reflect+32*(f>maxred)+64*nonconvex;
}
int main(int argc,char**argv){
 mt19937 rng(87543);map<int,int> seen;
 int ntest=argc>1?atoi(argv[1]):10000;
 for(int z=0;z<ntest;z++){
 Solver s; s.n=8+rng()%8;
 int den=(3000+rng()%4300)/s.n;
 for(int i=0;i<s.n;i++)for(int j=i+1;j<s.n;j++)s.adj[i][j]=int(rng()%1000)<den;
 if(!s.init())continue;
 try{
 auto p=s.recur((U(1)<<s.t)-1);
 int h=key(p); if(!seen[h]++){
 cout<<"key "<<h<<" profile ";for(int i=0;i<=p.k;i++)cout<<int(p.a[i])<<" ";
 cout<<" edges ";for(int i=0;i<s.n;i++)for(int j=i+1;j<s.n;j++)if(s.tri[i][j])cout<<i<<","<<j<<" ";cout<<endl;
 }
 } catch(int) {seen[-1]++;}
 if(z%10000==9999){cout<<z+1;for(auto p:seen)cout<<" "<<p.first<<":"<<p.second;cout<<endl;}
 }
}
