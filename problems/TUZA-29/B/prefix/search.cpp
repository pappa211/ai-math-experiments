#include <iostream>
#include <vector>
#include <bitset>
#include <algorithm>
#include <array>
#include <unordered_map>
#include <random>
#include <numeric>
#include <cassert>
using namespace std;
using W=__uint128_t;
using U=uint64_t;
int low(W w){return U(w)?__builtin_ctzll(U(w)):64+__builtin_ctzll(U(w>>64));}
int pc(W x){return __builtin_popcountll(U(x))+__builtin_popcountll(U(x>>64));}
struct Hash{size_t operator()(W w) const{return U(w)^(U(w>>64)*0x5143390516f65467ull);}};
struct Sol {
 int n,m=0,r=0;
 string name[128]; U base[128]={}; W star[64]={},contact[128]={},all;
 unordered_map<W,int,Hash> mem;
 mt19937 rng{7123199};
 Sol(int n):n(n){
  int p[11][11]={};
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)p[i][j]=r++;
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){
   name[m]=to_string(i)+to_string(j)+to_string(k);
   for(int t:{p[i][j],p[i][k],p[j][k]})star[t]|=W(1)<<m,base[m]|=U(1)<<t;
   m++;
  }
  for(int i=0;i<m;i++)for(int j=0;j<m;j++)if(base[i]&base[j])contact[i]|=W(1)<<j;
  all=(W(1)<<m)-1;mem[0]=0;
 }
 int tau(W a){
  auto it=mem.find(a);if(it!=mem.end())return it->second;
  int t=100;
  for(U q=base[low(a)];q;q&=q-1)t=min(t,1+tau(a&~star[low(q)]));
  return mem[a]=t;
 }
 void pr(W a){for(W x=a;x;x&=x-1)cout<<name[low(x)]<<' ';cout<<'|';}
 void pack(W a,W w,W rem,vector<W>&z){
  if(!a){if(!rem)z.push_back(w);return;}
  int now=low(a);W b=a&(a-1);
  pack(b&~contact[now],w|(W(1)<<now),rem&~contact[now],z);
  pack(b,w,rem,z);
 }
 void allpack(W a,W w,vector<W>&z){
  if(!a){z.push_back(w);return;}int now=low(a);W b=a&(a-1);
  allpack(b&~contact[now],w|(W(1)<<now),z);allpack(b,w,z);
 }
 vector<W> gen(W a){
   vector<W> z; int perm[125];iota(perm,perm+m,0);
   int c=tau(a);
   while(c>0){
     shuffle(perm,perm+m,rng);
     for(int i=0;i<m;i++){
       W v=(W(1)<<perm[i]);if((a&v)&&tau(a^v)==c)a^=v;
     }
     z.push_back(a);a^=W(1)<<low(a);
     c--;
   }
   reverse(z.begin(),z.end());return z;
 }
 vector<W> rel(W a){
  vector<W> z;int perm[125];iota(perm,perm+m,0);shuffle(perm,perm+m,rng);
  W prev=0;
  for(int i=0;i<m;i++){
   W t=W(1)<<perm[i];if(!(a&t))continue;
   prev|=t;
   if(tau(prev)>int(z.size()))z.push_back(prev);
  }
  return z;
 }
 bool inttest(vector<W>&theta,vector<W>&v){
   for(W x:v){for(W y:v){
    int i=0;for(W t:theta){if(pc(x&t)+pc(y&t)<++i)break;}
    if(i==int(theta.size()) && pc(x&theta.back())+pc(y&theta.back())>=i) return true;
   }}
   return false;
 }
 bool fast(vector<W>&theta,vector<W>&v){
   if(v.size()<100)return inttest(theta,v);
   vector<U> z;
   int q=theta.size();
   for(W x:v){
      U enc=0; bool trivial=true;
      for(int j=0;j<q;j++)enc+=(U(pc(x&theta[j]))<<(4*j)),trivial&=2*pc(x&theta[j])>=j+1;
      if(trivial)return true;z.push_back(enc);
   }
   sort(z.begin(),z.end(),greater<U>());z.erase(unique(z.begin(),z.end()),z.end());
   vector<U> zz;
   for(U u:z){
    bool good=true;
    for(U a:zz){int j=0;for(;j<q;j++)if(((a>>(4*j))&15)<((u>>(4*j))&15))break;if(j==q){good=false;break;}}
    if(!good)continue;
    for(U a:zz){int j=0;for(;j<q;j++)if(((a>>(4*j))&15)+((u>>(4*j))&15)<j+1)break;if(j==q)return true;}
    zz.push_back(u);
   }
   return false;
 }
 void run(int N){
   vector<W> glob;
   if(n<=7){pack(all,0,all,glob);cout<<"maximal packings "<<glob.size()<<endl;}
   int bad=0;
   for(int k=0;k<N;k++){
     if(mem.size()>2750000){mem.clear();mem[0]=0;}
     W a=0;int cap=n<=7?m:min(m,n==8?36:33);
     int b=4+rng()%(cap-3);
     while(pc(a)<b)a|=W(1)<<(rng()%m);
     vector<W> theta=k%2?gen(a):rel(a);
     vector<W> v;if(n>=8)pack(theta.back(),0,theta.back(),v);
     if(!fast(theta,n<=7?glob:v)){
        cout<<"FAIL ";W x=0;for(W t:theta){pr(t^x);x=t;}cout<<endl;
        if(++bad==16)break;
     }
   }
   cout<<"trials-limit "<<N<<" issues "<<bad<<endl;
 }
};
int main(int argc,char**argv){Sol s(atoi(argv[1]));s.run(atoi(argv[2]));}
