#define main original
#include "../../B/critical/drop.cpp"
#undef main
vector<T> packs;

void collect(T H,E missing,T P){
 if(!missing){packs.push_back(P);return;}
 T choices=0;
 int d=100;
 for(E a=missing;a;a&=a-1){
    T t=stars[bit(a)]&H;
    int c=count_t(t);
    if(!c)return;
    if(c<d){d=c;choices=t;if(c==1)break;}
 }
 for(T a=choices;a;a&=a-1){
    int i=id(a);
    collect(H&~closed[i],missing&~sides[i],P|(T(1)<<i));
 }
}

#include <fstream>
vector<T> A[B];
long long runs=0, learned=0;
long double done=0;
int trace[B];
T F; vector<E> cert;
bool extend(T use,T skip,int i){
 auto &a=A[i];
 while(!a.empty()){
    T c=a.back();
    T free=c&~skip;
    if(!free)return false;
    T used=free&use;
    A[id(used?used:free)].push_back(c);
    a.pop_back();
 }
 return true;
}
void solve(T use,T skip,vector<int> const& W,int depth,int dropped){
 if(++runs%1000000==0)cerr<<"steps "<<runs<<" added "<<learned<<" t "<<double(clock())/CLOCKS_PER_SEC<<" fraction "<<double(done)<<" depth "<<depth<<" dropped "<<dropped<<"\n";
 if(W.empty()){
   T H=F&~skip;
   if(!cover(H,0,17)){cout<<"cost18";print(H);exit(0);}
   T residual=F;
   for(E a=result;a;a&=a-1)residual&=~stars[bit(a)];
   assert(residual&&!(residual&H));
   ++learned;
   cert.push_back(result);
   for(int i=dropped-1;i>=0;--i)if((residual>>trace[i])&1){ A[trace[i]].push_back(residual);break; }
   return;
 }
 int occ[B]={},d=100,k=-1;
 for(int j:W){
    T x=packs[j]&~use;
    if(!x)return;
    int c=count_t(x);
    if(c==1){k=id(x);break;}
    int weight=1<<(13-c);
    for(T a=x;a;a&=a-1)occ[id(a)]+=weight;
 }
 if(k<0){
   for(T a=F&~(skip|use);a;a&=a-1)if(k<0||occ[id(a)]>occ[k])k=id(a);
 }
 T x=T(1)<<k;
 auto start=done;
 if(extend(use,skip|x,k)){
    trace[dropped]=k;
    vector<int> Q;
    for(int j:W)if(!(packs[j]&x))Q.push_back(j);
    solve(use,skip|x,Q,depth+1,dropped+1);
 }
 done=start+ldexp(1.0L,-depth-1);
 solve(use|x,skip,W,depth+1,dropped);
 done=start+ldexp(1.0L,-depth);
}
long long tally[17]={};
int maxmiss=0;
ofstream out;
void explore(T H,E forbid,int k,E chosen){
 ++nodes;
 T bad=0;
 while(true){
   int n=count_t(H);
   if(!k || !n){
     if(n<=maxmiss){
       ++tally[n];
       cert.push_back(chosen);
     }
     return;
   }
   int freq[N]={}; int d=0, e=-1;
   for(E a=all&~forbid;a;a&=a-1){
     int j=bit(a);int c=count_t(H&stars[j]); ++freq[c];if(c>d)d=c,e=j;
   }
   int need=n-maxmiss;
   if(!d || need>k*d)return;
   for(int j=d,left=k;j>=1 && left;--j){int z=min(left,freq[j]);need-=j*z;left-=z;}
   if(need>0)return;
   E x=E(1)<<e;
   explore(H&~stars[e],forbid,k-1,chosen|x);
   forbid|=x;
   for(T a=H&stars[e];a;a&=a-1)if(!(sides[id(a)]&~forbid))bad|=a&-a;
   if(count_t(bad)>maxmiss)return;
 }
}

