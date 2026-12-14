from short import *
a='012 015 016 023 024 035 036 045 046 056 123 124 126 134 135 145 146 235 236 245 256 345 346 456'.split()
if __name__=='__main__':
 z=Relax(nx.complete_graph(7),False)
 def name(x):return ''.join(map(str,sorted(set(sum(z.show(x),())))))
 z.V=sum(1<<i for i,t in enumerate(z.T) if name(t) in a)
 z.t=z.tau(z.V)
 print(z.t,all(z.tau(z.V^b)==z.t-1 for b in bits(z.V)))
 C=z.mincovers()
 print(len(C))
 print(short(z,True))
 counts=Counter()
 for c in C:
    z.mincovers=lambda:[c]
    r=short(z)
    counts[bool(r),bool(test(z))]+=1
 print(counts)
