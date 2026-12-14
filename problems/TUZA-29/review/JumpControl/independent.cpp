// Independent verifier for the cyclic family. Input is proof/JumpControl/10725.cert.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
using F = unsigned __int128;
using E = uint64_t;
constexpr F all = (F(1)<<66)-1;
#define demand(p) do { if(!(p)) { cerr<<"audit failed, line "<<__LINE__<<"\n"; exit(1); } } while(false)
template<typename T> int bits(T m) {
    return __builtin_popcountll(E(m)) + __builtin_popcountll(E(F(m)>>64));
}
int low(F p){
    demand(p!=0);
    return E(p)?__builtin_ctzll(E(p)):64+__builtin_ctzll(E(p>>64));
}
F f(int i){return F(1)<<i;}
int edge[10][10];
E e(int i,int j){demand(i!=j);return E(1)<<edge[i][j];}
string gen[]={"012","014","017","019","024","025","036","049"};
string shift(string t,int n) {
    for(auto &c:t) if(c!='9') c='0'+(c-'0'+n)%9;
    sort(t.begin(),t.end());
    return t;
}
vector<string> a;
int idx(string t){
    int i=int(find(a.begin(),a.end(),t)-a.begin());
    demand(i<66); return i;
}
E sides[66];
F through[45],sharp;
void instance(){
    int k=0;
    for(int i=0;i<10;i++)for(int j=i+1;j<10;j++)edge[i][j]=edge[j][i]=k++;
    set<string> h;
    for(auto g:gen)for(int i=0;i<9;i++)h.insert(shift(g,i));
    demand(h.size()==66);
    a.assign(h.begin(),h.end());
    for(int i=0;i<66;i++) {
        auto t=a[i];
        for(int j=0;j<3;j++){
            int q=edge[t[j]-'0'][t[(j+1)%3]-'0'];
            sides[i]|=E(1)<<q; through[q]|=f(i);
        }
        if(t[2]!='9'||t[0]<='1') sharp|=f(i);
    }
    demand(bits(sharp)==55);
    vector<string> witness={"027","038","049","056","128","136","147","159","246","357","458","678"};
    E seen=0;
    for(auto t:witness){
        int u=idx(t); demand((f(u)&sharp)&&!(sides[u]&seen));
        seen|=sides[u];
    }
    demand(bits(seen)==36);
    for(auto ts:through) demand(bits(ts)==4||bits(ts)==5);
}

// Enumerate the 3-star and the disjoint perfect matching left by a 13-packing,
// then tile every other pair exactly once. A pivot is a remaining pair.
set<F> packs;
int leaves;
void tile(E left,F available,F taken){
    if(!left){
        demand(bits(taken)==13); demand(taken&~sharp); packs.insert(taken); return;
    }
    int best=6; F choices=0;
    for(E s=left;s;s&=s-1){
        F t=through[low(s)]&available;
        if(!t)return;
        if(bits(t)<best){ choices=t; best=bits(t); }
    }
    for(F t=choices;t;t&=t-1){
        int q=low(t); E v=sides[q]; demand((v&left)==v);
        F b=available;
        for(E w=v;w;w&=w-1)b&=~through[low(w)];
        tile(left^v,b,taken|f(q));
    }
}
void matching(unsigned pts,E missing){
    if(!pts) {
        ++leaves;
        F ok=all;
        for(E z=missing;z;z&=z-1)ok&=~through[low(z)];
        tile(((E(1)<<45)-1)^missing,ok,0); return;
    }
    int i=low(pts); pts^=1u<<i;
    for(unsigned q=pts;q;q&=q-1)matching(pts^(1u<<low(q)),missing|e(i,low(q)));
}
void enumerate(){
    for(int j=0;j<10;j++)for(unsigned s=0;s<1024;s++)if(bits(s)==3&&!(s>>j&1)){
        E m=0;
        for(unsigned t=s;t;t&=t-1)m|=e(j,low(t));
        matching(1023u^s^(1u<<j),m);
    }
    demand(leaves==12600&&!packs.empty());
    cout<<leaves<<" unused-pair graphs, "<<packs.size()<<" maximum packings, none in J"<<endl;
}

