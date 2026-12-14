"""Counterexample-guided exact synthesis on a fixed legal block family.
No solver failure establishes a mathematical claim here.
"""
from itertools import combinations,product
from collections import defaultdict,Counter
from functools import lru_cache
from pathlib import Path
import random,sys,subprocess,json,time

def bitids(m):
    while m:
        e=m&-m
        yield e.bit_length()-1
        m^=e

def solve(cnf,sz):
    data="p cnf %d %d\n"%(sz,len(cnf))+"".join(" ".join(map(str,row))+" 0\n" for row in cnf)
    p=subprocess.run([cadical,"-q"],input=data,text=True,capture_output=True)
    if p.returncode==20: return None
    if p.returncode!=10:raise RuntimeError((p.returncode,p.stderr,p.stdout[:150]))
    return sum(1<<(int(x)-1) for line in p.stdout.splitlines() if line.startswith('v ') for x in line.split()[1:] if int(x)>0)

class Instance:
    def __init__(self,n,P):
        self.n=n
        self.P=P
        self.es=es=list(combinations(range(n),2))
        self.ed=ed={e:1<<i for i,e in enumerate(es)}
        def block(T):return sum(ed[e] for e in combinations(T,2))
        self.B=B=[block(T) for T in P]
        self.own=own=sum(B)
        self.tr=tr=[block(T) for T in combinations(range(n),3)]
        self.k4=k4=[block(T) for T in combinations(range(n),4)]
        self.external=ext=[t for t in tr if all(t&~b for b in B)]
        self.m=m=len(P)
        self.b=b=sum(len(T)==4 for T in P)
        self.tt=m-b
        tmask=sum(t for t in B if t.bit_count()==3)
        self.cnf=cnf=[]
        self.mx=len(es)
        self.events=[]
        # Never retain triangles away from every ordinary 3-block.
        # For others a fresh variable encodes the two necessary unknown edges.
        for t in ext:
            q=list(i+1 for i in bitids(t&~own))
            if not t&tmask:
                cnf.append([-i for i in q])
                continue
            if len(q)==2:
                self.mx+=1
                for i in q:cnf.append([-self.mx,i])
                cnf.append([self.mx]+[-i for i in q])
                q=[self.mx]
            assert len(q)<=1
            self.events.append((t&own,q[0] if q else 0))
        # For each physically private tip pair at distinct sides forbid
        # simultaneous availability as soon as the clean two pages augment.
        for T,mask in zip(P,B):
            if len(T)!=3:continue
            pages=[t for t in ext if t&mask and not t&tmask&~mask]
            for a,c in combinations(pages,2):
                if a&c:continue
                if self.compatible(a|c,mask):
                    cnf.append([-1-i for i in bitids((a|c)&~own)])
            if b==0:
                # Promotion to K4 cannot be allowed if it meets no other block.
                for h in k4:
                    if h&mask==mask and not h&own&~mask:
                        cnf.append([-1-i for i in bitids(h&~own)])
        self.known=set()
        self.add_retention(limit=1600)
    def compatible(self,sel,ignored):
        for b in self.B:
            if b&ignored:continue
            if not b&sel:continue
            if not any((t&b)==t and not (t&sel) for t in self.tr):return False
        return True
    def clauses(self,R):
        c=[]
        for known,x in self.events:
            if not known&~R:
                if not x:return None
                c.append(x)
        return tuple(sorted(set(c)))
    def add_retention(self,concrete=0,limit=999999999):
        groups=[[(1<<i,1) for i in bitids(b)]+[(b^(1<<i),2) for i in bitids(b)]+[(0,0)] if b.bit_count()==3 else [(b^(1<<i)^(1<<j),0) for i,j in combinations(bitids(b),2) if len(set(self.es[i]+self.es[j]))==4] for b in self.B]
        count=0
        def dfs(k,need,R):
            nonlocal count
            if count>=limit:return
            if k==len(groups):
                if need:return
                c=self.clauses(R)
                if c is None or c in self.known or any(concrete>>(i-1)&1 for i in c):return
                self.known.add(c)
                self.cnf.append(c)
                count+=1
                return
            for m,t in groups[k]:
                if t<=need and need-t<=2*(len(groups)-k-1):
                    dfs(k+1,need-t,R|m)
        dfs(0,self.tt,0)
        return count
    def improvements(self,G,limit=50):
        """Collect support-minimal alternate block families improving m or b."""
        known=self.own
        imp=[]
        active=[q for q in self.tr+self.k4 if q&~G==0]
        tlist=[q for q in active if q.bit_count()==3]
        def check(m):
            h=m&~known
            if any(x&~h==0 for x in imp):return
            imp[:]=[x for x in imp if h&~x]
            imp.append(h)
        # A single new K4 and/or small local changes are enough on most models.
        for h in active:
            touched=[q for q in self.B if h&q]
            if len(touched)==1 and touched[0].bit_count()==3 and h.bit_count()==6:check(h)
        if len(imp)>=8:return imp
        @lru_cache(None)
        def search(U,need,b):
            if need<=0 and b<=0:return 0
            if U.bit_count()<3*need+3*max(b,0) or not U:return None
            a=[x for x in active if x&~U==0]
            if not a:return None
            freq=Counter(i for q in a for i in bitids(q))
            e=1<<min(freq,key=freq.get)
            for q in a:
                if e&q:
                    r=search(U^q,need-1,b-(q.bit_count()==6))
                    if r is not None:return q|r
            return search(U^e,need,b)
        # First test cardinality using triangles only, then tie-breaking fours.
        for b,m in [(0,self.m+1),(self.b+1,self.m)]:
            q=search(G,m,b)
            if q is not None:
                check(q)
                break
        search.cache_clear()
        return imp
    def run(self,steps):
        for i in range(steps):
            z=solve(self.cnf,self.mx)
            if z is None:return 'unsat',i
            G=self.own|(z&((1<<len(self.es))-1))
            # Try many independent augmentations by deleting one of the offending edges.
            bad=self.improvements(G)
            if bad:
                if len(bad)==1:
                    for e in list(bitids(bad[0]))[:10]:
                        bad.extend(self.improvements(G^(1<<e)))
                for q in set(bad):
                    self.cnf.append([-1-e for e in bitids(q)])
                continue
            if self.add_retention(z,limit=500):continue
            result={'P':self.P,'edges':[self.es[e] for e in bitids(G)],'n':self.n,'i':i}
            print('HIT',json.dumps(result),flush=True)
            return 'hit',i
        return 'limit',steps

def skeleton(n,t,b,rng):
    for _ in range(300):
        P=[]
        used=set()
        for size in [4]*b+[3]*t:
            a=[T for T in combinations(range(n),size) if all(e not in used for e in combinations(T,2))]
            if not a:break
            T=rng.choice(a)
            used.update(combinations(T,2))
            P.append(T)
        if len(P)==b+t:return P
    raise RuntimeError('dependencies')

if __name__=='__main__':
    cadical=str(Path(subprocess.check_output(['lean','--print-prefix'],text=True).strip())/'bin/cadical')
    n,t,b,seed,runs,steps=map(int,sys.argv[1:])
    rng=random.Random(seed)
    done=Counter()
    start=time.monotonic()
    for i in range(runs):
        P=skeleton(n,t,b,rng)
        ins=Instance(n,P)
        status,loops=ins.run(steps)
        done[status]+=1
        print(i,status,loops,len(ins.cnf),round(time.monotonic()-start,2),flush=True)
        if status=='hit':break
    print(dict(done))
