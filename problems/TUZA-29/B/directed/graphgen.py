s=open('B/forest/starrandom.cpp').read()
s=s[:s.index('bool can(')]+r'''
U co[64];
bool can(U left,W opts,U C,U us,U vs){
    ++attempts;if(!left)return true;
    int f=999,lab=-1;
    for(U y=left;y;y&=y-1){
        int e=first(y),v=count(star[e]&opts);
        if(v<f)f=v,lab=e;
        if(!f)return false;
    }
    for(W x=star[lab]&opts;x;x&=x-1){
        U legs=side[first(x)]^(U(1)<<lab);
        for(U l=legs&~(us|C);l;l&=l-1){
            U u=l&-l,v=legs^u;
            if(v&vs)continue;
            U a=co[lab],b=co[first(u)],d=co[first(v)],s=a|b|d;
            if(a==b||a==d||b==d)continue;
            for(U j=s;j;j&=j-1)co[first(j)]=s;
            bool ok=can(left^(U(1)<<lab),opts^(x&-x),C,us|u,vs|v);
            for(U j=a;j;j&=j-1)co[first(j)]=a;
            for(U j=b;j;j&=j-1)co[first(j)]=b;
            for(U j=d;j;j&=j-1)co[first(j)]=d;
            if(ok)return true;
        }
    }
    return false;
}
bool place(U C,U,U){
    for(int j=0;j<r;j++)co[j]=U(1)<<j;
    return can(C,act,C,0,0);
}
''' +s[s.index('void inspect('):]
s=s[:s.index('            W a=0;unsigned chance')]+r'''
            W a=0;unsigned chance=35+gen()%65;
            U pairs=0;
            for(int j=0;j<r;j++)if(gen()%100<chance)pairs|=U(1)<<j;
            for(int j=0;j<m;j++)if(!(side[j]&~pairs))a|=W(1)<<j;
''' +s[s.index('            if(a)verify(a);'):]
open('B/directed/graph.cpp','w').write(s)
