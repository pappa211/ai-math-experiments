#include <algorithm>
#include <cassert>
#include <string>
#include <cstdio>
#include <iostream>
#include <vector>
#include <random>
#include <cstring>
#include <ctime>
using namespace std;
using Z=uint64_t;
int n,m,M; 
Z side[64],star[64],closed[64],pt[10], mask;
string nameT[64],nameS[64];
int poi[64], pr[10][10], y[64][3];
int fst(Z a){return __builtin_ctzll(a);}
int cnt(Z a){return __builtin_popcountll(a);}
Z b(int i){return 1ull<<i;}
Z lo(Z x){return x&-x;}
void setn(int N){
 n=N;
 m=M=0;
 for(int j=1;j<n;j++)for(int i=0;i<j;i++)
    nameS[m]=to_string(i)+to_string(j),pr[i][j]=pr[j][i]=m++;
 for(int k=2;k<n;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++){
   y[M][0]=pr[i][j];y[M][1]=pr[i][k];y[M][2]=pr[j][k];
   poi[M]=b(i)|b(j)|b(k);
   pt[i]|=b(M);pt[j]|=b(M);pt[k]|=b(M);
   nameT[M]=to_string(i)+to_string(j)+to_string(k);
   for(int r:y[M])side[M]|=b(r),star[r]|=b(M);
   M++;
 }
 assert(M<64);mask=b(M)-1;
 for(int i=0;i<M;i++)for(int r:y[i])closed[i]|=star[r];
}
Z sh(Z h){
 Z z=0;for(;h;h&=h-1)z|=side[fst(h)];return z;
}
void list(Z fam,string *name=nameT){
 while(fam)cout<<" "<<name[fst(fam)],fam&=fam-1;cout<<"\n"<<flush;
}
long long cc,ff;
Z cov=0;
bool cover(Z h,Z s,int k,Z d=0){
 cc++;
 if(!h)return cov=d,true;
 if(k<=0)return false;
 int best=-1,score=-1, bdeg=99;
 for(Z a=h;a;a&=a-1){
   int i=fst(a), deg=cnt(s&side[i]);
   if(deg==0)return false;
   if(deg==1){int e=fst(s&side[i]);return cover(h&~star[e],s,k-1,d|b(e));}
   int f=cnt(h&closed[i]);
   if(deg<bdeg||(deg==bdeg&&f<score))best=i,score=f,bdeg=deg;
 }
 int p[3],q=0;
 for(int e:y[best])if(s&b(e))p[q++]=e;
 if(cnt(star[p[0]]&h)<cnt(star[p[1]]&h))swap(p[0],p[1]);
 if(q==3&&cnt(star[p[0]]&h)<cnt(star[p[2]]&h))swap(p[0],p[2]);
 for(int j=0;j<q;j++){
   int e=p[j];
   if(j&&cnt(star[e]&h)==1)continue;
   if(cover(h&~star[e],s,k-1,d|b(e)))return true;
 }
 return false;
}
Z forest=0;
bool augment(Z h,int need,const Z *comps=nullptr,int c=0,Z f=0){
 if(need<=0)return forest=f,true;
 ff++;
 for(;cnt(h)>=need;){
   int t=fst(h); h&=h-1;
   Z next[32];int l=0;
   Z nb=closed[t],bad=0;
   for(int j=0;j<c;j++){
     if(!(comps[j]&b(t)))next[l++]=comps[j];
     else {
      bad|=nb&comps[j];nb|=comps[j];
     }
   }
   next[l++]=nb;
   if(augment(h&~bad,need-1,next,l,f|b(t)))return true;
 }
 return false;
}
long long tries=0,survive=0,distinct=0,raw=0,neww=0;
bool graph=0,largest=0;
int mode=0;
int minorder,maxorder;
Z closegraph(Z s){Z h=0;for(int j=0;j<M;j++)if(!(side[j]&~s))h|=b(j);return h;}
Z chosen=0,required=0;
int kproj=0;
Z current=0;
long long hit=0;
Z weakerset;
bool augsmall(Z F,Z H,int goal){
 if((goal>0&&cnt(H)<goal)||goal<0)return false;
 if(!goal)return augment(F|weakerset,cnt(F)+1);
 while(cnt(H)>=goal){
   weakerset|=lo(H);
   if(augsmall(F,H^lo(H),goal-1))return true;
   weakerset^=lo(H);
   H^=lo(H);
 }
 return false;
}
void sift(Z F,Z S,Z H,Z forced){
 ++hit;
 if(cover(H&current,S,kproj))return;
 if(augment(forced,cnt(F)+1))return;
 weakerset=0;
 if(!augsmall(F,H&~F,2)&&!augsmall(F,H&~F,3)&&!augment(H,cnt(F)+1)){
  cout<<"COUNTER "<<cnt(F)<<" "<<cnt(S)<<" "<<cnt(H)<<"\\n";cout<<"F";list(F);cout<<"H";list(H);cout<<"proj";list(current&H);cout<<"S";list(S,nameS);
  exit(1);
 }
 Z avoid=forest&~forced;
 if(!graph){
  while(avoid){
    sift(F,S,H^lo(avoid),forced);
    forced|=lo(avoid);avoid^=lo(avoid);
  }
 }else{
   Z absent=sh(forest)&~sh(forced);
   while(absent){
    sift(F,S,H&~star[fst(absent)],forced);
    absent^=lo(absent);
   }
 }
}
void test(Z F,Z H,Z S){
 ++tries;
 int k=cnt(F);
 Z minimum=graph?closegraph(S):F;
 if(minimum&~H)return;
 Z K=1;
 while(true){Z pre=K;for(Z r=K;r;r&=r-1)K|=closed[fst(r)]&F;if(K==pre)break;}
 if(K==F||cnt(K)<=2)return;
 Z R=F&~K;Z S0=sh(K);
 current=K;Z paid=0;
 Z rs[32];int c=0;
 while(R){
   Z K0=lo(R);
   while(true){Z pre=K0;for(Z r=K0;r;r&=r-1)K0|=closed[fst(r)]&R;if(K0==pre)break;}
   if(cnt(K0)>2)return;
   if(cnt(K0)==2){
      int t=fst(K0),u=fst(K0^lo(K0));
      Z cm=side[t]&side[u],tw=poi[t]^poi[u];int a=fst(tw),b0=fst(tw^lo(tw));
      int tip=pr[a][b0]; if(!(b(tip)&S))return;
      paid|=star[fst(cm)]|star[tip];
   }
   rs[c++]=K0;R^=K0;
 }
 for(Z p=H&~F;p;p&=p-1){
  int t=fst(p);if(cnt(closed[t]&K)<2)continue;
  bool other=false;
  for(int j=0;j<c;j++)if(cnt(closed[t]&rs[j])>=2)other=true;
  current|=lo(p);
 }
 kproj=cnt(K);current&=~paid;
 sift(F,S,F|current,F);
}
void grow(Z F,Z free,Z H,Z *comps,int c,Z S){
 int k=cnt(F);
 if(k>=minorder&&(F&pt[n-1])){
    ++raw;
    bool all=true;
    
    if(all)test(F,H,S);
 }
 if(k==maxorder)return;
 while(free){
   int t=fst(free);free&=free-1;
   Z next[32],bad=0,nb=closed[t];
   int l=0;
   for(int j=0;j<c;j++){
    if(!(comps[j]&b(t)))next[l++]=comps[j];
    else {bad|=nb&comps[j];nb|=comps[j];}
   }
   next[l++]=nb;
   grow(F|b(t),free&~bad,H|bad|b(t),next,l,S|side[t]);
 }
}
void run(){
 Z F=3;
 Z A=closed[0],B=closed[1];
 Z H=(A&B)|F,comps[]={A|B};
 grow(F,mask&~H,H,comps,1,sh(F));
 cout<<"pass raw "<<raw<<" tries "<<tries<<" hits "<<hit<<" f "<<ff<<" c "<<cc<<" sec "<<double(clock())/CLOCKS_PER_SEC<<endl;
}
int main(int argc,char**argv){
 setn(atoi(argv[1]));minorder=argc>2?atoi(argv[2]):2;maxorder=argc>3?atoi(argv[3]):15;
 graph=argc>4?atoi(argv[4]):false;
 run();
}
