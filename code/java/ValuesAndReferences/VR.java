import java.util.*;
record Point(int x, int y) {}
public class VR {
    public static void main(String[] a) {
        Integer i = 127, j = 127, m = 128, n = 128;
        System.out.println(i == j);
        System.out.println(m == n);
        System.out.println(m.equals(n));
        System.out.println(new Point(1, 2).equals(new Point(1, 2)));
        System.out.println(new Point(1, 2) == new Point(1, 2));
        int[] xs = {1, 2, 3}; int[] ys = xs; ys[0] = 99;
        System.out.println(xs[0]);
    }
}
