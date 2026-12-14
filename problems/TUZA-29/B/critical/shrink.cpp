#define main original
#include "drop.cpp"
#undef main
long long runs=0;
vector<T> witnesses;
void collect(T H,E missing,T P){
 if(!missing){witnesses.push_back(P);return;}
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
vector<T> cover_clauses;
void cl(T F,T kept,vector<int> const& W){
 if(++runs%50000==0)cerr<<runs<<" paths leaves "<<W.size()<<" cover clauses "<<cover_clauses.size()<<" seconds "<<double(clock())/CLOCKS_PER_SEC<<"\n";
 for(auto x:cover_clauses)if(!(x&F))return;
 int occ[B]={},d=100; T best=0;
 for(int j:W){
    T x=witnesses[j]&~kept;
    if(!x)return;
    int c=count_t(x);
    if(c<d){best=x;d=c;}
    for(T a=x;a;a&=a-1)++occ[id(a)];
 }
 if(cover(F,0,17)){
    T y=whole;
    for(E a=result;a;a&=a-1)y&=~stars[bit(a)];
    cover_clauses.push_back(y);
    return;
 }
 if(!best){
   cout<<"COUNTER 18";print(F);
   exit(0);
 }
 while(best){
    int k=-1;
    for(T a=best;a;a&=a-1)if(k<0||occ[id(a)]>occ[k])k=id(a);
    T x=T(1)<<k;
    best^=x;
    vector<int> Q;
    for(int j:W)if(!(witnesses[j]&x))Q.push_back(j);
    cl(F^x,kept,Q);
    kept|=x;
 }
}
int main(){
 int m=0,b=0;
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
 mt19937 rng(101229);
 vector<int> seq;
 for(int i=0;i<B;++i)seq.push_back(i);
 shuffle(seq.begin(),seq.end(),rng);
 T F=whole;
 for(int i:seq){if(!cover(F^(T(1)<<i),0,19))F^=T(1)<<i;}
 assert(!cover(F,0,19));
 cout<<"F";print(F);
 for(T a=F;a;a&=a-1){
   int z=id(a);assert(cover(F^(T(1)<<z),0,19));
   cout<<"D "<<text[z]<<" "<<result<<"\n";
 }
 for(E z:leaves){
   T H=F;
   for(E x=z;x;x&=x-1)H&=~stars[bit(x)];
   collect(H,all^z,0);
 }
 vector<pair<int,T>> starts;
 for(int e=0;e<M;++e)for(int f=0;f<e;++f){
    T G=F&~(stars[e]|stars[f]);
    int n=0;for(T w:witnesses)if(!(w&~G))n++;
    starts.emplace_back(n,G);
 }
 sort(starts.begin(),starts.end());
 cerr<<"least pair freedom "<<starts[0].first<<"\n";
 for(int a=0;a<500;++a){
    T G=starts[a].second;
    shuffle(seq.begin(),seq.end(),rng);
    for(int i:seq)if(G>>i&1){
       T U=G^(T(1)<<i);if(!cover(U,0,17))G=U;
    }
    int q=0;for(auto w:witnesses)if(!(w&~G))q++;
    if(a%10==0) cerr<<a<<" surviving "<<q<<" nfees "<<count_t(G)<<" sec "<<double(clock())/CLOCKS_PER_SEC<<"\n";
    if(!q){cout<<"cost18"; print(G); return 0;}
 }
}
