var s1 = new PS(1, 2); var s2 = s1; s2.X = 10;
Console.WriteLine($"{s1.X} {s2.X}");
var c1 = new PC { X = 1, Y = 2 }; var c2 = c1; c2.X = 10;
Console.WriteLine($"{c1.X} {c2.X}");
Console.WriteLine(new PC { X = 1, Y = 2 } == new PC { X = 1, Y = 2 });
Console.WriteLine(new PR(1, 2) == new PR(1, 2));
var r1 = new PR(1, 2); var r2 = r1 with { X = 10 };
Console.WriteLine($"{r1} {r2}");
object o1 = 5, o2 = 5;
Console.WriteLine(o1 == o2);
Console.WriteLine(o1.Equals(o2));
struct PS { public int X, Y; public PS(int x, int y) { X = x; Y = y; } }
class PC { public int X, Y; }
record PR(int X, int Y);
