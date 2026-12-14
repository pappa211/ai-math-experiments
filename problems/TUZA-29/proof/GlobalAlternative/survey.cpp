#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <random>
#include <string>
using namespace std;
using Z=uint64_t;
int n,d,M; 
Z side[64],star[64],closed[64],pt[10];
string nameT[64];
int poi[64], pr[10][10], y[64][3];
int fst(Z a){return __builtin_ctzll(a);}
int cnt(Z a){return __builtin_popcountll(a);}
Z b(int i){return 1ull<<i;}
void setn(int N){
 n=N;
 d=M=0;
 for(int j=1;j<n;j++)for(int i=0;i<j;i++)pr[i][j]=pr[j][i]=d++;
 for(int k=2;k<n;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++){
   y[M][0]=pr[i][j];y[M][1]=pr[i][k];y[M][2]=pr[j][k];
   poi[M]=b(i)|b(j)|b(k);
   pt[i]|=b(M);pt[j]|=b(M);pt[k]|=b(M);
   nameT[M]=to_string(i)+to_string(j)+to_string(k);
   for(int r:y[M])side[M]|=b(r),star[r]|=b(M);
   M++;
 }
 assert(M<64);
 for(int i=0;i<M;i++)for(int r:y[i])closed[i]|=star[r];
}
Z sh(Z h){
 Z z=0;for(;h;h&=h-1)z|=side[fst(h)];return z;
}
bool connected(Z h){
 if(!h)return false;
 Z seen=h&-h;
 for(Z todo=seen;todo;){
   int t=fst(todo);todo&=todo-1;
   Z nb=h&closed[t]&~seen;
   seen|=nb;todo|=nb;
 }
 return seen==h;
}
bool cover(Z h,int k){
 if(cnt(h)<=k)return true;
 if(k<=0)return false;
 int best=0,score=-1;
 int deg[32]={},top=0;
 for(Z z=h;z;z&=z-1)for(int j:y[fst(z)])top=max(top,++deg[j]);
 if(k*top<cnt(h))return false;
 if(top==1)return false;
 for(Z z=h;z;z&=z-1){
   int t=fst(z);int w=0;for(int j:y[t])w+=deg[j];
   if(w<score||score<0)score=w,best=t;
 }
 int a=y[best][0],c=y[best][1],e=y[best][2];
 if(deg[a]<deg[c])swap(a,c);
 if(deg[a]<deg[e])swap(a,e);
 if(deg[c]<deg[e])swap(c,e);
 if(cover(h&~star[a],k-1))return true;
 if(deg[c]>1&&cover(h&~star[c],k-1))return true;
 if(deg[e]>1&&cover(h&~star[e],k-1))return true;
 return false;
}
struct C {Z adj;};
int nodes=0; 
bool forest(Z h,int need,C* comps,int c){
 if(need<=0)return true;
 if(++nodes>2000000) return true; // ignore large examples
 for(;cnt(h)>=need;){
  int t=fst(h); h&=h-1;
  C next[32];int m=0;
  Z nb=closed[t],bad=0;
  for(int j=0;j<c;j++){
    if(!(comps[j].adj&b(t)))next[m++]=comps[j];
    else {
     bad|=nb&comps[j].adj;
     nb|=comps[j].adj;
    }
  }
  next[m++]={nb};
  if(forest(h&~bad,need-1,next,m))return true;
 }
 return false;
}
int greedy(Z h){
 C comp[32];int c=0,count=0;
 while(h){
   int t=fst(h);count++;
   Z nb=closed[t], bad=b(t);
   int m=0;
   for(int i=0;i<c;i++){
     if(comp[i].adj&b(t)){bad|=nb&comp[i].adj;nb|=comp[i].adj;}
     else comp[m++]=comp[i];
   }
   comp[m++]={nb};c=m;h&=~bad;
 }
 return count;
}
long long examined=0,hits=0,pruned=0,bypassed=0;
void test(Z H){
 ++examined; 
 int lim=n*(n-1)/2-n*n/4;
 int g=greedy(H);
 if(g>lim || cover(H,g-1))return;
 if(!connected(H))return;
 int t=g;
 while(t<lim&&!cover(H,t))t++;
 ++pruned; nodes=0;
 if(forest(H,t+1,nullptr,0)){
   if(nodes>2000000)bypassed++;
   return;
 }
 hits++;
 bool crit=true;
 for(Z q=H;q;q&=q-1)if(!cover(H^b(fst(q)),t-1))crit=false;
 cout<<t<<" "<<cnt(sh(H))<<" "<<cnt(H)<<" "<<crit<<" ";
 for(Z q=H;q;q&=q-1)cout<<nameT[fst(q)]<<" ";
 cout<<"\n"<<flush;
}
int main(int argc,char**argv){
 setn(atoi(argv[1]));
 if(argc==2){
  assert(n==7);
  Z init;while(cin>>init){
   for(Z ext=1;ext<b(15);ext++){
    Z H=init|(ext<<20);
    int dn=cnt(ext);
    bool ok=true;
    for(int j=0;j<6;j++)if(cnt(pt[j]&H)<dn){ok=false;break;}
    if(!ok)continue;
    test(H);
   }
  }
 }else{
   mt19937_64 r(1395);
   vector<int> perm;
   for(int i=0;i<M;i++)perm.push_back(i);
   for(int k=0;k<atoi(argv[2]);k++){
    Z H=b(M)-1;
    shuffle(perm.begin(),perm.end(),r);
    int t=n*(n-1)/2-n*n/4-1-int(r()%(n*(n-1)/2-n*n/4-2));
    for(int i:perm)if(!cover(H^b(i),t))H^=b(i);
    bool ok=true;
    for(int i=0;i<n;i++)if(!(H&pt[i]))ok=false;
    if(ok)test(H);
    if(k%5000==0)cerr<<"trial "<<k<<'\n';
   }
 }
 cerr<<"examined "<<examined<<" pruned "<<pruned<<" hits "<<hits<<" bypassed "<<bypassed<<"\n";
}
