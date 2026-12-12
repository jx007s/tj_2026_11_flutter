class Par {
  String a = "부모a", b = "부모b";

  void meth_1() {
    print("부모 meth_1 ${a}, ${b}");
  }

  void meth_2() {
    print("부모 meth_2  ${a}, ${b}");
  }
}

class Child extends Par {
  String a = "자식a", c = "자식c";

  void meth_1() {
    print("자식 meth_1 ${a}, ${b}, ${c}");
  }

  void meth_3() {
    print("자식 meth_3 ${a}, ${b}, ${c}");
  }
}

void main() {}
