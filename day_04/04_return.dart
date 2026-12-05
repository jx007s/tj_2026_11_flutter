void fn_1() {
  print("fn_1 실행 1");
  return; //최초 리턴에서 함수 탈출
  print("fn_1 실행 2");
  return;
  print("fn_1 실행 3");
  return;
}

int fn_2() {
  print("fn_2 실행");
  return 100;
}

/* 리턴값은 없거나 1개만 가능
int, int fn_3() {
  print("fn_3 실행");
  return 100, 200;
} */

Map<String, int> fn_4() {
  print("fn_4 실행");
  return {"돈까스": 12000, "김치찌개": 7500};
}

int fn_5(int a, String b) {
  print("fn_5 실행 $a, $b");
  return 1234;
}

// 화살표함수
int fn_6(int a, String b) => 5678;
/* 위의 함수는 아래와 같은 형태
int fn_6(int a, String b) {
  
  return 1234;
}*/

/*
매개변수 a : int
매개변수 b : int Function(int, String)

고차함수 :  매개변수를 함수로 받거나 함수를 리턴값으로 반환(구조관점)
fn_7 : 매개변수를 함수로 받음(고차함수)
 */
void fn_7(String a, int Function(int, String) b) {
  print("fn_7 시작 $a");
  int c = b(777, "티라노"); //매개변수로 받은 함수 b 실행
  print("fn_7 끝 $a, $c");
}

// 리턴이 함수형인 고차함수
// 리턴함수형 : String Function(int) :::  매개변수 int, 리턴 String 인 함수
// 리턴값 : (aa) => "${aa} 하고 ${b}"
//       매개변수 int aa  , 리턴값 String - "${aa} 하고 ${b}"
String Function(int) fn_8(int b) {
  print("fn_8 실행 $b");
  return (aa) => "${aa} 하고 ${b}";
}

void main() {
  fn_1();
  int r1 = fn_2();
  print("r1 : $r1");
  Map<String, int> r2 = fn_4();
  print("r2 : $r2");

  print(fn_1.runtimeType); //함수의 자료형 확인
  print(fn_2.runtimeType);
  print(fn_4.runtimeType);

  // 함수정의를 변수로 대입
  var v1 = fn_1;
  var v2 = fn_2;
  var v4 = fn_4;
  v1();
  v2();
  v4();

  //자료형 : 함수형
  // 리턴형 Function(매개변수...) 변수명
  void Function() v11 = fn_1;
  v11();

  int Function(int, String) v55 = fn_5;
  int r5 = v55(111, "장수풍뎅이");
  print("r5 : $r5");

  //(int, String) => int n55;  에러발생
  v55 = fn_6;
  r5 = v55(222, "사슴벌레");
  print("r5 : $r5");

  // fn_5 : 콜백함수 - 매개변수로 전달되는 함수(역할관점)
  fn_7("고차함수고고1", fn_5);
  fn_7("고차함수고고2", fn_6);

  // (String, int)=>9012  : 익명함수(재사용불가 함수)
  //                        함수명이 없어서 재사용불가
  fn_7("고차함수고고3", (int, String) => 9012);
  fn_7("고차함수고고3", (int aa, String bb) => aa + 100);
  // 콜백함수의 매개변수 자료형 생략가능
  fn_7("고차함수고고3", (aa, bb) => aa * 2);

  fn_8(1357);

  String Function(int) v8;

  v8 = fn_8(2468); //리턴이 함수
  String tt = v8(8888);
  print("tt : $tt");
}
