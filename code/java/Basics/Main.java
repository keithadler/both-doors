import java.util.function.Function;

sealed interface Nat permits Zero, Succ {}
record Zero() implements Nat {}
record Succ(Nat pred) implements Nat {}

public class Main {
    static <A, B, C> Function<A, C> trans(Function<A, B> f, Function<B, C> g) {
        return a -> g.apply(f.apply(a));
    }
    static int toInt(Nat n) {
        return switch (n) {
            case Zero z -> 0;
            case Succ s -> 1 + toInt(s.pred());
        };
    }
    public static void main(String[] args) {
        Function<Integer, String> h = trans((Integer x) -> x + 1, (Integer y) -> "n=" + y);
        System.out.println(h.apply(41));
        System.out.println(toInt(new Succ(new Succ(new Zero()))));
    }
}
