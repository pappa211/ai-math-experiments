// Local F_2 Morse diagnostics. No claim of a proof from the output.
#include <algorithm>
#include <iostream>
#include <array>
#include <set>
#include <map>
#include <random>
#include <vector>
#include <unordered_map>
#include <cstdint>
#include <cassert>
using namespace std;
using U=uint32_t;
int n,m,k,tm=-1;
vector<pair<int,int>> E;
vector<signed char> phase;
int p[40],parity[40];
vector<U> rem;
array<int,40> counts{};
int fsize(U x){return __builtin_popcount(x);}
void enumerate_faces(int i,U s){
    rem.push_back(s);
    counts[fsize(s)]++;
    for(int j=i;j<m;j++){
        auto [a,b]=E[j];
        int r=p[a],t=p[b];
        if(r<0||t<0)continue;
        if(a==tm&&r!=a)continue;
        if(b==tm&&t!=b)continue;
        if(r==b) {
            if(!parity[a])continue;
            p[a]=p[b]=-1;
            enumerate_faces(j+1,s|(1u<<j));
            p[a]=b;p[b]=a;
        } else {
            int l=parity[a],q=parity[b];
            p[a]=p[b]=-1;p[r]=t;p[t]=r;
            parity[r]=parity[t]=l^q^1;
            enumerate_faces(j+1,s|(1u<<j));
            p[r]=a;p[t]=b;p[a]=r;p[b]=t;
            parity[r]=parity[a]=l;parity[t]=parity[b]=q;
        }
    }
}
void matching(){
    phase.assign(1u<<m,-1);
    for(U s:rem)phase[s]=0;
    for(int i=0;i<m;i++) {
        U b=1u<<i;
        for(U s:rem)if(!(s&b)&&!phase[s]&&!phase[s|b]){
            phase[s]=i+1;
            phase[s|b]=-i-2;
        }
        rem.erase(remove_if(rem.begin(),rem.end(),[](U s){return phase[s]!=0;}),rem.end());
    }
}
using Col=vector<U>;
void add(Col& c,const Col& d){
    if(d.empty())return;
    if(c.empty()){c=d;return;}
    Col ans;ans.reserve(c.size()+d.size());
    set_symmetric_difference(c.begin(),c.end(),d.begin(),d.end(),back_inserter(ans));
    c.swap(ans);
}
unordered_map<U,Col> memo;
size_t mem=0;
void descend(Col& out,U s,int depth){
    if(depth>2000||mem>280000000){cerr<<"abort memory/depth"<<endl;exit(2);}
    int f=phase[s];
    if(f<0)return;
    if(!f){add(out,Col(1,s));return;}
    auto it=memo.find(s);
    if(it!=memo.end()){add(out,it->second);return;}
    Col c;
    U t=s|(1u<<(f-1));
    U z=s;
    while(z){
        U b=z&-z;z^=b;
        descend(c,t^b,depth+1);
    }
    add(out,c);
    mem+=96+4*c.capacity();
    memo.emplace(s,move(c));
}
int rank_bound(vector<U>& C){
    unordered_map<U,Col> base;
    memo.clear();mem=0;
    for(U s:C){
        Col c;
        for(U z=s;z;z&=z-1)descend(c,s^(z&-z),0);
        while(!c.empty()){
            U b=c.back();
            auto it=base.find(b);
            if(it==base.end()){mem+=96+4*c.capacity();base.emplace(b,move(c));break;}
            add(c,it->second);
        }
    }
    return base.size();
}
int main(int argc,char**argv){
    cin>>n>>m>>k>>tm;
    assert(m<=27&&n<40&&k<n);
    for(int i=0;i<m;i++){int a,b;cin>>a>>b;E.push_back({a,b});}
    mt19937 rng(argc>1?atoi(argv[1]):0);
    if(argc>1)shuffle(E.begin(),E.end(),rng);
    for(int i=0;i<n;i++)p[i]=i;
    enumerate_faces(0,0);
    cout<<"faces="<<rem.size()<<"   sizes";
    for(int j=0;j<=n;j++)cout<<" "<<counts[j];
    cout<<endl;
    matching();
    vector<U> C[40];
    for(U s:rem)C[fsize(s)].push_back(s);
    cout<<"critical="<<rem.size()<<"   sizes";
    for(int j=0;j<=n;j++)cout<<" "<<C[j].size();
    cout<<endl;
    int p=0;
    for(int i=1;i<=k;i++) {
        int r=0;
        if(C[i-1].size()&&C[i].size())r=rank_bound(C[i]);
        int h=int(C[i-1].size())-r-p;
        cout<<"boundary "<<i<<" rank "<<r<<" beta "<<i-2<<" = "<<h<<" bytes "<<mem<<endl;
        assert(h>=0);
        if(h>0)break;
        p=r;
    }
}
