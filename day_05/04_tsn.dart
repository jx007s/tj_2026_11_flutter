void main() {
  for (var i = 1; i <= 20; i++) {
    int one = i % 10;
    int three = one % 3;
    try {
      int a = 1234 ~/ three;
      //print("${i} ${one} ${three}");
      print(i);
    } catch (e) {
      try {
        int b = 4567 ~/ one;
        print("짝");
      } catch (e) {
        print(i);
      }
    }
  }
}
