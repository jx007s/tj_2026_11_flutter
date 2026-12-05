//1. 클래스의 정의
class AAA {
  //멤버변수 선언
  int a = 10;
  String b = "아기상어";
  bool c = true;
  List<int> arr = [11, 22, 33];

  //메소드(함수) 정의
  void meth_1() {
    print("AAA.meth_1 실행");
  }

  void meth_2() {
    print("AAA.meth_2 실행");
  }

  //print("클래스정의부에 직접적인 실행구문 불가");
}

void main() {
  //2. 인스턴스변수선언(지역변수, stack)
  AAA a1;
  AAA a2 = AAA();

  //print(a1);
  //3. 인스턴스생성(heap) 및 인스턴스변수에 대입
  a1 = AAA();

  print("a1 : $a1");

  //4. 인스턴스 멤버 호출
  print("a1.a : ${a1.a}");
  print("a1.b : ${a1.b}");
  print("a1.c : ${a1.c}");
  print("a1.arr : ${a1.arr}");

  a1.meth_1();
  a1.meth_2();
}
