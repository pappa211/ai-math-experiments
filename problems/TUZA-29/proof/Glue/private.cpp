#include <iostream>
#include <vector>
#include <array>
#include <algorithm>
using namespace std;
using Mask = unsigned;
using Tri = array<int,3>;
const int n = 6;
Mask eps[n][n], pairs[32], row[32], nb[32], s[32];
int e=0,r=0;
vector<unsigned char> nu, tau;
int bit(Mask X){return __builtin_ctz(X);}
bool exists_private(Mask H,Mask H0,Mask C,int k,Mask &example) {
 if (!H){
   Mask P=0;
   for(Mask R=H0;R;R&=R-1) if(__builtin_popcount(row[bit(R)] & C)==1)P|=R&-R;
   if(nu[P]>=k){example=C;return true;}
   return false;
 }
 for(Mask p=row[bit(H)];p;p&=p-1){
   Mask H2=H&~pairs[bit(p)];
   if (tau[H2]+1==tau[H] && exists_private(H2,H0,C|(p&-p),k,example))return true;
 }
 return false;
}
void show(Mask H){
 for(;H;H&=H-1)cout<<" "<<s[bit(H)];
 cout<<"\n";
}
int main(){
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)eps[i][j]=1u<<e++;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){
   row[r]=eps[i][j]|eps[i][k]|eps[j][k];
   s[r]=100*i+10*j+k;
   for(Mask p=row[r];p;p&=p-1)pairs[bit(p)]|=1u<<r;
   r++;
 }
 for(int i=0;i<r;i++)for(Mask p=row[i];p;p&=p-1)nb[i]|=pairs[bit(p)];
 nu.resize(1u<<r);tau.resize(1u<<r);
 int crit=0,fails=0,all=0,tot=0;
 for(Mask H=1;H<(1u<<r);H++){
   int T=bit(H);
   nu[H]=max<int>(nu[H&(H-1)],1+nu[H&~nb[T]]);
   tau[H]=r+1;
   for(Mask p=row[T];p;p&=p-1)tau[H]=min<int>(tau[H],1+tau[H&~pairs[bit(p)]]);
   bool critical=true;
   for(Mask a=H;a;a&=a-1)if(tau[H]==tau[H^(a&-a)]){critical=false;break;}
   crit+=critical;
   Mask C;
   if (!exists_private(H,H,0,(tau[H]+1)/2,C)){
    if (all++<3){cout<<"failure "<<int(tau[H])<<" "<<int(nu[H]);show(H);}
    if (critical && fails++<10){cout<<"critical failure "<<int(tau[H])<<" "<<int(nu[H]);show(H);}
   }
   tot++;
 }
 cout<<"n "<<n<<" total "<<tot<<" critical "<<crit<<" failures "<<all<<" critical failures "<<fails<<"\n";
}
