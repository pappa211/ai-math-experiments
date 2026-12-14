#define main surveymain
#include "../../proof/GlobalAlternative/survey.cpp"
#undef main
using namespace std;
int split(Z h){
 int v=0;
 for(int i=0;i<n;i++){
  Z a=h&pt[i];
  while(a){
   ++v;
   Z q=a&-a;
   a^=q;
   while(q){
    Z nbr=a&closed[fst(q)];
    a^=nbr;
    q=(q&(q-1))|nbr;
   }
  }
 }
 return v;
}
int hit=0;
int pat[34][34]={};
void check(Z h){
 ++examined;
 Z s=sh(h);
 int m=cnt(s);
 int hi=(2*m-n-1)/4;
 if(greedy(h)>hi)return;
 if(!connected(h))return;
 int v=split(h);
 hi=(2*m-v-1)/4;
 if(hi<=0)return;
 ++pruned;
 int t=hi;
 nodes=0; if(forest(h,t+1,nullptr,0)){if(nodes>2000000)bypassed++;return;}
 while(t>greedy(h)){
  nodes=0;
  if(forest(h,t,nullptr,0)){if(nodes>2000000)return;break;}
  --t;
 }
 for(Z a=s;a;a&=a-1){
   nodes=0;
   if(!forest(h&~star[fst(a)],t,nullptr,0)||nodes>2000000)return;
 }
 ++hit;
 int z=t; while(z>0&&cover(h,z-1))--z;
 bool crit=true; for(Z a=h;a;a&=a-1)if(!cover(h^(a&-a),z-1)){crit=false;break;}
 int mindeg=100;for(Z a=s;a;a&=a-1)mindeg=min(mindeg,cnt(star[fst(a)]&h));
 if(pat[m][t]++<5||z>=t-1||crit||mindeg>=2){
 cout<<"crit "<<crit<<" deg "<<mindeg<<" ";
 cout<<"v "<<v<<" m "<<m<<" a "<<t<<" cost "<<z<<" ";
 for(Z q=h;q;q&=q-1)cout<<nameT[fst(q)]<<" ";
 cout<<"\n"<<flush;
 }
}
int main(int argc,char**argv){
 setn(atoi(argv[1]));
 if(argc==2){
  Z init;while(cin>>init){
   for(Z ext=1;ext<b(15);ext++){
    Z H=init|(ext<<20);
    int dn=cnt(ext);
    bool ok=true;
    for(int j=0;j<6;j++)if(cnt(pt[j]&H)<dn){ok=false;break;}
    if(ok)check(H);
   }
  }
 }else{
  mt19937_64 r(774606);
  for(int k=0;k<atoi(argv[2]);k++){
   Z H=0;
   int q=6+r()%78;
   for(int i=0;i<M;i++)if(r()%100<q)H|=b(i);
   check(H);
  }
 }
 cerr<<"examined "<<examined<<" pruned "<<pruned<<" hits "<<hit<<" bypassed "<<bypassed<<"\n";
}
