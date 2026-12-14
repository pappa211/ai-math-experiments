// Complete decision search over unlabelled candidate covers C, with H arbitrary.
// Uses set variables for allowable triples, positive clauses derived from
// (k-1)-covers D. Every min-C instance must meet each such positive clause.
// For every partial instance A <= H <= B, if A realizes an induced-forest
// assignment then all extensions do. If A does not, branch on a clause.
#include <algorithm>
#include <vector>
#include <cstring>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <cassert>
#include <ctime>
using Mask=uint64_t;
using namespace std;
int cnt(Mask x){return __builtin_popcountll(x);}
int ix(Mask x){return __builtin_ctzll(x);}
Mask low(Mask x){return x&-x;}
struct Search{
 int n,k,m=0,q=0;
 Mask edges[10][10]={}, E[64]={}, T[64]={}, Adj[64]={}, C=0,F=0;
 vector<Mask> D,cl;
 long long nodes=0,calls=0,cc=0,sel=0,forced=0,root=0;
 Search(int n,int k):n(n),k(k){
    for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)
        edges[a][b]=edges[b][a]=Mask(1)<<m++;
    for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)
        E[q++]=edges[a][b]|edges[a][c]|edges[b][c];
    for(int i=0;i<q;i++)for(Mask e=E[i];e;e-=low(e))T[ix(e)]|=Mask(1)<<i;
    for(int i=0;i<q;i++)for(Mask e=E[i];e;e-=low(e))Adj[i]|=T[ix(e)];
    if(k)build(0,k-1,(Mask(1)<<q)-1);
    sort(D.begin(),D.end());D.erase(unique(D.begin(),D.end()),D.end());
 }
 void build(int i,int r,Mask p){
    if(!r){D.push_back(p);return;}
    for(;i<=m-r;i++)build(i+1,r-1,p&~T[i]);
 }

 Mask co[64];
 int allow=0;
 bool af(Mask left,Mask A,Mask U,Mask V){
    ++calls; if(!left)return true;
    Mask choice=0;
    int best=1000;
    for(Mask cs=left;cs;cs-=low(cs)){
        Mask t=T[ix(cs)]&A;
        int f=cnt(t);
        if(!f)return false;
        if(f<best){best=f;choice=low(cs);}
    }
    Mask z=T[ix(choice)]&A;
    for(Mask i=z;i;i-=low(i)){
      Mask legs=E[ix(i)]^choice;
      for(Mask l=legs&~(C|U);l;l-=low(l)){
        Mask u=low(l),v=u^legs;
        if(v&V)continue;
        int x=ix(choice),y=ix(u),r=ix(v);
        Mask a=co[x],b=co[y],c=co[r],s=a|b|c;
        if(!allow&&(a==b||b==c||c==a))continue;
        for(Mask j=s;j;j-=low(j))co[ix(j)]=s;
        bool res=af(left^choice,A^low(i),U|u,V|v);
        for(Mask j=a;j;j-=low(j))co[ix(j)]=a;
        for(Mask j=b;j;j-=low(j))co[ix(j)]=b;
        for(Mask j=c;j;j-=low(j))co[ix(j)]=c;
        if(res)return true;
      }
    }
    return false;
 }
 bool assign(Mask left,Mask A,Mask B){
    for(int i=0;i<m;i++)co[i]=Mask(1)<<i;
    return af(left,A,0,0);
 }
 void dfs(Mask A,Mask B){
    nodes++;
    Mask v=0; int best=1000;
    while(true){
        bool change=false;
        for(Mask p:cl){
            if(p&A)continue;
            Mask f=p&B;
            if(!f)return;
            if(!(f&(f-1))){A|=f; change=true; forced++; continue;}
            int l=cnt(f);
            if(l<best){v=f;best=l;}
        }
        if(!change)break;
        if(v&A){v=0;best=1000;continue;}
        // Any clause previously unsatisfied remains available at the same
        // length or is hit. A surviving shortest clause is still shortest.
        break;
    }
    if(assign(C,A,A)){sel++;return;}
    if(!v){
        printf("COUNTER n=%d k=%d C=%llu A=%llu\n",n,k,(unsigned long long)C,(unsigned long long)A);fflush(stdout);
        exit(1);
    }
    while(v){
        Mask f=low(v);v-=f;
        dfs(A|f,B);B^=f;
    }
 }
 void run(Mask c){
    cc++;
    if(!c)return;
    C=c; F=0;cl.clear();
    for(Mask v=c;v;v-=low(v))F|=T[ix(v)];
    // Bucket by low bit, remove redundant clauses.
    vector<Mask> partial[64];
    for(Mask d:D){Mask p=d&F;if(!p)return;partial[cnt(p)].push_back(p);}
    for(int i=1;i<=q;i++){
        auto &list=partial[i];
        sort(list.begin(),list.end());
        list.erase(unique(list.begin(),list.end()),list.end());
        for(Mask p:list){
            bool skip=false;
            for(Mask a:cl)if((p&a)==a){skip=true;break;}
            if(!skip)cl.push_back(p);
        }
    }
    root++;
    dfs(0,F);
 }
};
int main(int argc,char**argv){
    assert(argc==3);
    Search s(atoi(argv[1]),atoi(argv[2]));s.allow=getenv("CYCLES")!=nullptr;
    unsigned long long c;
    while(scanf("%llu",&c)==1)s.run(c);
    printf("PASS n=%d k=%d covers=%lld feasibleNonempty=%lld nodes=%lld forced=%lld selectionPrunes=%lld calls=%lld cpu=%.3f s\n",s.n,s.k,s.cc,s.root,s.nodes,s.forced,s.sel,s.calls,clock()/(double)CLOCKS_PER_SEC);
}
