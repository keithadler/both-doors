using System.Linq.Expressions;
Func<int, int> addOne = x => x + 1;
Console.WriteLine(addOne(41));
Func<int, Func<int, int>> scale = k => x => k * x;
var triple = scale(3);
Console.WriteLine(triple(14));

int[] xs = { 1, 2, 3, 4, 5, 6 };
Console.WriteLine(string.Join(", ", xs.Where(x => x % 2 == 0).Select(x => x * 10)));
Console.WriteLine(xs.Where(x => x % 2 == 0).Select(x => x * 10).Aggregate(0, (a, b) => a + b));

var pairs = from x in new[] { 1, 2, 3 }
            from y in new[] { 1, 2, 3 }
            where x < y
            select (x, y);
Console.WriteLine(string.Join(" ", pairs));

// deferred execution: the query is a description, run when enumerated
var list = new List<int> { 1, 2, 3 };
var q = list.Where(x => x > 1);
list.Add(10);
Console.WriteLine(string.Join(", ", q));

// a captured variable is shared, not copied
int k = 2;
Func<int, int> times = x => k * x;
k = 100;
Console.WriteLine(times(5));

// code as data
Expression<Func<int, int>> e = x => x + 1;
Console.WriteLine(e.Body);
Console.WriteLine(e.Body.NodeType);
