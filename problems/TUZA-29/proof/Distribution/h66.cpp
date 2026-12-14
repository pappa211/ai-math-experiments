// Check universal extension in the 66-member control using only positive witnesses.
// Build and run from the campaign root, see h66.md.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <string>
#include <vector>
using namespace std;
using M=__uint128_t;
using U=uint64_t;
int first(M x){return U(x)?__builtin_ctzll(U(x)):64+__builtin_ctzll(U(x>>64));}
int countmask(M x){return __builtin_popcountll(U(x))+__builtin_popcountll(U(x>>64));}
constexpr int n=66;
constexpr M H=(M(1)<<n)-1;
array<string,n> rows;
array<M,45> star{};
array<U,n> side{};
array<M,n> conflict{};
array<vector<M>,n> clauses;
vector<M> packs, holes;
U checked=0,leaves=0,splitcount=0;
string rotate1(string s){for(char& c:s) if(c!='9')c=char('0'+(c-'0'+1)%9);sort(s.begin(),s.end());return s;}
void readpositive(){
    ifstream in("proof/JumpControl/10725.cert");
    assert(in);
    int idx[10][10]={};int k=0;
    for(int i=0;i<10;i++)for(int j=i+1;j<10;j++)idx[i][j]=k++;
    for(int i=0;i<n;i++){
        string t; in>>t;
        assert(t.size()==3&&(!i||rows[i-1]<t));
        rows[i]=t;
        int a=t[0]-'0',b=t[1]-'0',c=t[2]-'0';
        assert(0<=a&&a<b&&b<c&&c<=9);
        for(int e:{idx[a][b],idx[a][c],idx[b][c]}){
            star[e]|=M(1)<<i;
            side[i]|=U(1)<<e;
        }
    }
    for(int i=0;i<n;i++){
        for(U w=side[i];w;w&=w-1) conflict[i]|=star[first(w)];
        assert(binary_search(rows.begin(),rows.end(),rotate1(rows[i])));
    }
    int p,q;
    in>>p>>q;
    assert(p==3183&&q==288362);
    for(int i=0;i<p;i++){
        M pack=0;U used=0;
        for(int j=0;j<13;j++){
            int r; in>>r; assert(in&&0<=r&&r<n&&!(used&side[r]));
            used|=side[r]; pack|=M(1)<<r;
        }
        packs.push_back(pack);
    }
    for(int i=0;i<q;i++){
        U cover;in>>cover;assert(in&&!(cover>>45)&&countmask(cover)<=17);
        M missed=H;
        for(U w=cover;w;w&=w-1)missed&=~star[first(w)];
        for(M s:star) if(s&missed){
            M c=missed&~s;
            assert(c);
            if(countmask(c)<=5)holes.push_back(c);
        }
    }
    for(int j=0;j<p;j++){
        M orig=packs[j];
        for(int k=1;k<9;k++){
            M rotated=0;
            for(M z=orig;z;z&=z-1){
                string t=rotate1(rows[first(z)]);
                int i=int(lower_bound(rows.begin(),rows.end(),t)-rows.begin());
                assert(i<n&&rows[i]==t);
                rotated|=M(1)<<i;
            }
            packs.push_back(rotated);
            orig=rotated;
        }
    }
    sort(packs.begin(),packs.end());
    packs.erase(unique(packs.begin(),packs.end()),packs.end());
    cout<<"packings after rotations "<<packs.size()<<endl;
    sort(holes.begin(),holes.end());
    holes.erase(unique(holes.begin(),holes.end()),holes.end());
    for(M c:holes)clauses[first(c)].push_back(c);
    cout<<"verified "<<p<<" packings, "<<q<<" covers. Derived "<<holes.size()<<" distinct clauses of size <= 5."<<endl;
}
// An omitted superset of any complete clause gives a cover by at most 18 pairs.
bool cheap(int changed,M kept,M out){
    auto &v=clauses[changed];
    while(!v.empty()){
        M c=v.back();
        M rem=c&~out;
        if(!rem)return true;
        v.pop_back();
        clauses[first((rem&kept)?(rem&kept):rem)].push_back(c);
    }
    return false;
}
int direct=0;
U getcover(M g,int left){
    if(!g)return 0;
    if(!left)return ~U(0);
    int val[45],hist[10]={};int i=0;
    for(M h:star){int z=countmask(h&g);val[i++]=z;hist[z]++;}
    int cap=0,k=left;
    for(i=9;i>0;i--){
        int d=min(k,hist[i]);
        cap+=i*d;k-=d;
    }
    if(cap<countmask(g))return ~U(0);
    U best=0;int bestscore=100;
    for(M z=g;z;z&=z-1){
        U x=side[first(z)];
        int s=0;
        for(U t=x;t;t&=t-1)s+=val[first(t)];
        if(s<bestscore){bestscore=s;best=x;}
    }
    while(best){
        int i=first(best);
        for(U z=best;z;z&=z-1)if(val[first(z)]>val[i])i=first(z);
        U c=getcover(g&~star[i],left-1);
        if(c!=~U(0))return c|(U(1)<<i);
        best^=U(1)<<i;
    }
    return ~U(0);
}
void addrot(M c){
    for(int k=0;k<9;k++){
        clauses[first(c)].push_back(c);
        M rotated=0;
        for(M z=c;z;z&=z-1){
            string t=rotate1(rows[first(z)]);
            int i=int(lower_bound(rows.begin(),rows.end(),t)-rows.begin());
            assert(i<n&&rows[i]==t);
            rotated|=M(1)<<i;
        }
        c=rotated;
    }
}
array<vector<int>,n+1> active;
bool check(M kept,M out,int d){
    auto &live=active[d];
    if(live.empty()){
        ++direct;
        U c=getcover(H&~out,18);
        if(c!=~U(0)){
            assert(countmask(c)<=18);
            M missed=H;
            for(U z=c;z;z&=z-1)missed&=~star[first(z)];
            assert(missed&&!(missed&~out));
            addrot(missed);
            ++leaves;
            return true;
        }
        cerr<<"inconclusive omissions";
        for(M w=out;w;w&=w-1)cerr<<" "<<rows[first(w)];
        cerr<<endl;
        return false;
    }
    int pick=-1;
    array<int,n> score{};
    for(int j:live){
        M need=packs[j]&~kept;
        if(!need){
            assert(!(packs[j]&out));++checked;
            return true;
        }
        int k=countmask(need);
        if(k==1){pick=first(need);break;}
        while(need){score[first(need)]+=1<<(13-k);need&=need-1;}
    }
    if(pick<0)pick=int(max_element(score.begin(),score.end())-score.begin());
    M bit=M(1)<<pick;
    assert(!(bit&(kept|out)));
    ++splitcount;
    if(cheap(pick,kept,out|bit))++leaves;
    else{
        auto &next=active[d+1];next.clear();
        for(int j:live)if(!(packs[j]&bit))next.push_back(j);
        if(!check(kept,out|bit,d+1))return false;
    }
    return check(kept|bit,out,d);
}
int main(){
    readpositive();
    int orbits=0;
    for(int i=0;i<n;i++){
        bool representative=true;
        string t=rows[i];
        for(int j=0;j<9;j++){t=rotate1(t); if(t<rows[i])representative=false;}
        if(!representative)continue;
        orbits++;
        M bit=M(1)<<i;
        auto &a=active[0];a.clear();
        for(int j=0;j<int(packs.size());j++)if(packs[j]&bit)a.push_back(j);
        M pcover=0; U forced=(U(1)<<45)-1;
        for(int j:a){
            pcover|=packs[j];
            U u=0;for(M z=packs[j];z;z&=z-1)u|=side[first(z)];
            forced&=u;
        }
        assert(!(H&~conflict[i]&~pcover)&&!(forced&~side[i]));
        cout<<rows[i]<<" uses "<<a.size()<<" packings"<<endl;
        if(!check(bit,0,0))return 1;
    }
    assert(orbits==8&&checked+leaves==splitcount+orbits);
    cout<<"Direct covers "<<direct<<". PASS "<<orbits<<" orbits. Splits "<<splitcount<<", leaves by packing "<<checked<<", by cover "<<leaves<<"."<<endl;
}
