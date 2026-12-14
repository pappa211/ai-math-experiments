"""CEGAR variant checking direct exchanges on subfamilies."""
from itertools import combinations
import sys, subprocess, json, random, time
from pathlib import Path
import synth
from synth import Instance,bitids

def run(obj,maxsteps,depth):
    for i in range(maxsteps):
        z=synth.solve(obj.cnf,obj.mx)
        if z is None:return 'unsat',i
        G=obj.own|(z&((1<<len(obj.es))-1))
        if obj.add_retention(z,limit=600):continue
        H=G&~obj.own
        active=[t for t in obj.tr+obj.k4 if t&~G==0 and t not in obj.B]
        conflicts=set()
        def gen(start,k,h,used):
            if k<=0 and h<=0:
                conflicts.add(used&H)
                return
            for j in range(start,len(Q)):
                q=Q[j]
                if q&used:continue
                gen(j+1,k-1,h-(q.bit_count()==6),used|q)
        for d in range(1,depth+1):
            for R in combinations(obj.B,d):
                S=H|sum(R)
                Q=[t for t in active if not t&~S]
                if len(Q)<d:continue
                gen(0,d+1,0,0)
                if any(t.bit_count()==6 for t in Q):
                    gen(0,d,1+sum(t.bit_count()==6 for t in R),0)
            if len(conflicts)>20:break
        if conflicts:
            for c in conflicts:
                if c:obj.cnf.append([-1-i for i in bitids(c)])
                else:return 'permanent',i
        else:
            result={'P':obj.P,'edges':[obj.es[e] for e in bitids(G)],'n':obj.n,'i':i,'depth':depth}
            bad=obj.improvements(G)
            print('HIT',json.dumps(result), 'actual_improved',bool(bad),flush=True)
            return 'hit',i
    return 'limit',maxsteps

if __name__=='__main__':
    synth.cadical=str(Path(subprocess.check_output(['lean','--print-prefix'],text=True).strip())/'bin/cadical')
    n,t,b,seed,runs,steps,depth=map(int,sys.argv[1:])
    rng=random.Random(seed)
    start=time.monotonic()
    for i in range(runs):
        P=synth.skeleton(n,t,b,rng)
        ins=Instance(n,P)
        status,loops=run(ins,steps,depth)
        print(i,status,loops,len(ins.cnf),round(time.monotonic()-start,2),flush=True)
        if status=='hit':break
