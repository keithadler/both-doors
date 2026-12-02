import java.util.*; import java.util.stream.*;
public class Q { public static void main(String[] a) {
  System.out.println(Stream.of(1,2,3,4,5,6).filter(x -> x % 2 == 0).map(x -> x * 10).collect(Collectors.toList()));
  System.out.println(Stream.of(1,2,3,4,5,6).filter(x -> x % 2 == 0).map(x -> x * 10).reduce(0, Integer::sum));
}}
