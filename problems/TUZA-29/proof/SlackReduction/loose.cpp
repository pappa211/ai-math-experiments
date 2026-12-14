#define main slack_skip
#include "../../B/represent/layers.cpp"
#undef main
#include <cstdlib>
namespace test {
W conflict[128];
bool packing(W a,int k){
 if(!k)return true;
 while(count(a)>=k){
  int p=first(a);
  if(packing(a&~conflict[p],k-1))return true;
  a&=a-1;
 }
 return false;
}
int h;
W avoid[2];
long visits=0, successes=0;
bool tf(W a,int k,int start=0){
 if(!k)return true;
 for(int i=start;i<m;i++){
  W x=W(1)<<i;if(!(a&x))continue;
  for(W b=a&~(2*x-1)&conflict[i];b;b&=b-1){
   int j=first(b);W y=W(1)<<j;
   for(W c=b&~(2*y-1)&conflict[j];c;c&=c-1){
    int l=first(c);if(side[i]&side[j]&side[l])continue;
    if(tf(a&~(conflict[i]|conflict[j]|conflict[l]),k-1,i+1))return true;
   }
  }
 }
 if(k>=3){
  for(int j=0;j<n;j++){
   int d[11]={};
   for(W b=a;b;b&=b-1)if(row[first(b)].find('0'+j)!=string::npos)
     for(char v:row[first(b)])d[v-'0']++;
   for(int mask=0;mask<(1<<n);mask++)if(count(mask)==7&&!(mask>>j&1)){
     bool full=true;
     for(int i=0;i<n;i++)if(mask>>i&1)if(d[i]<6)full=false;
     if(full){
      int z=0;
      for(W b=a;b;b&=b-1)if(row[first(b)].find('0'+j)!=string::npos){
       bool sub=true;for(char v:row[first(b)])if(v!='0'+j&&!(mask>>(v-'0')&1))sub=false;
       if(sub)z++;
      }
      if(z==21)return true;
     }
   }
  }
 }
 if(k>=2){
  for(int v=0;v<(1<<n);v++)if(count(v)==5||count(v)==6){
   W z=0,w=0;
   int p=0;
   for(W b=a;b;b&=b-1){
    int i=first(b);int u=0;for(char c:row[i])u|=1<<(c-'0');
    if(!(u&~v))z|=W(1)<<i;
    if(count(u&v)<=1)w|=W(1)<<i;
   }
   if(count(z)<8)continue;
   if(count(v)==5?p=cost(z)>=4:p=count(z)>=10&&cost(z)>=4&&!packing(z,3)){
    if(tf(w,k-2))return true;
   }
   if(count(v)==6)for(int j=0;j<n;j++)if(v>>j&1){
    W b=z;
    for(W c=z;c;c&=c-1)if(row[first(c)].find('0'+j)==string::npos)b&=~(c&-c);
    if(count(b)==10&&tf(w,k-2))return true;
   }
  }
 }
 return false;
}
bool cheap(W a,int k){
 if(!a)return true;
 if(!k||count(a)>k*(n-2))return false;
 for(U e=side[first(a)];e;e&=e-1)if(cheap(a&~star[first(e)],k-1))return true;
 return false;
}
bool rec(W a,W b){
 visits++;
 if(visits%100000==0&&memo.size()>1000000)memo.clear();
 if(cheap(a|b,2*h-2))return false;
 if(!cheap(a,2*h-2)){
  if(tf(a,h-1))return false;
  bool eligible=false;
  for(int j=3;j<n;j++){
   W c=a&~star[idx[2][j]];
   if(c!=a&&packing(c&~star[idx[2][0]],h))eligible=true;
  }
  if(!eligible)return false; successes++;
  for(W x=a;x;x&=x-1)if(!cheap(a&~(x&-x),2*h-2))a&=~(x&-x);
  cout<<"witness ";
  for(W x=a;x;x&=x-1)cout<<row[first(x)]<<" ";
  cout<<endl;return true;
 }
 int i=first(b);
 W x=W(1)<<i;b^=x;
 W q=a|x,z=b;
 for(W w=b;w;w&=w-1){
  int j=first(w);
  W d=q&~conflict[j];
  if(packing(d,h)||((avoid[0]>>j&1)&&packing(d&avoid[0],h-1))||((avoid[1]>>j&1)&&packing(d&avoid[1],h-1)))z&=~(w&-w);
 }
 if(rec(q,z))return true;
 return rec(a,b);
}
int work(int argc,char**argv){
 n=atoi(argv[1]);h=atoi(argv[2]);initialize();assert(h==2||h==3||h==4);
 for(int i=0;i<m;i++)for(U z=side[i];z;z&=z-1)conflict[i]|=star[first(z)];
 for(int j=0;j<2;j++)avoid[j]=~(star[idx[0][2]]|star[idx[1][2]]);
 rec(0,((W(1)<<m)-1)&~star[idx[0][1]]);
 cout<<"n="<<n<<" h="<<h<<" visits="<<visits<<" found="<<successes<<endl;return 0;
}
}
int main(int argc,char**argv){return test::work(argc,argv);}
