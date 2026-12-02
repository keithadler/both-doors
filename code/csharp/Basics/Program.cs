using System;
class P {
  static Func<A, C> Trans<A, B, C>(Func<A, B> f, Func<B, C> g) => a => g(f(a));
  static (B, A) Swap<A, B>((A, B) p) => (p.Item2, p.Item1);
  static B Anything<A, B>(A a) => throw new Exception();
  static B Anything2<A, B>(A a) => default!;
  static B Anything3<A, B>(A a) { while (true) {} }
  static void Main() {
    Console.WriteLine(Trans<int,int,string>(x => x + 1, x => x.ToString())(1));
    Console.WriteLine(Swap((1, "a")));
    int[] a = new int[3];
    try { int x = a[5]; Console.WriteLine(x); } catch (IndexOutOfRangeException) { Console.WriteLine("runtime failure OK"); }
  }
}
