// Adapted from B/red/nored.cpp. Test only bipartite sets of unbought colors.
// Positive clauses are mixed rows through X avoiding each |X|-1 choices on U.
// n=6,7 via cut.py. Exploratory only.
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
    
    sort(D.begin(),D.end());D.erase(unique(D.begin(),D.end()),D.end());
 }
 void build(Mask U,int r,Mask clauses,vector<Mask>* partial){
    if(!r){partial[cnt(clauses)].push_back(clauses);return;}
    for(;cnt(U)>=r;U-=low(U)){
        build(U^low(U),r-1,clauses&~T[ix(U)],partial);
    }
 }
 int cost(Mask R){
    if(!R)return 0;
    int res=64;
    for(Mask s=E[ix(R)];s;s-=low(s))
        res=min(res,1+cost(R&~T[ix(s)]));
    return res;
 }
 bool enough(int need,Mask A,Mask R){
    ++calls;
    if(need<=0||need<=cost(R))return true;
    while(2*cnt(A)+cnt(R)>=need&&A){
        Mask f=low(A);A^=f;
        if(enough(need-2,A&~Adj[ix(f)],R&~Adj[ix(f)]))return true;
    }
    return false;
 }
 bool assign(Mask left,Mask A,Mask B){
    Mask R=0;
    for(Mask z=A;z;z-=low(z))if(!(E[ix(z)]&~left))R|=low(z);
    return enough(k,A^R,0);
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
    Mask all=(Mask(1)<<m)-1;
    vector<Mask> cuts;
    for(int b=1;b<(1<<(n-1));b++){
       Mask cr=0;
       for(int a=0;a<n;a++)for(int d=a+1;d<n;d++)
          if(((b>>a)^(b>>d))&1)cr |= edges[a][d];
       cr &= C;
       if(cr)cuts.push_back(cr);
    }
    sort(cuts.begin(),cuts.end());
    cuts.erase(unique(cuts.begin(),cuts.end()),cuts.end());
    vector<Mask> parts;
    for(Mask cr:cuts)for(Mask x=cr;x;x=(x-1)&cr)parts.push_back(x);
    sort(parts.begin(),parts.end());
    parts.erase(unique(parts.begin(),parts.end()),parts.end());
    for(Mask x:parts) {
       Mask used=(C^x);
       Mask clause=F;
       for(Mask z=used;z;z-=low(z))clause &= ~T[ix(z)];
       build(all^C,cnt(x)-1,clause,partial);
       if(!partial[0].empty())return;
    }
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
    Search s(atoi(argv[1]),atoi(argv[2]));
    unsigned long long c;
    while(scanf("%llu",&c)==1)s.run(c);
    printf("PASS n=%d k=%d covers=%lld feasibleNonempty=%lld nodes=%lld forced=%lld selectionPrunes=%lld calls=%lld cpu=%.3f s\n",s.n,s.k,s.cc,s.root,s.nodes,s.forced,s.sel,s.calls,clock()/(double)CLOCKS_PER_SEC);
}