// Split into 0..4 and 5..9. Fix the cross pairs NOT chosen by the cover.
// Each mixed triple with both cross pairs unchosen forces its internal pair.
// Precompute optimal internal costs over the 1024 possible forced masks per side.
int exactCost(F members){
    int intra[5][5],n=0;
    for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)intra[i][j]=intra[j][i]=1<<(n++);
    int share[5][5]={}, must[5][32]={};
    vector<int> pure[2];
    for(F b=members;b;b&=b-1){
        auto t=a[low(b)]; int x=t[0]-'0',y=t[1]-'0',z=t[2]-'0';
        if(z<5||x>=5){
            int c=x/5; x%=5; y%=5; z%=5;
            pure[c].push_back(intra[x][y]|intra[y][z]|intra[z][x]);
        } else if(y<5)share[x][y]|=1<<(z-5);
        else for(int r=0;r<32;r++)if((r>>(y-5)&1)&&(r>>(z-5)&1))must[x][r]|=intra[y-5][z-5];
    }
    int dp[2][1024];
    for(int c=0;c<2;c++){
        for(int m=1023;m>=0;m--){
            bool ok=true;
            for(int t:pure[c])if(!(m&t))ok=false;
            dp[c][m]=ok?bits(m):99;
            for(int i=1;i<=512;i*=2)dp[c][m]=min(dp[c][m],dp[c][m|i]);
        }
    }
    int ans=45;
    for(int X=0;X<(1<<25);X++){
        int r[5],left=0,right=0;
        for(int i=0;i<5;i++){
            r[i]=(X>>(5*i))&31; right|=must[i][r[i]];
            for(int j=0;j<i;j++)if(share[j][i]&r[i]&r[j])left|=intra[j][i];
        }
        ans=min(ans,25-bits(X)+dp[0][left]+dp[1][right]);
    }
    return ans;
}
void costs(){
    int h=exactCost(all),j=exactCost(sharp);
    cout<<"tau(H)="<<h<<" tau(J)="<<j<<endl;
    demand(h==20&&j==17);
    for(auto g:gen){
        int v=exactCost(all^f(idx(g)));cout<<"tau(H - "<<g<<")="<<v<<endl; demand(v==19);
    }
}