int main(int argc,char**argv){ int m=0,b=0;
 for(int i=0;i<N;++i)for(int j=i+1;j<N;++j){
    p[i][j]=p[j][i]=m; spokes[i]|=1ull<<m; spokes[j]|=1ull<<m;++m;
 }
 for(int i=0;i<N;++i)for(int j=i+1;j<N;++j)for(int k=j+1;k<N;++k){
    text[b]=to_string(i)+to_string(j)+to_string(k);
    E z=(1ull<<p[i][j])|(1ull<<p[i][k])|(1ull<<p[j][k]);sides[b]=z;
    for(E a=z;a;a&=a-1)stars[bit(a)]|=T(1)<<b;
    ++b;
 }
 for(int i=0;i<B;++i)for(E a=sides[i];a;a&=a-1)closed[i]|=stars[bit(a)];
 for(int i=0;i<N;++i)for(E z=spokes[i];z;z=(z-1)&spokes[i])if(pc(z)==3)gen(0,z);
 assert(leaves.size()==12600);


 int key,size,crit,np,a,b0;
 cin>>key>>size>>crit>>np>>a>>b0;
 vector<int> faces;
 for(int h=0;h<size;h++){
   string t;cin>>t;
   int i=find(text,text+B,t)-text; assert(i<B);
   F|=T(1)<<i;faces.push_back(i);
 }
 assert(!cover(F,0,19));int index[B];
 for(int i=0;i<faces.size();++i)index[faces[i]]=i;
 for(E z:leaves){
   T H=F;
   for(E x=z;x;x&=x-1)H&=~stars[bit(x)];
   collect(H,all^z,0);
 }
 assert(packs.size()==np);
 maxmiss=atoi(argv[1]);
 explore(F,0,17,0);
 for(E x:cert){
    T R=F;for(E y=x;y;y&=y-1)R&=~stars[bit(y)];
    A[id(R)].push_back(R);
 }
 cerr<<"key "<<key<<" size "<<size<<" packs "<<np<<" seed "<<cert.size()<<" clauses"<<endl;
 vector<int> WW;for(int i=0;i<np;i++)WW.push_back(i);

 // A rotation on 0,...,8 fixes 9 and permutes F. Use a single
 // representative of each projection to the orbit of the given face.
 vector<int> orbit;
 for(int i:faces) {
   string t=text[i];for(char& c:t)if(c!='9')c='0'+(c-'0'+1)%9;
   sort(t.begin(),t.end());
   int j=find(text,text+B,t)-text;assert(j<B&&(F>>j&1));
 }
 string start=argv[2];
 for(int a=0;a<9;++a){
    string t=start;
    for(char& c:t)if(c!='9')c='0'+(c-'0'+a)%9;
    sort(t.begin(),t.end());
    int j=find(text,text+B,t)-text;assert(j<B&&(F>>j&1));
    orbit.push_back(j);
 }
 int mask=511, used[512]={}, doneRuns=0;
 for(int k=0;k<=mask;++k)if(!used[k]){
   for(int a=0;a<9;a++)used[((k<<a)|(k>>(9-a)))&mask]=1;
   T keep=0,omit=0;
   int d=0;
   for(int a=0;a<9;a++){
      int j=orbit[a];
      if(k>>a&1){omit|=T(1)<<j;trace[d++]=j;}
      else keep|=T(1)<<j;
   }
   bool ok=true;
   for(T a=omit;a;a&=a-1)if(!extend(keep,omit,id(a))){ok=false;break;}
   if(!ok)continue;
   vector<int> w;
   for(int j:WW)if(!(packs[j]&omit))w.push_back(j);
   done=0;
   cerr<<"pattern "<<k<<" phase "<<++doneRuns<<" seconds "<<double(clock())/CLOCKS_PER_SEC<<endl;
   solve(keep,omit,w,0,d);
 }

 cout<<"UNSAT steps "<<runs<<" learned "<<learned<<" seconds "<<double(clock())/CLOCKS_PER_SEC<<endl;
 ofstream os(to_string(key)+".cert");
 for(int i:faces)os<<text[i]<<(i==faces.back()?"\n":" ");
 os<<packs.size()<<" "<<cert.size()<<"\n";
 for(T P:packs)for(;P;P&=P-1)os<<index[id(P)]<<((P&(P-1))?" ":"\n");
 for(E x:cert)os<<x<<"\n";
}

