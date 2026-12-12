class Grand {
  String g1 = "할아버지g1", g2 = "할아버지g2";
  void meth_g1() {
    print("할아버지 meth_g1() ");
  }

  void meth_g2() {
    print("할아버지 meth_g2() ");
  }
}

class Par extends Grand {
  String a = "부모a", b = "부모b";
  final c = "부모c";
  void meth_1() {
    print("부모 meth_1 ${a}, ${b}, ${c}");
  }

  void meth_2() {
    print("부모 meth_2  ${a}, ${b}, ${c}");
  }
  // final void meth_3() {
  //   print("부모 meth_3");
  // }

  // 정의 순서가 멤버변수보다 빠르다
  final void Function() meth_4 = () {
    print("부모 meth_4");
    //print("부모 meth_4  ${a}, ${b}, ${c}");  에러 - 멤버변수를 아직 모름
  };

  //late : 지연초기화 - 상수 메소드의 정의를 지연시켜서한다
  late final void Function() meth_5 = () {
    print("부모 meth_5  ${a}, ${b}, ${c}");
  };

  // 할아버지 멤버 overriding, hiding
  String g1 = "부모g1";
  void meth_g1() {
    print("부모 meth_g1() ");
  }
}

class Child extends Par {
  String a = "자식a"; //hiding
  //int b = 5678;   부모와 다른 자료형으로 hiding 불가
  String d = "자식d";
  //int c = 1234;    부모와 다른 자료형으로 hiding 불가
  String c = "자식c"; // 부모 final 도 hiding 가능

  int meth_1() {
    //overriding - 부모 메소드를 재정의
    print("자식 meth_1 ${a}, ${b}, ${c}, ${d}");
    return 1357;
  }

  // overriding - 부모 final 메소드를 재정의
  final int Function() meth_4 = () {
    print("자식 meth_4");
    return 5678;
  };

  //String sa = super.a;  메소드 외부에서 super 사용불가

  void meth_cc() {
    // super : 부모접근자
    print("자식 meth_cc :  ${a}, ${b}, ${c}, ${d} , ${super.a}, ${super.c}----");
    super.meth_1();
    super.meth_4();
    print("${g1}, ${super.g1}");
    //print("${super.super.g1}");
    meth_g1();
    print("------");
    super.meth_g1();
    //super.super.meth_g1();
    print("자식 meth_cc 끝------------");
  }
}

//클래스의 상수화
final class Par2 {}

//상수 클래스를 일반 클래스로 상속 불가
//class Child2 extends Par2 {}

//상수 클래스를 상수 클래스로 상속 가능
final class Child22 extends Par2 {}

void main() {
  Par pp = Par();
  pp.a = "pp_a";
  pp.b = "pp_b";
  //pp.c = "pp_c";  상수화:대입불가
  print("pp :  ${pp.a}, ${pp.b}, ${pp.c}");
  pp.meth_1();
  pp.meth_2();
  pp.meth_4();
  pp.meth_5();
  Child cc = Child();
  print("cc :  ${cc.a}, ${cc.b}, ${cc.c}, ${cc.d}");
  //print("cc :  ${cc.super.a}");  클래스정의부가 아닌 곳에서 super 불가
  cc.meth_1();
  cc.meth_2();
  cc.meth_4();
  cc.meth_5();
  print("cc :  ${cc.g1}, ${cc.g2}");
  cc.meth_g1();
  cc.meth_g2();
  cc.meth_cc();
}
