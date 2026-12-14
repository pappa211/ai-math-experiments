#define main layers_main_skip
#include "../../B/represent/layers.cpp"
#undef main
#include <map>
#include <set>
#include <functional>
namespace test {
W conflict[128];
map<tuple<int,int,int,int,int,int,int,int,int>,long> stats;
long connected=0,near=0;
bool packing(W a,int k) {
 if(!k)return true;
 while(count(a)>=k){
  int p=first(a);
  if(packing(a&~conflict[p],k-1))return true;
  a&=a-1;
 }
 return false;
}
void inspectcrit(W a,int t){
 if(t%2==0||t<3)return;
 W seen=a&-a;
 while(1){
  W z=seen;
  for(W b=seen;b;b&=b-1)z|=conflict[first(b)]&a;
  if(z==seen)break;
  seen=z;
 }
 if(seen!=a)return;connected++;
 int k=(t+1)/2;
 if(packing(a,k+1)||!packing(a,k))return;
 near++;
 U w=0;int total=count(a),v=0,joint=(1<<n)-1;
 for(W b=a;b;b&=b-1){
  w|=side[first(b)];int u=0;
  for(char c:row[first(b)])u|=1<<(c-'0');
  v|=u;joint&=u;
 }
 int comp=0,pb=0,leaf=0,tf=0,bad=0,low=100;
 U leaves=0,inner=0;
 for(U e=w;e;e&=e-1){
  int x=first(e);
  if(!packing(a&~star[x],k))return;
  int mul=count(a&star[x]);leaf+=mul==1;low=min(low,mul);
  if(mul==1)leaves|=U(1)<<x;
  for(U f=e&(e-1);f;f&=f-1)
   if(!packing(a&~(star[x]|star[first(f)]),k))pb++;
 }
 for(W b=a;b;b&=b-1){
  W c=a&~conflict[first(b)];
  bad+=!packing(c,k-1);tf+=cost(c)==t-3;
 }
 if(bad)return;
 bool cone=bool(joint);
 W closure=a,open=0,valid=0;
 U applicable=0;
 int opens=0,maxlegs=0,exterior=0;
 for(int x=0;x<m;x++)if(!(a>>x&1)){
  W rest=a&~conflict[x];
  if(!packing(rest,k)&&packing(rest,k-1)){
   closure|=W(1)<<x;
   applicable|=side[x];
   if(side[x]&~w){opens++;open|=W(1)<<x;}
  }
 }
 for(U e=applicable&~w;e;e&=e-1){
  int x=first(e),l=count(open&star[x]);maxlegs=max(maxlegs,l);exterior+=l>=2;
  if(l>=2)valid|=open&star[x];
 }
 for(W b=closure&~open&~a;b;b&=b-1)valid|=b&-b;
 U rescued=0;
 for(W b=valid;b;b&=b-1)rescued|=side[first(b)];
 bool good=(leaves&~rescued)==0;
 auto type=make_tuple(t,cone,count(v),total,count(w),opens,maxlegs,good,count(valid));
 if(stats[type]++==0){
  cout<<"t="<<t<<" cone="<<cone<<" v="<<count(v)<<" rows="<<total<<" shadow="<<count(w)
      <<" pb="<<pb<<" leaf="<<leaf<<" tf="<<tf<<" #open="<<opens<<" max="<<maxlegs<<" eligible="<<count(valid)<<" uncovered="<<count(leaves&~rescued);
  for(W x=a;x;x&=x-1)cout<<" "<<row[first(x)];
  cout<<" |";
  for(W x=open;x;x&=x-1)cout<<" "<<row[first(x)];
  cout<<" |";
  for(W x=valid&~open;x;x&=x-1)cout<<" "<<row[first(x)];
  cout<<endl;
 }
}
int main2(int argc,char**argv){
 n=atoi(argv[1]);initialize();
 for(int i=0;i<m;i++)for(U z=side[i];z;z&=z-1)conflict[i]|=star[first(z)];
 int steps=argc>=3?atoi(argv[2]):0;
 if(n<=6&&!steps){
  for(W a=1;a<(W(1)<<m);a++){
    int t=cost(a);if(t%2==0||t<3)continue;
    bool crit=true;for(W x=a;x;x&=x-1)if(cost(a&~(x&-x))==t){crit=false;break;}
    if(crit)inspectcrit(a,t);
  }
 }else{
  vector<int> seq(m);iota(seq.begin(),seq.end(),0);mt19937_64 gen(99183021);
  for(int i=0;i<steps;i++){
    if(memo.size()>1500000)memo.clear();
    W a=0;int chance=5+gen()%96;
    for(int j:seq)if(gen()%100<chance)a|=W(1)<<j;
    int t=cost(a);
    if(t%2==0||t<3)continue;
    shuffle(seq.begin(),seq.end(),gen);
    for(int j:seq)if((a>>j&1)&&cost(a&~(W(1)<<j))==t)a&=~(W(1)<<j);
    inspectcrit(a,t);
  }
 }
 cout<<"n="<<n<<" connected="<<connected<<" near="<<near<<" profiles="<<stats.size()<<endl;return 0;
}
}
int main(int argc,char**argv){return test::main2(argc,argv);}
