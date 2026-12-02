import sys, time
from math import log, prod, exp
# Russell
def R(s): return not s(s)
try:
    R(R); print("Russell: returned?!")
except RecursionError: print("Russell: RecursionError OK")
zero=frozenset(); one=frozenset({zero}); two=frozenset({zero,one}); three=frozenset({zero,one,two})
print("one in three:", one in three)
def primes_up_to(x):
    return [n for n in range(2, x + 1) if all(n % d for d in range(2, int(n**0.5) + 1))]
t=time.time()
for x in (100, 10_000, 1_000_000):
    print(x, len(primes_up_to(x)), round(x / log(x)))
print("primes time", round(time.time()-t,1))
def zeta(s, terms=1_000_000): return sum(1 / n**s for n in range(1, terms + 1))
print("zeta(2)", zeta(2), "pi^2/6", 3.141592653589793**2/6)
print("euler", prod(1 / (1 - p**-2) for p in primes_up_to(100_000)))
def sigma(n): return sum(d for d in range(1, n + 1) if n % d == 0)
def H(n):     return sum(1 / k for k in range(1, n + 1))
t=time.time()
print("lagarias", all(sigma(n) <= H(n) + exp(H(n)) * log(H(n)) for n in range(1, 3000)), round(time.time()-t,1))
# typed trans
from typing import Callable, TypeVar
A=TypeVar('A');B=TypeVar('B');C=TypeVar('C')
def trans(f: Callable[[A], B], g: Callable[[B], C]) -> Callable[[A], C]:
    return lambda a: g(f(a))
print("trans", trans(lambda x:x+1, str)(1))
