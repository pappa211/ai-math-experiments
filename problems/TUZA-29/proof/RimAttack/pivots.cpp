// Private TUZA-29. Search all-pivot rank obstructions using vertex-transitive graphs.
// Exact lower bounds by explicitly constructing packings. Missing or capped searches are inconclusive.
#include <vector>
#include <map>
#include <set>
#include <array>
#include <iostream>
#include <iomanip>
#include <cstdint>
#include <algorithm>
#include <numeric>
#include <ctime>
#include <cassert>
#include <cstring>
using namespace std;
using U=uint64_t;
inline int pop(U a){return __builtin_popcountll(a);}
inline int fst(U a){return __builtin_ctzll(a);}
inline U bit(int i){return U(1)<<i;}
#define EACH(i,m) for(U uu_##i = (m),i;uu_##i && ((i=fst(uu_##i)),1);uu_##i&=uu_##i-1)
struct Solver {
    int n;
    U g[64];
    long nodes,limit;
    vector<array<int,3>> sol;
    bool dfs(int k, int L, U odd) {
        if(!k)return true;
        if(++nodes>limit)return false;
        int extra=2*L-pop(odd);if(extra<0)return false;
        int bestu=-1,bestv=-1,minways=1000;
        U opts=0;bool skip=false;
        for(int u=0;u<n;u++){
            U w=g[u]&~(bit(u+1)-1);
            EACH(v,w){
                U o=g[u]&g[v];int num=pop(o);
                bool sk=L && (extra>=4-2*(int(((odd>>u)&1)+((odd>>v)&1))));
                int key=2*(num+sk)+sk;
                if(key<minways){
                    if(key==0)return false;
                    minways=key;bestu=u;bestv=v;opts=o;skip=sk;
                    if(key==2 || num==0)goto ready;
                }
            }
        }
        ready:
        int u=bestu,v=bestv;
        if(u<0)return false;
        g[u]^=bit(v);g[v]^=bit(u);
        EACH(x,opts) {
            g[u]^=bit(x);g[v]^=bit(x);g[x]^=bit(u)|bit(v);
            bool ok=dfs(k-1,L,odd);
            g[u]^=bit(x);g[v]^=bit(x);g[x]^=bit(u)|bit(v);
            if(ok){sol.push_back({u,v,int(x)});g[u]^=bit(v);g[v]^=bit(u);return true;}
            if(nodes>limit)break;
        }
        bool ok=skip&&nodes<=limit&&dfs(k,L-1,odd^bit(u)^bit(v));
        g[u]^=bit(v);g[v]^=bit(u);return ok;
    }
    bool solve(int k,long cap){
        nodes=0;limit=cap;sol.clear();
        int m=0;U odd=0;
        for(int i=0;i<n;i++){auto t=pop(g[i]);m+=t;if(t%2)odd|=bit(i);}
        return dfs(k,m/2-3*k,odd);
    }
};
map<string,int> stats;
int pass=0;
long total=0;
long cap=100000;
int mcap=18;
bool debug=false,proof=false;
struct Probe {
    Solver s;
    vector<pair<int,int>> E;
    U inc[64];
    map<U,int> cache;
    set<U> seen;
    int n,d,m,P;
    U full;
    int vc(U Y){
        if(!Y)return 0;
        if(auto it=cache.find(Y);it!=cache.end())return it->second;
        auto [i,j]=E[fst(Y)];
        int ans=1+min(vc(Y&~inc[i]),vc(Y&~inc[j]));
        if(cache.size()<1000000)cache[Y]=ans;
        return ans;
    }
    void flip(U Z){
        EACH(t,Z){
            auto [i,j]=E[t];s.g[i]^=bit(j);s.g[j]^=bit(i);
        }
    }
    bool test(U Z,string why){
        if(seen.size()<200000 && !seen.insert(Z).second)return true;
        int c=vc(full^Z),need=P-(pop(Z)+c-1)/2;
        flip(Z);
        bool ok=s.solve(need,cap);total+=s.nodes;
        flip(Z);
        if(!ok){
            if(debug)cerr<<"failed "<<why<<" Z "<<Z<<" need "<<need<<" VC "<<c<<" nodes "<<s.nodes<<endl;
            stats[s.nodes>cap?"cap":why]++;
        }else if(proof){
            cout<<Z<<" "<<c;
            for(auto a:s.sol)cout<<" "<<a[0]<<","<<a[1]<<","<<a[2];
            cout<<"\n";
        }
        return ok;
    }
    bool match(U A,U Z,int r) {
        if(r<=0)return test(Z,"matching");
        while(A){
            auto [u,v]=E[fst(A)];U t=A&-A;A-=t;
            if(!match(A&~(inc[u]|inc[v]),Z|t,r-1))return false;
        }
        return true;
    }
    bool go(int N,U S,int add=0) {
        n=N;s.n=n;d=pop(S);P=n*(d-1)/6;
        fill(inc,inc+n,0);
        for(int i=0;i<n;i++) {
            s.g[i]=0;
            EACH(t,S) s.g[i]|=bit(add==1 ? i^t : (i+t)%n);
        }
        for(int i=0;i<n;i++)if(s.g[i]&bit(i))return false;
        EACH(i,S){
            if(!(S&s.g[i])){stats["zero"]++;return false;}
            EACH(j,S&s.g[i])if(i<j){
                inc[i]|=bit(E.size());inc[j]|=bit(E.size());E.push_back({i,j});
                if(int(E.size())>mcap){stats["mcap"]++;return false;}
            }
        }
        m=E.size();full=bit(m)-1;
        if(debug)cerr<<"N "<<n<<" S "<<S<<" m "<<m<<" P "<<P<<" vc "<<vc(full)<<endl;
        // Evaluate exact packing number if feasible, using odd regular parity upper bound.
        while(!s.solve(P,cap)){
            total+=s.nodes;
            if(s.nodes>cap)break;
            P--;
        }
        if(debug)cerr<<"upper "<<P<<endl;
        s.g[0]=0;for(int i=1;i<n;i++)s.g[i]&=~U(1);
        if(!test(0,"empty")||!test(full,"full"))return false;
        for(int r=d/2;r>=1;r--)if(!match(full,0,r))return false;
        for(U W=S;W;W=(W-1)&S){
            U Z=full; EACH(i,W)Z&=~inc[i];
            if(!test(Z,"inside"))return false;
        }
        for(U Z=1;Z<full;Z++)if(!test(Z,"other"))return false;
        pass++;
        cerr<<"YES n="<<n<<" d="<<d<<" m="<<m<<" P="<<P<<" S="<<S<<" add="<<add<<" vals ";
        EACH(i,S)cerr<<i<<",";
        cerr<<endl;
        return true;
    }
};
void run(int n,U S,int r,int i) {
    if(pass)return;
    if(!r) {
        for(int a=3;a<n/2;a+=2)if(gcd(a,n)==1){
            U T=0; EACH(x,S)T|=bit(x*a%n);
            if(T<S)return;
        }
        Probe p;p.go(n,S);return;
    }
    for(int j=i;j<=n/2-r;j++)run(n,S|bit(j)|bit(n-j),r-1,j+1);
}
int main(int argc,char**argv){
    int d=atoi(argv[1]),a=atoi(argv[2]),b=atoi(argv[3]);
    if(argc>4)cap=atol(argv[4]);
    if(argc>5)mcap=atoi(argv[5]);
    if(argc>6)debug=true;
    if(argc>7){proof=atoi(argv[6]);Probe p;p.go(a,strtoull(argv[7],nullptr,0),argc>8?atoi(argv[8]):0);return 0;}
    for(int n=a;n<=b&&!pass;n+=2){
        run(n,bit(n/2),(d-1)/2,1);
        cerr<<n<<" "<<total<<" nodes "<<double(clock())/CLOCKS_PER_SEC<<"s";
        for(auto [k,v]:stats)cerr<<" "<<k<<"="<<v;
        cerr<<endl;
    }
}
