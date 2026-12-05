class Par {
  String a = "부모a";
  int b = 10000;

  void meth_1() {
    print("부모 meth_1()");
  }

  void meth_2() {
    print("부모 meth_2()");
  }
}

class Uncle {}

/*
class 자식클래스 extends 부모클래스{
  ...
}

*/
// 다중 상속 불가
class Child1 extends Par {
  //, Uncle{
  String c = "자식1c";

  void meth_3() {
    print("자식1 meth_3()");
  }
}

class Child2 extends Par {
  String d = "자식2d";

  void meth_4() {
    print("자식2 meth_4()");
  }
}

void main() {
  Par pp = Par();
  print("pp : ${pp.a} , ${pp.b}");
  //print("pp : ${pp.a} , ${pp.b} , ${pp.c}"); 부모객체로 자식클래스 접근 불가
  pp.meth_1();
  pp.meth_2();
  //pp.meth_3();

  Child1 cc1 = Child1();
  print("cc1 : ${cc1.a} , ${cc1.b} , ${cc1.c}");
  //print("cc1 : ${cc1.d}");  형제 클래스 접근 불가
  cc1.meth_1();
  cc1.meth_2();
  cc1.meth_3();
  //cc1.meth_4();

  Child2 cc2 = Child2();
  print("cc2 : ${cc2.a} , ${cc2.b} , ${cc2.d}");
  //print("cc2 : ${cc2.c}");
  cc2.meth_1();
  cc2.meth_2();
  //cc2.meth_3();
  cc2.meth_4();
}
