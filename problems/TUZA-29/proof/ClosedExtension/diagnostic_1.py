"""Historical diagnostic only. No certified output."""
from four import *
test(lambda A,e,C: not survive(A,e,C) or any(len(A[u%4])>=2 and ((u%4)^C) in A[u%4] for u in e))
