#include <cstdio>
#include <cstring>
#include <cstdlib>
#include <algorithm>
#include <random>
#include <cassert>
#include <vector>
#include <cstdint>
#include <ctime>
using namespace std;
using M=uint64_t;
M bits(int s){return M(1)<<s;}
int ix(M x){return __builtin_ctzll(x);}
int sz(M x){return __builtin_popcountll(x);}
M low(M x){return x&-x;}
int m,q,n,opt,mode,exchange;
char names[63][8]; M E[64]={},T[64]={},N[64]={},H,F,W;
int p,d,ss; long long nodes,cf,btest,small,ex;
mt19937_64 rng(981122);
struct state{
 int k=0; M avail=0,used=0; M c[24],ng[24];
 state add(int i){
  state a; a.used=used|bits(i); a.avail=avail&~bits(i); M w=N[i],z=bits(i);
  for(int j=0;j<k;j++){
   if(ng[j]&bits(i)){a.avail &= ~(w&ng[j]);w|=ng[j];z|=c[j];}
   else{a.ng[a.k]=ng[j];a.c[a.k++]=c[j];}
  }
  a.ng[a.k]=w;a.c[a.k++]=z;
  return a;
 }
 int sq(){int x=0;for(int j=0;j<k;j++)x+=sz(c[j])*sz(c[j]);return x;}
 bool better(){
   if(sz(used)!=p)return sz(used)>p;
   if(opt==0)return false;
   if(k!=d)return opt>0?k>d:k<d;
   if(abs(opt)<=1)return false;
   if(abs(opt)==2)return sq()>ss;
   return sq()<ss;
 }
 bool improve(M a){
   ++cf;if(better())return true;
   a&=avail;for(;a&&sz(used)+sz(a)>=p;a-=low(a))if(add(ix(a)).improve(a^low(a)))return true;
   return false;
 }
};
state make(M a){state x;x.avail=bits(q)-1;for(;a;a-=low(a)){if(!(a&x.avail&low(a))){x.k=-1;return x;}x=x.add(ix(a));}return x;}
bool lin(M v,M *basis){
   while(v&&basis[ix(v)])v^=basis[ix(v)];
   if(!v)return false;
   basis[ix(v)]=v;return true;
}
M sol;
bool covers(M a,M fre,M *basis,int budget,M chosen){
 ++btest;
 if(!a){sol=chosen;return true;}
 if(!budget)return false;
 M c=0; int l=100;
 for(M j=a;j;j-=low(j)){
   M x=E[ix(j)]&fre;
   if(!x)return false;
   if(sz(x)<l){l=sz(x);c=x;}
 }
 M bp[64];
 for(;c;c-=low(c)){
   M j=low(c);fre^=j;int i=ix(j);
   if(mode==0){
     memcpy(bp,basis,sizeof(bp));
     if(!lin(T[i]&F,bp))continue;
   }
   if(covers(a&~T[i],fre,bp,budget-1,chosen|j))return true;
 }
 return false;
}
bool good(M a){
 M b[64]={}; return covers(a,mode==2?bits(m)-1:W,b,p,0);
}
void show(M a){for(;a;a-=low(a))printf("%s ",names[ix(a)]);printf("\n");}
void diagnose(M e){
 printf("FAIL n=%d p=%d d=%d sq=%d mode=%d opt=%d\n",n,p,d,ss,mode,opt);
 printf("F ");show(F);printf("H ");show(e);
 for(int i=0;i<3;i++){mode=i;printf("%d %d ",i,(int)good(e));}printf("\n");fflush(stdout);exit(0);
}
bool prepare(M &V){
 W=0;for(M a=F;a;a-=low(a))W|=E[ix(a)];
 state x=make(F);p=sz(F);d=x.k;ss=x.sq(); V&=~(F|x.avail);
 for(M u=F;u;u-=low(u)){
  state y=make(F^low(u));
  for(M j=y.avail&V;j;j-=low(j))if(y.add(ix(j)).better())V^=low(j);
 }
 return !good(F|V);
}
void test(M f,M g){
 F=f;M v=g;nodes++;
 if(!prepare(v))return;
 ++small;
 if(make(0).improve(F|v)){
  ex++;
  while(true){
    bool changed=false;
    for(M j=v;j;j-=low(j)){
      int t=ix(j);
      if(!good(F|(v^bits(t)))){v^=bits(t);changed=true;}
    }
    if(!changed)break;
  }
  if(make(0).improve(F|v))return;
 }
 diagnose(F|v);
}
int main(int argc,char**argv){
 n=atoi(argv[1]);opt=atoi(argv[2]);mode=atoi(argv[3]);int rounds=atoi(argv[4]);int via=atoi(argv[5]);
 M ed[10][10]={};for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)ed[a][b]=ed[b][a]=bits(m++);
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++){
   snprintf(names[q],8,"%d%d%d",a,b,c); E[q]=ed[a][b]|ed[b][c]|ed[a][c];
   for(M x=E[q];x;x-=low(x))T[ix(x)]|=bits(q);
   q++;
 }
 for(int i=0;i<q;i++)for(M e=E[i];e;e-=low(e))N[i]|=T[ix(e)];
 for(int t=0;t<rounds;t++){
   state x=make(0);int lim=2+rng()%(m/2);int h=rng()%4;
   while(x.avail&&sz(x.used)<lim){
     M v=x.avail,adj=0;for(int i=0;i<x.k;i++)adj|=x.ng[i];
     if(h==0 && (v&adj))v&=adj;
     if(h==1 && (v&~adj))v&=~adj;
     for(int a=rng()%sz(v);a>0;a--)v^=low(v);
     x=x.add(ix(v));
   }
   if(via){
     M U=0;for(M a=x.used;a;a-=low(a))U|=E[ix(a)];
     int r=rng()%101;
     for(int i=0;i<m;i++)if(rng()%100<r)U|=bits(i);
     M j=0;for(int i=0;i<q;i++)if(!(E[i]&~U))j|=bits(i);
     F=x.used;
     p=sz(F);d=x.k;ss=x.sq();W=0;for(M a=F;a;a-=low(a))W|=E[ix(a)];
     nodes++;
     if((x.avail&j)||good(j))continue;
     ++small;if(!make(0).improve(j))diagnose(j);
   }else test(x.used,bits(q)-1);
 }
 printf("end n=%d opt=%d mode=%d via=%d tries=%lld fail1=%lld fail2=%lld basisCalls=%lld forestCalls=%lld cpu=%.3f\n",n,opt,mode,via,nodes,small,ex,btest,cf,clock()/(double)CLOCKS_PER_SEC);
}
