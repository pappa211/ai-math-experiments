from pathlib import Path
for variant in ('star','cluster','one'):
 p=Path('B/forest/plus.cpp').read_text()
 i=p.index('    // At incomplete')
 j=p.index('    return true;',i)
 check='''
    // Find every candidate set of purchases with no closable pair inside.
    Mask touched[10]={};
    for(int h=0;h<n;h++)for(int j=0;j<n;j++)
      if(h!=j)touched[h]|=edges[min(h,j)][max(h,j)];
    for(Mask Q=C;Q;Q=(Q-1)&C){
        bool ok=true;
        for(int h=0;h<q;h++)
          if(!(E[h]&~sh)&&cnt(E[h]&Q)>1){ok=false;break;}
        if(!ok)continue;
        if(MODE==1){
           ok=false;for(int h=0;h<n;h++)if(!(Q&~touched[h]))ok=true;
           if(!ok)continue;
        }
        if(MODE==2&&cnt(Q)>1)continue;
        Mask nn=0;for(Mask v=Q;v;v-=low(v))nn|=T[ix(v)];
        Mask key=Q;
        if(!af(left,A,&nn,1)){badRequest=key;return false;}
    }
'''.replace('MODE',str({'cluster':0,'star':1,'one':2}[variant]))
 p=p[:i]+check+p[j:]
 p=p[:p.index('for(int j=0;j<q;j++){',p.index('if(!v){'))]+'''printf("bad request %llu\\n",(unsigned long long)badRequest);
        '''+p[p.index('printf("COUNTER'):]
 p=p.replace(' int n,k,m',' Mask badRequest=0;\n int n,k,m')
 Path('scratch/'+variant+'.cpp').write_text(p)
 Path('scratch/'+variant+'.py').write_text(Path('B/forest/plus.py').read_text().replace('scratch/plus','scratch/'+variant))
