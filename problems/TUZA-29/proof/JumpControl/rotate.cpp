// Standalone checker for the finite jump example. Build with C++17.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>
using namespace std;

using Mask = __uint128_t;
using Edges = uint64_t;
constexpr int n=66;
constexpr Mask H=(Mask(1)<<n)-1;
int sizeOf(Mask x) {
    return __builtin_popcountll(Edges(x))+__builtin_popcountll(Edges(x>>64));
}
int first(Mask x) {
    if (Edges(x)) return __builtin_ctzll(Edges(x));
    return 64+__builtin_ctzll(Edges(x>>64));
}
void check(bool ok) {
    if(!ok) { cerr<<"Invalid data or incomplete certificate\n"; exit(1); }
}
array<Edges,n> sides{};
array<Mask,45> through{};
array<vector<Mask>,n> clauses;
uint64_t costNodes=0, nodes=0, leavesByCover=0, leavesByPacking=0;

// Decide cost by branching on all sides of a single uncovered triple.
bool coverable(Mask R, int budget) {
    ++costNodes;
    if(!R) return true;
    if(!budget) return false;
    int count[45], freq[9]={};
    for(int e=0;e<45;++e) {
        count[e]=sizeOf(R&through[e]);
        ++freq[count[e]];
    }
    // A union of "budget" stars has size at most the sum of the largest degrees.
    int cap=0, num=budget;
    for(int i=8;i>0;--i) {
        int take=min(num,freq[i]);
        cap+=i*take;
        num-=take;
    }
    if(cap<sizeOf(R))return false;
    Edges chosen=0;
    int best=100;
    for(Mask t=R;t;t&=t-1) {
        Edges block=sides[first(t)];
        int score=0;
        for(Edges z=block;z;z&=z-1)score+=count[first(z)];
        if(score<best) {best=score; chosen=block;}
    }
    check(chosen!=0);
    for(Edges z=chosen;z;z&=z-1)
        if(coverable(R&~through[first(z)],budget-1))return true;
    return false;
}

// A clause C is the set of faces a particular <=17-pair cover misses.
// Whenever C is contained in 'out', this branch is settled.
// Lists keyed by one face of C speed up the search. Every pruning
// decision checks the entire containment, so completeness of the lists
// is irrelevant to soundness.
bool cheap(int changed, Mask in, Mask out) {
    auto &list=clauses[changed];
    while(!list.empty()){
        Mask C=list.back();
        if((C&out)==C)return true;
        list.pop_back();
        Mask rest=C&~out;
        clauses[first((rest&in)?(rest&in):rest)].push_back(C);
    }
    return false;
}

// active contains the indices of supplied packings not yet hit by out.
vector<Mask> packings;
array<vector<int>,n+1> active;
void verify(int d, Mask in, Mask out) {
    ++nodes;
    auto &alive=active[d];
    check(!alive.empty());
    int score[n]={};
    int chosen=-1;
    for(int j:alive) {
        Mask rem=packings[j]&~in;
        if(!rem) {
            check((packings[j]&in)==packings[j]);
            ++leavesByPacking;
            return;
        }
        int k=sizeOf(rem);
        if(k==1){chosen=first(rem);break;}
        int weight=1<<(13-k);
        while(rem) {
            score[first(rem)]+=weight;
            rem&=rem-1;
        }
    }
    if(chosen<0)chosen=int(max_element(score,score+n)-score);
    Mask bit=Mask(1)<<chosen;
    check(!(bit&(in|out)));
    if(cheap(chosen,in,out|bit))++leavesByCover;
    else{
        auto &next=active[d+1];
        next.clear();
        for(int j:alive)if(!(packings[j]&bit))next.push_back(j);
        verify(d+1,in,out|bit);
    }
    verify(d,in|bit,out);
}

int main(){
    int edge[10][10]={},num=0;
    for(int a=0;a<10;++a)for(int b=a+1;b<10;++b)edge[a][b]=num++;
    string prev, t; array<string,n> faces{};
    for(int i=0;i<n;++i){
        check(bool(cin>>t) && t.size()==3 && prev<t);
        int a=t[0]-'0',b=t[1]-'0',c=t[2]-'0';
        check(0<=a&&a<b&&b<c&&c<10);
        for(int e:{edge[a][b],edge[a][c],edge[b][c]}) {
            sides[i]|=Edges(1)<<e;
            through[e]|=Mask(1)<<i;
        }
        prev=t; faces[i]=t;
    }
    int np=0,nc=0;
    check(bool(cin>>np>>nc)&&np>=1&&np<=100000&&nc>=1&&nc<=10000000);
    for(int i=0;i<np;++i){
        Edges used=0;
        Mask P=0;
        for(int j=0;j<13;++j){
            int face;
            check(bool(cin>>face)&&face>=0&&face<n);
            check(!(used&sides[face]));
            used|=sides[face];
            P|=Mask(1)<<face;
        }
        packings.push_back(P);active[0].push_back(i);
    }
    for(int i=0;i<nc;++i){
        Edges S;
        check(bool(cin>>S)&&!(S>>45)&&sizeOf(S)<=17);
        Mask C=H;
        for(;S;S&=S-1)C&=~through[first(S)];
        check(C!=0);
        clauses[first(C)].push_back(C);
    }
    check(!(cin>>t));
    cout<<np<<" packings and "<<nc<<" covers verified"<<endl;
    check(!coverable(H,19));
    cout<<"No cover of H by 19 pairs. Search nodes "<<costNodes<<endl;
    // Choose one representative of each binary pattern on a 9-cycle.
    // Relabeling 0->1->...->8->0 fixes 9. Check it acts on H.
    auto rotate=[](string t) {
        for(char& c:t)if(c!='9') c=(c=='8'?'0':char(c+1));
        sort(t.begin(),t.end());
        return t;
    };
    for(auto f:faces)check(binary_search(faces.begin(),faces.end(),rotate(f)));
    vector<int> orbit;
    string start="014";
    t=start;
    do{
        int j=int(find(faces.begin(),faces.end(),t)-faces.begin());
        check(j<n);
        orbit.push_back(j);
        t=rotate(t);
    }while(t!=start);
    check(orbit.size()==9);
    int reps=0;
    for(int pattern=0;pattern<512;++pattern) {
        int p=pattern; bool minimal=true;
        for(int a=0;a<9;++a){
            p=(p>>1)|((p&1)<<8);
            if(p<pattern)minimal=false;
        }
        if(!minimal)continue;
        ++reps;
        Mask in=0,out=0;
        for(int a=0;a<9;++a) {
            Mask bit=Mask(1)<<orbit[a];
            if(pattern>>a&1)out|=bit; else in|=bit;
        }
        bool simple=false;
        for(int j:orbit)if((out>>j&1)&&cheap(j,in,out)) {
            ++leavesByCover;
            simple=true; break;
        }
        if(simple)continue;
        active[0].clear();
        for(int j=0;j<np;++j)if(!(packings[j]&out))active[0].push_back(j);
        verify(0,in,out);
    }
    check(reps==60);
    check(leavesByPacking+leavesByCover==nodes-leavesByPacking+reps);
    cout<<"PASS branches "<<nodes-leavesByPacking
        <<" leaves by packing "<<leavesByPacking<<" by cover "<<leavesByCover<<endl;
}
