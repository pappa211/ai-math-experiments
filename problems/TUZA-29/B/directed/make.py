src=open('B/forest/label.cpp').read()
A=src.index(' bool af(')
B=src.index(' void dfs(',A)
src=src[:A]+r'''
 Mask co[64];
 int allow=0;
 bool af(Mask left,Mask A,Mask U,Mask V){
    ++calls; if(!left)return true;
    Mask choice=0;
    int best=1000;
    for(Mask cs=left;cs;cs-=low(cs)){
        Mask t=T[ix(cs)]&A;
        int f=cnt(t);
        if(!f)return false;
        if(f<best){best=f;choice=low(cs);}
    }
    Mask z=T[ix(choice)]&A;
    for(Mask i=z;i;i-=low(i)){
      Mask legs=E[ix(i)]^choice;
      for(Mask l=legs&~(C|U);l;l-=low(l)){
        Mask u=low(l),v=u^legs;
        if(v&V)continue;
        int x=ix(choice),y=ix(u),r=ix(v);
        Mask a=co[x],b=co[y],c=co[r],s=a|b|c;
        if(!allow&&(a==b||b==c||c==a))continue;
        for(Mask j=s;j;j-=low(j))co[ix(j)]=s;
        bool res=af(left^choice,A^low(i),U|u,V|v);
        for(Mask j=a;j;j-=low(j))co[ix(j)]=a;
        for(Mask j=b;j;j-=low(j))co[ix(j)]=b;
        for(Mask j=c;j;j-=low(j))co[ix(j)]=c;
        if(res)return true;
      }
    }
    return false;
 }
 bool assign(Mask left,Mask A,Mask B){
    for(int i=0;i<m;i++)co[i]=Mask(1)<<i;
    return af(left,A,0,0);
 }
''' + src[B:]
src=src.replace('Search s(atoi(argv[1]),atoi(argv[2]));','Search s(atoi(argv[1]),atoi(argv[2]));s.allow=getenv("CYCLES")!=nullptr;')
open('B/directed/dir.cpp','w').write(src)
open('B/directed/run.py','w').write(open('B/forest/label.py').read().replace('scratch/label','scratch/directed'))
