"""Historical diagnostic only. No certified output."""
from four import *
test(lambda A,e,C: charge(A,e,C) or len(set(A[e[0]%4]) & set(A[e[1]%4]))>1)
