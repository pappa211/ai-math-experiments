// Exact diagnostics for the local cost in cuts.md. At most ten points.
#include <cstdint>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <unordered_map>
#include <array>
using namespace std;
using T=__uint128_t;
using U=uint64_t;
inline int pop(T a){return __builtin_popcountll((U)a)+__builtin_popcountll((U)(a>>64));}
inline int bit(T a){return (U)a ? __builtin_ctzll((U)a) : 64+__builtin_ctzll((U)(a>>64));}
struct Hash{size_t operator()(T a)const{return (U)a+((U)(a>>64))*0x318d942732240d7bULL;}};
struct Form{int a,b,c;}; // a is the internal base
struct Search{
    int nbits=0;
    Form t[128];
    T rows[64]={};
    U support=0;
    unordered_map<T,int,Hash> mem;
    int tau(T a){
        if(!a)return 0;
        auto ii=mem.find(a);if(ii!=mem.end())return ii->second;
        auto [x,y,z]=t[bit(a)];
        int r=1+min({tau(a&~rows[x]),tau(a&~rows[y]),tau(a&~rows[z])});
        if(mem.size()<1000000)mem.emplace(a,r);
        return r;
    }
    void add(int a,int b,int c){
        T e=T(1)<<nbits;
        rows[a]|=e;rows[b]|=e;rows[c]|=e;
        support|=(U(1)<<b)|(U(1)<<c);
        t[nbits++]={a,b,c};
    }
    int best=100;
    void go(T live,T unpaid,U open,int num){
        if(!live){
            best=min(best,tau(unpaid)-num);
            return;
        }
        int ub=pop(open)/2;
        if(best<=-num-ub)return;
        if(best<=tau(unpaid)-num-2*ub)return;
        int v=bit(open);
        for(T choices=live&rows[v];choices;choices&=choices-1){
            auto [a,b,c]=t[bit(choices)];
            go(live&~(rows[a]|rows[b]|rows[c]),unpaid&~rows[a],open&~((U(1)<<b)|(U(1)<<c)),num+1);
        }
        go(live&~rows[v],unpaid,open&~(U(1)<<v),num);
    }
    int run(){
        T all=(T(1)<<nbits)-1;
        go(all,all,support,0);
        return best;
    }
};
int main(){
    int n;U mask;
    while(cin>>n>>mask){
        assert(n<=10);
        int id[10][10];int q=0;
        for(int i=0;i<n;i++)for(int j=0;j<i;j++) id[i][j]=id[j][i]=q++;
        auto connected=[&](int i,int j){return mask>>id[i][j]&1;};
        vector<array<int,3>> fs;
        for(int i=0;i<n;i++)for(int j=0;j<i;j++) if(connected(i,j))
        for(int k=0;k<j;k++) if(connected(j,k)&&connected(k,i))fs.push_back({i,j,k});
        int few=100,many=-100,score=0,mc=-1,ml=100,mh=-100;
        int count[10]={},lo[10]={},hi[10]={};
        for(int x=1;x<(1<<(n-1));x++){
            Search s;
            auto split=[&](int i,int j){return ((x>>i)^(x>>j))&1;};
            for(auto [a,b,c]:fs){
                if(!split(a,b)&&!split(a,c)) continue;
                if(split(a,b)){if(split(a,c))swap(a,c);else swap(b,c);}
                assert(!split(a,b)&&split(a,c)&&split(b,c));
                s.add(id[a][b],id[a][c],id[b][c]);
            }
            int d=s.run(), p=min(pop(x),n-pop(x));
            int w=0;
            for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(connected(i,j)&&split(i,j))++w;
            if(w>mc){mc=w;ml=mh=d;}
            if(w==mc){ml=min(ml,d);mh=max(mh,d);}
            score+=d;count[p]+=d;lo[p]=min(lo[p],d);hi[p]=max(hi[p],d);
            few=min(few,d);many=max(many,d);
        }
        cout<<n<<" "<<mask<<" "<<score<<" "<<few<<" "<<many<<" "<<mc<<" "<<ml<<" "<<mh;
        for(int i=1;i<=n/2;i++)cout<<" "<<count[i]<<" "<<lo[i]<<" "<<hi[i];
        cout<<endl;
    }
}
