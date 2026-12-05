import 'mmm.dart';

class AAA {
  String a = "아기상어";
  int b = 10;

  void ppp() {
    print("$a , $b");
  }

  AAA() {
    print("AAA 기본생성자");
  }

  /* 오버로딩 불가
  AAA(int a) {
    print("AAA 기본생성자");
  }*/
}

class BBB {
  String a = "아기상어";
  int b = 10;

  void ppp() {
    print("$a , $b");
  }

  // 생성자 : 인스턴스 생성시 자동실행 - 최초1회만 실행한다.
  BBB(String a, int b) {
    this.a = a;
    this.b = b;
    print("BBB 생성자");
  }
}

class CCC {
  final a; // 초기화 안함
  int b = 10;

  void ppp() {
    print("$a , $b");
  }

  // 생성자 : 인스턴스 생성시 자동실행 - 최초1회만 실행한다.
  // 초기화 하지 않은 멤버변수를 매개변수에서 지정하여 초기화
  // this.a : 매개변수로 자동으로 멤버변수 대입
  CCC(this.a, int b) {
    this.b = b;
    print("CCC 생성자");
  }
}

class EEE {
  int a = 1000;
  int _b = 2000;

  void meth_1() {
    print("EEE meth_1() $a , $_b");
  }

  void _meth_2() {
    print("EEE meth_2() $a , $_b");
  }
}

void main() {
  AAA a1 = AAA();
  AAA a2 = AAA();
  a1.ppp();
  a2.ppp();
  BBB b1 = BBB("파이리", 11);
  b1.ppp();

  DDD d1 = DDD();
  print(d1.a);
  //print(d1._b);  private 접근불가
  d1.setB(2345);
  print(d1.getB());
  d1.cc = 5678; //  d1.cc(5678)
  print(d1.cc); //  d1.cc()
  d1.meth_1();
  //d1._meth_2();  private 접근불가

  EEE e1 = EEE();
  print(e1.a);
  print(e1._b); //private 이어도 같은 파일에서 정의시 접근가능
  e1.meth_1();
  e1._meth_2(); //private 이어도 같은 파일에서 정의시 접근가능
}
