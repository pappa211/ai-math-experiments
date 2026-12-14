#include <iostream>
#include <algorithm>
#include <cstdint>
#include <array>
#include <numeric>
#include <cassert>
using namespace std;
using U=uint64_t;using W=uint32_t;
const int n=7,m=30,p=20;
const W all=(1u<<m)-1;
W conflict[m],star[n][n],side[m],points[m];
array<int,3> pts[m];
W edge[p];
void init(){
 int z=0;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)if(i||j!=1){
    W s=1u<<z;
    star[i][j]|=s;star[i][k]|=s;star[j][k]|=s;
    points[z]=(1u<<i)|(1u<<j)|(1u<<k);
    pts[z++]={i,j,k};
 }
 assert(z==m);
 for(int i=0;i<m;i++){
    auto [a,b,c]=pts[i];conflict[i]=star[a][b]|star[b][c]|star[a][c];
 }
 z=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(star[i][j])edge[z++]=star[i][j];
 assert(z==p);
}
U covered[1u<<(m-6)],forbidden[1u<<(m-6)];
void cover(W remain,int first,int left){
 if(!left){
   if((remain&19475)==19475)cerr<<"witness "<<remain<<endl;covered[remain>>6]|=U(1)<<(remain&63);return;
 }
 for(int k=first;k+left<=p;k++)cover(remain&~edge[k],k+1,left-1);
}
void pack(W rem,W used,int left){
 if(!left){
    forbidden[used>>6]|=U(1)<<(used&63);return;
 }
 while(__builtin_popcount(rem)>=left){
    int k=__builtin_ctz(rem);rem&=rem-1;
    pack(rem&~conflict[k],used|(1u<<k),left-1);
 }
}
bool has(W rem,int left){
 if(!left)return true;
 while(__builtin_popcount(rem)>=left){
   int k=__builtin_ctz(rem);rem&=rem-1;
   if(has(rem&~conflict[k],left-1))return true;
 }return false;
}
void zeta(){
 for(W i=0;i<=all>>6;i++){
    U a=covered[i],b=forbidden[i];
    for(unsigned j=1;j<64;j*=2){
       U t=~U(0)/((U(1)<<j)+1);
       a|=(a>>j)&t;b|=(b&t)<<j;
    }
    if((i&304)==304&&(a>>19&1)) cerr<<"bad subword "<<i<<" from "<<covered[i]<<endl;covered[i]=a;forbidden[i]=b;
 }
 for(W j=1;j<=all>>6;j*=2){
   for(W i=0;i<=all>>6;i+=j*2)for(W x=i;x<i+j;x++){
     covered[x]|=covered[x+j];forbidden[x+j]|=forbidden[x];
   }
 }
}
bool cheap(W rem){return covered[rem>>6]>>(rem&63)&1;}
int main(int argc,char**argv){
 init();
 int h=atoi(argv[1]);assert(h>=2&&h<=4);
 cover(all,0,2*h-2);
 pack(all,0,h+1);
 for(int x:{2,3})pack(all&~(star[0][x]|star[1][x]),0,h);
 W grid=0;
 for(int i=0;i<m;i++)if(pts[i][0]<2&&pts[i][2]<5)grid|=W(1)<<i;
 assert(__builtin_popcount(grid)==6&&has(grid,2)&&!has(grid,3));
 for(int x:{2,3})assert(!has(grid&~(star[0][x]|star[1][x]),2));
 zeta();
 cerr<<"grid "<<grid<<" cheap "<<cheap(grid)<<" forbidden "<<(forbidden[grid>>6]>>(grid&63)&1)<<endl;
 assert(cheap(grid)==(h>2)&&!(forbidden[grid>>6]>>(grid&63)&1));

 long nall=0,ncomp=0,ncrit=0,nok=0,next=0;
 for(W i=0;i<=all>>6;i++)for(U s=~(covered[i]|forbidden[i]);s;s&=s-1){
   W a=i*64+__builtin_ctzll(s);
   nall++;bool good=true;
   for(W d:edge)if(!has(a&~d,h)){good=false;break;}
   if(!good)continue;ncomp++;
   for(W b=a;b;b&=b-1)if(!cheap(a&~(b&-b))){good=false;break;}
   if(!good)continue;ncrit++;
   for(W b=a;b;b&=b-1)if(!has(a&~conflict[__builtin_ctz(b)],h-1)){good=false;break;}
   if(!good)continue;nok++;
   W seen=a&-a;
   while(1){W x=seen;for(W b=seen;b;b&=b-1)x|=a&conflict[__builtin_ctz(b)];if(x==seen)break;seen=x;}
   if(seen!=a)continue;
   if(++next<=10){
    for(W b=a;b;b&=b-1){for(int y:pts[__builtin_ctz(b)])cout<<y;cout<<" ";}
    cout<<endl;
   }
 }
 cout<<"n=7 h="<<h<<" cost_rank_open="<<nall<<" avoidable="<<ncomp<<" critical="<<ncrit<<" extendable="<<nok<<" connected="<<next<<endl;
}
