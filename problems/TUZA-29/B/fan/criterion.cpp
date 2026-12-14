#include <algorithm>
#include <array>
#include <vector>
#include <numeric>
#include <iostream>
#include <random>
#include <cstdint>
#include <cassert>
#include <unordered_map>
using namespace std;
using W=__uint128_t;
struct Triple {int i,j,k;};
inline int ctz(W x){return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}
inline int pop(W x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
struct Hash{size_t operator()(W x)const{return (uint64_t)x^((uint64_t)(x>>64)*0x9e3779b97f4a7c15ULL);}};
constexpr int mx=11;
int n,m;
vector<Triple> tr;
W ed[mx][mx],vv[mx];
W half[128][3];
mt19937_64 engine(217);
unordered_map<W,int,Hash> memo;
int cost(W x){
    if(!x)return 0;
    auto p=memo.find(x); if(p!=memo.end())return p->second;
    int i=ctz(x);
    int z=1+min({cost(x&~half[i][0]),cost(x&~half[i][1]),cost(x&~half[i][2])});
    return memo.emplace(x,z).first->second;
}
int match(int i,int r,W a){
    if(!r)return 0;
    int j=__builtin_ctz(r);r^=1<<j;
    int mu=match(i,r,a);
    for(int P=r; P; P&=P-1){
        int k=__builtin_ctz(P);
        if(a&ed[j][k]&vv[i])mu=max(mu,1+match(i,r^(1<<k),a));
    }
    return mu;
}
int plus_cost(int i,int r,W a,W b){
    if(!r)return cost(b);
    int j=__builtin_ctz(r);r^=1<<j;
    int mu=plus_cost(i,r,a,b);
    for(int P=r; P; P&=P-1){
        int k=__builtin_ctz(P);
        if(a&ed[j][k]&vv[i])mu=max(mu,2+plus_cost(i,r^(1<<k),a,b&~ed[j][k]));
    }
    return mu;
}
int record[4]; int witness;
void print(W a){
    cout<<cost(a)<<" [";
    for(int t=0;t<m;t++)if(a>>t&1){auto [i,j,k]=tr[t];cout<<i<<j<<k<<" ";}
    cout<<"] ";
    for(int i=0;i<n;i++){
        int r=((1<<n)-1)^(1<<i);
        cout<<i<<"("<<cost(a&~vv[i])<<"+"<<match(i,r,a)<<","<<plus_cost(i,r,a,a&~vv[i])<<") ";
    }
    cout<<endl;
}
int verify(W a,bool display=false){
    if(!a)return -1;
    int t=cost(a); bool good=true, degree2=true;
    for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(pop(a&ed[i][j])==1)degree2=false;
    for(int i=0;i<n;i++){
        int r=((1<<n)-1)^(1<<i);
        if(cost(a&~vv[i])+match(i,r,a)>=t)return -1;
    }
    for(int i=0;i<n;i++){
        int r=((1<<n)-1)^(1<<i);
        if(plus_cost(i,r,a,a&~vv[i])>=t){good=false;break;}
    }
    int z=degree2+2*good;
    if(++record[z]<=3||display)print(a);
    if(good)witness++;
    return z;
}
int main(int argc,char**argv){
    n=atoi(argv[1]);
    for(int i=0;i<n;i++)for(int j=0;j<i;j++)for(int k=0;k<j;k++){
        W b=W(1)<<m;tr.push_back({k,j,i});
        vv[i]|=b;vv[j]|=b;vv[k]|=b;
        ed[i][j]|=b;ed[j][i]|=b;ed[i][k]|=b;ed[k][i]|=b;ed[j][k]|=b;ed[k][j]|=b;
        m++;
    }
    for(int x=0;x<m;x++){
        auto [i,j,k]=tr[x];
        half[x][0]=ed[i][j];half[x][1]=ed[i][k];half[x][2]=ed[j][k];
    }
    if(n<=6){for(W a=1;a<(W(1)<<m);a++)verify(a);}
    else for(int trial=0;trial<atoi(argv[2]);trial++){
        if(memo.size()>2000000)memo.clear();
        W a=0;
        int chance=25+engine()%76;
        for(int i=0;i<m;i++)if(engine()%100<chance)a|=W(1)<<i;
        verify(a);
        if(trial%4==0){
            vector<int> q(m); iota(q.begin(),q.end(),0);shuffle(q.begin(),q.end(),engine);
            int t=cost(a);
            for(int i:q) if(cost(a&~(W(1)<<i))==t)a&=~(W(1)<<i);
            verify(a);
        }
        if(witness)break;
    }
    for(int z:record)cout<<z<<" ";cout<<endl;
}
