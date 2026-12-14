#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <random>
#include <unordered_map>
using namespace std;
using z=uint64_t;
using I=unsigned;
#define LOOP(x,X) for(I x=X;x;x&=x-1)
int ct(z x){return __builtin_popcountll(x);}
int f(z x){return __builtin_ctzll(x);}
struct S{
 I n=0,adj[33]={},V;
 z es[34][34]={};
 I e[48],ne=0;
 unordered_map<I,int> cache,c2;
 int a(I A){
 if(!A)return 0;
 auto it=cache.find(A);if(it!=cache.end())return it->second;
 int i=f(A),b=A&(A-1);
 return cache[A]=max(1+a(b&~adj[i]),a(b));
 }
 int t(I A){
 if(!A)return 0;
 auto it=c2.find(A);if(it!=c2.end())return it->second;
 int i=f(A),b=A&(A-1);
 if(!(b&adj[i]))return c2[A]=1+t(b);
 int r=99;LOOP(u,b&adj[i])r=min(r,1+t(b&~(u&-u)));
 return c2[A]=r;
 }
 struct solution{I p,mask;z priv;};
 vector<solution> L;
 void gen(I A,I P){
 if(L.size()>=250)return;
 if(!A){
 z F=0;I R=V;LOOP(u,V&~P){int b=f(u);I d=adj[b]&P;if(ct(d)==1)F|=es[b][f(d)],R&=~d&~(1<<b);}
 L.push_back({P,R,F});return;
 }
 int i=f(A),b=A&(A-1);
 if(1+a(b&~adj[i])==a(A))gen(b&~adj[i],P|(1<<i));
 if(a(b)==a(A))gen(b,P);
 }
 void test(){
 V=(1<<n)-1;
 I g=1;
 do{I b=g;LOOP(u,g)g|=adj[f(u)];if(b==g)break;}while(1);
 if(g!=V)return;
 for(int i=0;i<n;i++) LOOP(u,adj[i]>>i){
 int j=f(u)+i;es[i][j]=es[j][i]=1ULL<<ne;e[ne++]=(1<<i)|(1<<j);}
 int k=a(V);gen(V,0);
 for(auto p:L)for(auto q:L){
 I R=p.mask&q.mask;
 int bud=2*k-ct(p.priv|q.priv);
 if(ct(R)<=bud)continue;
 if(t(R)>bud){
 cout<<"fail k="<<k<<" P="<<p.p<<" Q="<<q.p<<" R="<<R<<" b="<<bud<<" t="<<t(R)<<" edges=";
 for(int i=0;i<ne;i++)cout<<f(e[i])<<","<<f(e[i]&(e[i]-1))<<" ";
 cout<<endl;exit(0);}
 }
 }
};
int main(int argc,char**argv){mt19937 r(7173);int m=atoi(argv[1]),n=atoi(argv[2]);
 for(int i=0;i<m;i++){S s; s.n=n;
 vector<I> v;
 int z=r()%20;
 for(int a=0;a<n;a++) for(int q=0;q<2+int(r()%20>=z);q++)v.push_back(a);
 shuffle(v.begin(),v.end(),r);
 for(int j=0;j+1<v.size();j+=2){
 int a=v[j],b=v[j+1];
 if(a!=b&&!(s.adj[a]&s.adj[b]))s.adj[a]|=1<<b,s.adj[b]|=1<<a;
 }
 s.test();
 if(i%100000==99999)cout<<i+1<<endl;
 }
}
