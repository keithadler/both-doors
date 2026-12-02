def egcd(a, b):
    if b == 0:
        return a, 1, 0
    g, x, y = egcd(b, a % b)
    return g, y, x - (a // b) * y

print(egcd(97, 61))
n = 1000036000099
p = next(d for d in range(2, 2_000_000) if n % d == 0)
print(p, n // p)
