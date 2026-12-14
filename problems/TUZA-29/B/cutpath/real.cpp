// Include the diagnostic builder with a separate entry point.
#define main old_entry
#include "trees.cpp"
#undef main
int probes[6]={};
bool perm=true;
Z conflicts[64];int tested;
bool bigger(Z a,int need){
    if(need<=0)return true;
    if(count(a)<need)return false;
    if(++tested>100000)return true;
    int m=0,p=0;
    for(Z cur=a;cur;cur&=cur-1){
      int w=fst(cur);int t=count(conflicts[w]&a);
      if(t<3)return bigger(a&~conflicts[w],need-1);
      if(t>m)m=t,p=w;
    }
    return bigger(a&~conflicts[p],need-1)||bigger(a&~bit(p),need);
}
bool rankok(Tree &s,const vector<tri>& rows){
    if(rows.size()>=64)return false;
    Z seen[N*N]={};
    for(int i=0;i<int(rows.size());i++)for(int e:rows[i])seen[e]|=bit(i);
    for(int i=0;i<int(rows.size());i++){
        conflicts[i]=0;
        for(int e:rows[i])conflicts[i]|=seen[e];
    }
    tested=0;
    return !bigger(bit(rows.size())-1,s.k+1);
}
void recurse(Tree &s,int target,vector<tri> q,bool complete){
    if(int(q.size())<=target)return;
    effort=0;
    if(cover(q,target))return;
    ++probes[0];
    if(!complete){
       set<int> extra;
       for(auto t:q)for(int e:t)if(!s.X[e]&&!s.Y[e])extra.insert(e);
       for(int u:extra)for(int v:extra)if(u<v){
           int a=i1(u),b=i2(u),c=i1(v),d=i2(v);
           if(a==d)swap(c,d);if(b==c||b==d)swap(a,b);if(a==d)swap(c,d);
           if(a!=c)continue;
           int e=key(b,d);
           if((s.X[e]|s.Y[e])&&!s.center[e]){
               for(int f:{u,v}){
                  vector<tri> nn;
                  for(auto t:q)if(t[0]!=f&&t[1]!=f&&t[2]!=f)nn.push_back(t);
                  recurse(s,target,nn,false);
               }
               return;
           }
       }
       recurse(s,target,q,true);return;
    }
    ++probes[1];
    Tree t=s;
    for(auto z:q)for(int e:z){
       t.nbr[i1(e)]|=bit(i2(e));t.nbr[i2(e)]|=bit(i1(e));
    }
    vector<tri> all;
    for(int a=0;a<t.n;a++)for(int b=a+1;b<t.n;b++){
       if(!(t.nbr[a]&bit(b)))continue;
       if(t.forms4(a,b))return;
       for(Z r=t.nbr[a]&t.nbr[b];r;r&=r-1){
           int c=fst(r);
           if(c>b){
              int e=key(a,b),f=key(a,c),g=key(b,c);
              if(!s.blocked(e,f,g))return;
              all.push_back({e,f,g});
           }
       }
    }
    ++probes[2];
    if(!rankok(t,all))return;
    ++probes[3];
    if(probes[3]==1){
        printf("RANKGOOD >%d\n",target);s.print();printf("G ");
        for(auto tr:all)printf(" %d.%d.%d",i1(tr[0]),i2(tr[0]),i2(tr[1]));
        printf("\n");fflush(stdout);
    }
}
int main(int argc,char**argv){
    int K=atoi(argv[1]),T=atoi(argv[2]),pct=atoi(argv[3]);gen.seed(atoi(argv[4]));
    int cnt[6]={},maxraw=-1;
    for(int it=0;it<T;it++){
       Tree s;if(!s.add(0,1,2,3,1))return 22;
       int mode=gen()%4;
       for(;s.k<K;){
         bool done=false;
         for(int step=0;step<100&&!done;step++){
             int e;
             for(;;){
                e=s.S[gen()%s.S.size()];
                if(s.X[e]&&s.Y[e])continue;
                if(step<50&&mode<3&&!s.X[e])continue;
                if(step<35&&mode<2&&!(s.X[e]&bit(s.k-1)))continue;
                break;
             }
             int a=i1(e),p=i2(e);if(gen()%2)swap(a,p);
             int h=s.X[e]?2:1;
             int b=(step<85&&int(gen()%100)<pct)?gen()%s.n:s.n;
             int n=max(s.n,b+1);int q=(step<85&&int(gen()%100)<pct)?gen()%s.n:n;
             if(s.X[key(b,p)]||s.Y[key(b,p)]||s.X[key(q,b)]||s.Y[key(q,b)]||s.X[key(q,a)]||s.Y[key(q,a)]||s.X[key(a,b)]||s.Y[key(a,b)])continue;
             Tree t=s;
             if(t.add(a,b,p,q,h)&&t.valid()){s=t;done=true;}
         }
         if(!done)break;
       }
       if(s.k<K)continue;
       ++cnt[4];

       auto q=s.wants(false);
       if(int(q.size())>=K)recurse(s,K-1,q,false);
    }
    printf("K%d wanted%d actual%d tests%d pairs%d all%d rank%d\n",K,T,cnt[4],probes[0],probes[1],probes[2],probes[3]);
}
