#define main previous_main
#include "survey.cpp"
#undef main
int tf=0;
int rk(Z h){
 int r=greedy(h);
 while(cnt(sh(h))>=2*r+3&&cnt(h)>r){
   nodes=0; if(!forest(h,r+1,nullptr,0))break;
   if(nodes>2000000)return 0;
   r++;
 }
 return r;
}
bool avoids(Z h,int k,int e,int f){
 Z a=h&~star[e], r=a&~star[f];
 if(cnt(a)<k||cnt(sh(a))<2*k+1)return false;
 nodes=0;
 if(!forest(a,k,nullptr,0)||nodes>2000000)return false;
 for(Z c=a&star[f];c;c&=c-1){
  nodes=0;
  if(forest(r|(c&-c),k,nullptr,0))return false;
 }
 return true;
}
int twos=0,threes=0;
void check(Z h){
 int g=greedy(h);
 if(cnt(sh(h))<2*g+2)return;
 Z touches[10]={}, used=0;
 int c=0;
 for(int i=0;i<d;i++)if(cnt(star[i]&h)>=2)used|=b(i);
 for(int u=0;u<n;u++){
  for(int i=0;i<n;i++)if(i!=u&&used&b(pr[u][i]))touches[u]|=b(i);
  if(cnt(touches[u])>=3)c++;
 }
 if(!c||!connected(h))return;
 int k=rk(h);
 if(!k||cnt(sh(h))<2*k+2)return;
 for(int u=0;u<n;u++)if(cnt(touches[u])>=3){
  Z avail=touches[u];
  for(Z c=avail;c;c&=c-1){
    int x=fst(c),e=pr[x][u];
    nodes=0;
    if(!forest(h&~star[e],k,nullptr,0)||nodes>2000000)avail^=b(x);
  }
  if(cnt(avail)<3)continue;
  Z conflicts[10]={};
  for(Z c=avail;c;c&=c-1){
   int x=fst(c),e=pr[x][u];
   for(Z p=c&(c-1);p;p&=p-1){
    int y=fst(p),f=pr[y][u];
    if(avoids(h,k,e,f)&&avoids(h,k,f,e)){
     twos++;
     conflicts[x]|=b(y);conflicts[y]|=b(x);
     Z third=conflicts[x]&conflicts[y];
     if(third){
       threes++;
       if(threes<30) {
        cout<<"rank "<<k<<" star "<<u<<" "<<x<<" "<<y<<" "<<fst(third)<<" members ";
        for(Z q=h;q;q&=q-1)cout<<nameT[fst(q)]<<" ";cout<<"\n"<<flush;
       }
       return;
     }
    }
   }
  }
 }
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
    check(H);
   }
  }
 }else{
   mt19937_64 rng(42);
   vector<int> perm;for(int i=0;i<M;i++)perm.push_back(i);
   for(int k=0;k<atoi(argv[2]);k++){
      shuffle(perm.begin(),perm.end(),rng);Z h=0;
      for(int j=0,m=6+rng()%min(24,M-5);j<m;j++)h|=b(perm[j]);
      check(h);
   }
 }
 cerr<<twos<<" pairs, "<<threes<<" triples\n";
}
