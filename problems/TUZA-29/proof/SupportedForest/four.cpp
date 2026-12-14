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
int rankf(Z h){
 int r=(cnt(sh(h))-1)/2;
 while(r>0&&!augment(h,r))--r;
 return r;
}
long long cases=0,caught=0;
bool test4(Z graph){
 Z H=closegraph(graph|63);
 Z full=sh(H);
 Z R=closegraph(graph&~Z(63));
 if(cnt(H)<6)return true;
 int a0=rankf(R);
 if(!a0)return true;
 Z omit[3]={1+32,2+16,4+8};
 for(int j=0;j<3;j++){
  Z mid=closegraph(full&~omit[j]);
  if(cnt(sh(mid))<2*(a0+1)+1||!augment(mid,a0+1))return true;
 }
 if(cnt(full)>=2*(a0+3)+1&&augment(H,a0+3))return true;
 ++caught;
 cout<<"FAIL a0="<<a0<<" H "<<cnt(H)<<" graph";list(full,nameS);
 cout<<" R0";list(R);cout<<" all";list(H);
 for(int j=0;j<3;j++){
  Z mid=closegraph(full&~omit[j]);
  augment(mid,a0+1);
  cout<<"Witness ";list(forest);
 }
 if(caught==5)exit(1);
 return false;
}
int main(int argc,char**argv){
 setn(atoi(argv[1]));
 if(argc==2){
  for(Z s=0;s<b(m);s+=64)test4(s),cases++;
 }else{
  mt19937_64 r(1234);
  for(int i=0;i<atoi(argv[2]);i++){Z g=r()&((b(m)-1)^63);if(i%2==1)g|=r()&((b(m)-1)^63);test4(g);cases++;}
 }
 cout<<"End cases "<<cases<<" failed "<<caught<<" calls "<<ff<<" sec "<<double(clock())/CLOCKS_PER_SEC<<endl;
}
