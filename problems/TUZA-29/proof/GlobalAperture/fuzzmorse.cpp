#define main onecase
#include "morse.cpp"
#undef main
int test(){
    rem.clear();counts.fill(0);
    for(int i=0;i<n;i++)p[i]=i,parity[i]=0;
    enumerate_faces(0,0);
    if(rem.size()>25000000){cerr<<"oversize"<<endl;exit(2);}
    matching();
    vector<U> C[40];
    for(U s:rem)C[fsize(s)].push_back(s);
    int prev=0;
    for(int i=1;i<=k;i++) {
        int r=0;
        if(C[i-1].size()&&C[i].size())r=rank_bound(C[i]);
        int h=int(C[i-1].size())-r-prev;
        if(h<0){cerr<<"negative rank"<<endl;exit(3);}
        if(h>0)return i-1;
        prev=r;
    }
    return k;
}
int main(int argc,char**argv){
    mt19937 rng(14361);
    int tot=atoi(argv[1]),bad=0;
    for(int it=0;it<tot;it++){
        n=8+rng()%8;
        int cap=min(25,n+int(rng()%10)+1);
        vector<pair<int,int>> all;
        for(int i=0;i<n;i++)for(int j=0;j<i;j++)all.emplace_back(i,j);
        shuffle(all.begin(),all.end(),rng);
        E.clear();
        U bits[40]={};
        for(auto [a,b]:all){
            if(bits[a]&bits[b])continue;
            E.emplace_back(a,b);
            bits[a]|=1u<<b;bits[b]|=1u<<a;
            if(E.size()>=cap)break;
        }
        m=E.size();
        k=n;
        for(U I=0;I<(1u<<n);I++){
            if(n-fsize(I)>=k)continue;
            U t=I;
            while(t&&!(bits[__builtin_ctz(t)]&I))t&=t-1;
            if(!t)k=n-fsize(I);
        }
        if(it%1000==999)cerr<<it+1<<" cases"<<endl;
        if(k*2<n)continue;
        tm=rng()%2?rng()%n:-1;
        int h=test();
        if(h<k){
            cout<<"FAIL "<<it<<" n="<<n<<" m="<<m<<" k="<<k<<" tm="<<tm<<" eta="<<h;
            for(auto [a,b]:E)cout<<" "<<a<<","<<b;
            cout<<endl;
            if(++bad==5)break;
        }
    }
}
