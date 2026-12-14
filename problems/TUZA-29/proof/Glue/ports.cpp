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
 int crit=0,fails=0,all=0,tot=0; int good=0, partial=0;
 for(Mask H=1;H<(1u<<r);H++){
   int T=bit(H);
   nu[H]=max<int>(nu[H&(H-1)],1+nu[H&~nb[T]]);
   tau[H]=r+1;
   for(Mask p=row[T];p;p&=p-1)tau[H]=min<int>(tau[H],1+tau[H&~pairs[bit(p)]]);

   if (tau[H]+1!=2*nu[H]) continue;
   int r0=nu[H]-1;
   Mask marks=0;
   for(int a=0;a<e;++a)if(nu[H&~pairs[a]]==r0) marks|=1u<<a;
   for(Mask x=marks;x;x&=x-1)for(Mask y=x&(x-1);y;y&=y-1){
     Mask R=H&~pairs[bit(x)]&~pairs[bit(y)];
     if(tau[R]!=2*r0)continue;
     ++tot;
     if ((pairs[bit(x)]&pairs[bit(y)]&H)==0){
       if (partial++<5){cout<<"pair "<<bit(x)<<" "<<bit(y);show(H);}
     }
     for(Mask z=y&(y-1);z;z&=z-1){
       Mask S=R&~pairs[bit(z)];
       if (tau[S]!=2*r0)continue;
       ++all;
       if ((pairs[bit(x)]&pairs[bit(y)]&pairs[bit(z)]&H)==0){
         if (good++<5){cout<<"triple "<<bit(x)<<" "<<bit(y)<<" "<<bit(z);show(H);}
       }
     }
   }
 }
 cout<<"n "<<n<<" pairs "<<tot<<" noncofacial "<<partial<<" triples "<<all<<" noncofacial "<<good<<"\n";
}
