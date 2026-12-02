Console.WriteLine(Nothing() is null);
static T Anything<T>() => throw new Exception();
static T Forever<T>() { while (true) { } }
static string Nothing() => null!;
