//param(매개변수) : int a, String b
//ret : 1234
int fn_1(int a, String b) {
  print("fn_1 실행 : param $a, $b , ret : 1234");
  return 1234;
}

void fn_2(int a, String b) {
  print("fn_2 실행 : param $a, $b , ret : X");
  return; // 없을경우 생략가능
}

int fn_3() {
  print("fn_3 실행 : param X , ret : 1234");
  return 5678;
}

void fn_4() {
  print("fn_4 실행 : param X , ret : X");
}

void main() {
  int rr = fn_1(10, "아빠상어");
  print("rr : $rr");
  fn_2(20, "엄마상어");
  rr = fn_3();
  print("rr : $rr");
  fn_4();

  // 호출시 매개변수의 갯수,위치, 타입 모두 일치해야 한다.
  //fn_1();
  //fn_1(10, "아빠상어","티라노");
  //fn_1(10, 20);
  fn_1(30, "할머니상어"); //리턴을 반드시 처리할 필요는 없음
  //rr = fn_4(); 리턴타입이 맞지않거나, 없는경우 에러발생
}
