#include <algorithm>
#include <iostream>
#include <random>
#include <array>
#include <vector>
using namespace std;
using U=__uint128_t;
const U o=1;
int nn,h;
U edges[128],comp[128],pi[128][3];
string names[128];
mt19937 rng(4141);
int countbits(U x){return __builtin_popcountll(x)+__builtin_popcountll(x>>64);}
int head(U x){return (uint64_t)x ? __builtin_ctzll(x) : 64+__builtin_ctzll(x>>64);}
void setup(int n){
  nn=n;h=0;
  int ar[128][3];
  U support[200]={};
  for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++){
    names[h]=to_string(a)+to_string(b)+to_string(c);
    ar[h][0]=a*n+b;ar[h][1]=b*n+c;ar[h][2]=a*n+c+n*n;
    edges[h]=(o<<(a*n+b))|(o<<(a*n+c))|(o<<(b*n+c));
    for(int j:ar[h])support[j]|=o<<h;
    h++;
  }
  for(int i=0;i<h;i++){
    comp[i]=0;
    for(int j=0;j<h;j++)if(!(edges[i]&edges[j]))comp[i]|=o<<j;
    for(int a=0;a<3;a++)pi[i][a]=support[ar[i][a]];
  }
}
bool sparse(U m, int i){
  U x=m&~comp[i];
  while(x){
   int j=head(x);x &= x-1;
   U y=x&~comp[j];
   while(y){
    int t=head(y); y &= y-1;
    if(!(edges[i]&edges[j]&edges[t])) return false;
   }
  }
  return true;
}
bool lifted(U m, int k){
 if(k<=1)return k==0||m;
 while(m){
  if(countbits(m)<k)return false;
  int i=head(m);m &= m-1;
  if(lifted(m&~(pi[i][0]|pi[i][1]|pi[i][2]),k-1))return true;
 }
 return false;
}
bool hasPack(U m,int k){
  if(k<=1)return k==0||m;
  while(m){
    if(countbits(m)<k)return false;
    int i=head(m);m&=m-1;
    if(hasPack(m&comp[i],k-1))return true;
  }
  return false;
}
bool hasCover(U m,int t){
  if(!m)return true;
  if(!t)return false;
  if(countbits(m)<=t)return true;
  U p=m;int i=-1,l=999;
  while(p){
    int j=head(p);p&=p-1;
    int b=countbits((pi[j][0]|pi[j][1]|pi[j][2])&m);
    if(b>=l)continue;
    i=j;l=b;
    if(l<=2)break;
  }
  U a[3]={pi[i][0]&m,pi[i][1]&m,pi[i][2]&m};
  sort(a,a+3,[](U x,U y){return countbits(x)>countbits(y);});
  U u=0;
  for(U x:a){
    if(x&~u && hasCover(m&~x,t-1))return true;
    u|=x;
  }
  return false;
}
void dump(U m){
  for(;m;m&=m-1)cout<<" "<<names[head(m)];
  cout<<endl;
}
int main(int argc,char**argv){
  int n=atoi(argv[1]),k=atoi(argv[2]),trials=atoi(argv[3]);
  int tight=0;
  setup(n);
  vector<int> ind(h);iota(ind.begin(),ind.end(),0);
  for(int trial=0;trial<trials;trial++){
    U m=0;
    shuffle(ind.begin(),ind.end(),rng);
    for(int i:ind)if(sparse(m,i)&&!hasPack(m&comp[i],k))m|=o<<i;
    if(!hasCover(m,2*k)){
      cout<<"FAIL n="<<n<<" k="<<k<<" trial="<<trial;dump(m);return 1;
    }
    if(!hasCover(m,2*k-1)){
      for(int i:ind)if((m&(o<<i))&&!hasCover(m^(o<<i),2*k-1))m^=o<<i;
      if(!lifted(m,2*k)) {
        U all=0;
        for(int i=0;i<h;i++)if(m&(o<<i))all|=edges[i];
        bool forced=false, dual=false, allDual=true;
        while(all){
          int j=head(all);all&=all-1;
          U rem=m;
          for(int i=0;i<h;i++)if(edges[i]&(o<<j))rem &= ~(o<<i);
          if(!hasPack(rem,k)) {forced=true;break;}
        }
        if(!forced){cout<<"nonlifting avoidable n="<<n<<" k="<<k<<" trial="<<trial;dump(m);return 1;}
      }
      tight++;
      if(tight<=2){cout<<"tight";dump(m);}
    }
  }
  cout<<"n="<<n<<" k="<<k<<" trials="<<trials<<" tight="<<tight<<endl;
}
