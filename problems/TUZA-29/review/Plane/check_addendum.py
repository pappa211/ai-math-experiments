from collections import Counter
from itertools import combinations, permutations

U = range(183)
D = {0,28,42,47,53,62,74,122,140,144,157,173,180,181}
assert len(D) == 14
assert {(a-b)%183 for a,b in permutations(D,2)} == set(range(1,183))
B = [{(i+d)%183 for d in D} for i in U]
C = {t:{(t-2)%183,(t-1)%183,t} for t in range(0,181,2)}
assert max(Counter(x for c in C.values() for x in c).values()) == 2
for t,c in C.items():
    assert {frozenset(c & B[i]) for i in range(t,t+3)} == set(map(frozenset, combinations(c,2)))
for u in U:
    assigned = {}
    def augment(t,seen):
        for i in range(t,t+3):
            if u in B[i] or i in seen:
                continue
            seen.add(i)
            if i not in assigned or augment(assigned[i], seen):
                assigned[i] = t
                return True
        return False
    for t in C:
        assert augment(t,set())
    assert len(assigned) == len(C) and set(assigned.values()) == set(C)
    assert all(u not in B[i] and len(C[t] & B[i]) == 2 for i,t in assigned.items())
print('182 distinct ordered differences, 91 connectors, 183 / 183 assignments passed')
