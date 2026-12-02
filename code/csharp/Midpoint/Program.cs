// The midpoint as most people first write it.
static int MidNaive(int lo, int hi) => (lo + hi) / 2;
static int MidSafe(int lo, int hi) => lo + (hi - lo) / 2;

// A typical test suite: small inputs. Every test passes.
var cases = new (int lo, int hi)[] { (0, 0), (0, 1), (0, 10), (3, 7), (100, 1000), (0, 1_000_000) };
foreach (var (lo, hi) in cases)
{
    int m = MidNaive(lo, hi);
    Console.WriteLine($"MidNaive({lo}, {hi}) = {m}  {(lo <= m && m <= hi ? "pass" : "FAIL")}");
}

// One input the tests never tried: two indices into an array of 2 billion elements.
int a = 1_500_000_000, b = 2_000_000_000;
Console.WriteLine($"MidNaive({a}, {b}) = {MidNaive(a, b)}");
Console.WriteLine($"MidSafe({a}, {b})  = {MidSafe(a, b)}");