// An omitted member and one/two earlier omissions can force a retained
// member via a 3/4-residue. Longer residues are watched on one member.
// Only a full containment test certifies a long-residue pruning step.
F forceRetain[66][66][66];
vector<F> watch[66],buckets[67];
uint64_t calls,children,early,covered,viaShift;
vector<F> byFirstThree[66][66][66];
int rotateBy[9][66];
F rotated(F subset,int k){
    F image=0;
    for(F y=subset;y;y&=y-1)image|=f(rotateBy[k][low(y)]);
    return image;
}
// Lists of 17-cover witnesses can depend on orientation. If all packings have
// been hit, also look for a witness matching a rotated omission set.
// The choice of starting orientation is a speed heuristic only.
void finish(F out,int last){
    int best=512,t=0;
    for(int n=0;n<9;n++){
        int val=0;
        for(int j=0;j<9;j++)if(f(rotateBy[(j+n)%9][1])&out)val|=1<<j;
        if(val<best){best=val;t=(9-n)%9;}
    }
    for(int step=0;step<9;step++){
        int n=(t+step)%9;
        F r=rotated(out,n);
        for(F b=r;b;b&=b-1)for(F c=b&(b-1);c;c&=c-1)for(F d=c&(c-1);d;d&=d-1){
            for(F y:byFirstThree[low(b)][low(c)][low(d)])if(!(y&~r)){
                F z=rotated(y,(9-n)%9);
                demand(!(z&~out));
                watch[low((last>=0&&(f(last)&z))?f(last):z)].push_back(z);
                ++viaShift;
                return;
            }
        }
    }
    demand(false);
}
void loadWitnesses(){
    for(int j=0;j<9;j++)for(int i=0;i<66;i++)rotateBy[j][i]=idx(shift(a[i],j));
    string s;
    for(auto t:a)demand(bool(cin>>s)&&s==t);
    int m,n;demand(bool(cin>>m>>n)&&m==3183&&n==288362);
    auto todo=packs;
    for(int j=0;j<m;j++){
        F p=0; E seen=0;
        for(int k=0;k<13;k++){
            int u;demand(bool(cin>>u)&&u>=0&&u<66&&!(seen&sides[u]));
            p|=f(u); seen|=sides[u];
        }
        demand(todo.erase(p)==1);
    }
    demand(todo.empty());
    int hist[67]={};
    for(int j=0;j<n;j++){
        E w; demand(bool(cin>>w)&&!(w>>45)&&bits(w)<=17);
        F r=0;
        for(int i=0;i<66;i++)if(!(sides[i]&w))r|=f(i);
        int k=bits(r); ++hist[k]; demand(k>=3);
        F tail=r&(r-1);
        byFirstThree[low(r)][low(tail)][low(tail&(tail-1))].push_back(r);
        if(k>4)watch[low(r)].push_back(r);
        else for(F v=r;v;v&=v-1){
            int i=low(v);
            F possible=r^f(i);
            for(F w=possible;w;w&=w-1){
                int j=low(w);
                if(k==3)forceRetain[i][j][j]|=possible^f(j);
                else for(F z=w&(w-1);z;z&=z-1){
                    int h=low(z);
                    forceRetain[i][j][h]|=possible^f(j)^f(h);
                }
            }
        }
    }
    demand(!(cin>>s));
    for(int i=0;i<=66;i++)if(hist[i])cout<<i<<" misses: "<<hist[i]<<"\n";
    cout<<flush;
}
bool omit(int i,F &keep,F &out){
    demand(!((out|keep)&f(i)));
    F added=0;
    for(F b=out;b;b&=b-1){
        auto row=forceRetain[i][low(b)];
        for(F c=b;c;c&=c-1)added|=row[low(c)];
    }
    out|=f(i);
    if(added&out){++early;return false;}
    keep|=added;
    auto &w=watch[i];
    while(!w.empty()){
        F clause=w.back(), remaining=clause&~out;
        if(!remaining){++covered;return false;}
        w.pop_back();
        watch[low((clause&keep)?(clause&keep):remaining)].push_back(clause);
    }
    return true;
}
// Every no-13 completion must omit some undecided member of the chosen
// surviving packing. Partition on the first omitted member in score order.
void exclude(int depth,F keep,F out,int last){
    ++calls;
    auto &v=buckets[depth];
    if(v.empty()){finish(out,last);return;}
    int score[66]={},best=14; F pivot=0;
    for(F p:v){
        F q=p&~keep;int b=bits(q);
        if(!b)return;
        if(b<best){best=b;pivot=q;}
        if(b==1)break;
        for(F x=q;x;x&=x-1)score[low(x)]+=1<<(13-b);
    }
    demand(pivot&&!(pivot&out));
    while(pivot){
        int i=low(pivot);
        for(F b=pivot;b;b&=b-1)if(score[low(b)]>score[i])i=low(b);
        F k=keep,d=out;
        ++children;
        if(omit(i,k,d)){
            auto &next=buckets[depth+1];next.clear();
            for(F p:v)if(!(p&f(i)))next.push_back(p);
            exclude(depth+1,k,d,i);
        }
        pivot^=f(i);
        keep|=f(i);
    }
}
void allSubfamilies(){
    // Among rotations choose a lexicographically greatest omission word on 025.
    vector<int> cycle;
    for(int i=0;i<9;i++)cycle.push_back(idx(shift("025",i)));
    demand(set<int>(cycle.begin(),cycle.end()).size()==9);
    int nr=0;
    for(int x=511;x>=0;x--){
        string w;
        for(int i=0;i<9;i++)w+=char('0'+(x>>i&1));
        bool maximal=true;
        for(int i=1;i<9;i++)if(w<w.substr(i)+w.substr(0,i))maximal=false;
        if(!maximal)continue;
        ++nr;
        F k=0,d=0;
        for(int i=0;i<9;i++)if(w[i]=='0')k|=f(cycle[i]);
        bool ok=true;
        for(int i=0;i<9;i++)if(w[i]=='1'){
            int t=cycle[i];
            if((k&f(t))||!omit(t,k,d)){ok=false;break;}
        }
        if(ok){
            buckets[0].clear();
            for(auto p:packs)if(!(p&d))buckets[0].push_back(p);
            exclude(0,k,d,-1);
        }
        if(nr%10==0||nr==1)cout<<"patterns "<<nr<<" nodes "<<calls<<" children "<<children<<" short "<<early<<" long "<<covered<<" rotated "<<viaShift<<endl;
    }
    demand(nr==60);
}
int main(){
    instance(); enumerate(); costs(); loadWitnesses(); allSubfamilies();
    cout<<"PASS"<<endl;
}

