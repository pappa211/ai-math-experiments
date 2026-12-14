#include <iostream>
#include <array>
#include <vector>
#include <unordered_map>
#include <random>
#include <algorithm>
#include <numeric>
#include <cstdint>
#include <cassert>
using namespace std;
namespace test {
using W=__uint128_t;
using U=uint64_t;
inline int first(W x){return U(x)?__builtin_ctzll(U(x)):64+__builtin_ctzll(U(x>>64));}
inline int count(W x){return __builtin_popcountll(U(x))+__builtin_popcountll(U(x>>64));}
struct Hash{size_t operator()(W x)const{return U(x)^(U(x>>64)*0xda00203b92554fcfull);}};
int n,m,r;string row[128],pairname[64];
U side[128];
W star[64],act;
int idx[11][11];
unordered_map<W,int,Hash> memo;
void initialize(){
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
        idx[i][j]=idx[j][i]=r;pairname[r++]=to_string(i)+to_string(j);
    }
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){
        row[m]=to_string(i)+to_string(j)+to_string(k);
        for(int x:{idx[i][j],idx[i][k],idx[j][k]}){
            side[m]|=U(1)<<x;star[x]|=W(1)<<m;
        }
        m++;
    }
}
int cost(W a){
    if(!a)return 0;
    auto it=memo.find(a);if(it!=memo.end())return it->second;
    int z=100;
    for(U x=side[first(a)];x;x&=x-1)z=min(z,1+cost(a&~star[first(x)]));
    memo[a]=z;return z;
}
long families=0, covers=0, attempts=0, bad=0;
bool place(U unpaid,U p,U q){
    attempts++;
    if(!unpaid)return true;
    int best=-1,ways=9999;
    for(U t=unpaid;t;t&=t-1){
        int e=first(t),k=0;
        for(W x=act&star[e];x;x&=x-1){
            U a=side[first(x)];
            k+=!(a&p);k+=!(a&q);
        }
        if(!k)return false;
        if(k<ways)ways=k,best=e;
    }
    U more=unpaid^(U(1)<<best);
    for(int b=0;b<2;b++)for(W x=act&star[best];x;x&=x-1){
        U a=side[first(x)];
        if(bool(a&more)!=bool(b))continue;
        if(!(a&p)&&place(more,p|a,q))return true;
        if(p!=q && !(a&q)&&place(more,p,q|a))return true;
    }
    return false;
}
void inspect(W a,U cover,U forbidden){
    if(!a){
        covers++;
        if(!place(cover,0,0)){
            bad++;
            cout<<"FAIL ";
            for(W x=act;x;x&=x-1)cout<<row[first(x)]<<" ";
            cout<<" | ";
            for(U x=cover;x;x&=x-1)cout<<pairname[first(x)]<<" ";
            cout<<endl;
        }
        return;
    }
    int t=cost(a);
    for(U p=side[first(a)]&~forbidden;p;p&=p-1){
        int e=first(p);W b=a&~star[e];
        if(cost(b)==t-1)inspect(b,cover|(U(1)<<e),forbidden);
        forbidden|=U(1)<<e;
        if(bad)return;
    }
}
void verify(W a){
    act=a;families++;inspect(a,0,0);
}
int run(int argc,char**argv){
    if(argc<2)return 2;
    n=atoi(argv[1]);assert(n>=3&&n<=10);
    initialize();
    if(n<=6){
        for(W a=1;a<(W(1)<<m)&&!bad;a++){
            bool crit=true;int t=cost(a);
            for(W x=a;x;x&=x-1)if(cost(a&~(x&-x))==t){crit=false;break;}
            if(crit)verify(a);
        }
    }else{
        assert(argc>=3);
        mt19937_64 gen(argc>=4?atoi(argv[3]):51227);
        vector<int> seq(m);iota(seq.begin(),seq.end(),0);
        for(int i=0;i<atoi(argv[2])&&!bad;i++){
            if(memo.size()>3000000)memo.clear();
            W a=0;unsigned chance=12+gen()%89;
            for(int j=0;j<m;j++)if(gen()%100<chance)a|=W(1)<<j;
            int t=cost(a);
            shuffle(seq.begin(),seq.end(),gen);
            for(int j:seq)if((a>>j&1)&&cost(a&~(W(1)<<j))==t)a&=~(W(1)<<j);
            if(a)verify(a);
        }
    }
    cout<<"n="<<n<<" families="<<families<<" covers="<<covers<<" recursive-calls="<<attempts<<" failed="<<bad<<endl;
    return 0;
}
}
int main(int argc,char**argv){return test::run(argc,argv);}
