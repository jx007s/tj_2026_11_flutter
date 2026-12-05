//1. 클래스의 정의
class AAA {
  //멤버변수 선언
  int a = 10;
  String b = "아기상어";
  bool c = true;
  List<int> arr = [11, 22, 33];

  //메소드(함수) 정의
  void meth_1() {
    print("AAA.meth_1 실행 $a, $b, $c, $arr");
  }

  void meth_2(int m, String b) {
    print("AAA.meth_2 실행");
    a *= 10;

    //멤버변수b = 매개변수b

    // 멤버변수, 매개변수 중첩가능
    // 우선순위 : 매개변수 > 멤버변수
    // this 멤버 접근자
    this.b = b;
    arr[2] -= m;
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

  a1.a = 20;
  a2.b = "엄마상어";
  a1.arr[1] = 2345;

  //4. 인스턴스 멤버 호출
  print("a1.a : ${a1.a}");
  print("a1.b : ${a1.b}");
  print("a1.c : ${a1.c}");
  print("a1.arr : ${a1.arr}");

  a1.meth_1();
  a1.meth_2(8, "정우성");
  a1.meth_1();

  print("a2-----------------");
  print("a2.a : ${a2.a}");
  print("a2.b : ${a2.b}");
  print("a2.c : ${a2.c}");
  print("a2.arr : ${a2.arr}");
  a2.meth_1();
  a2.meth_2(5, "정남성");
  a2.meth_1();
}
