int fn_1() {
  print("일반 fn_1()");
  return 10;
}

// 리턴 : Future<int>  미래(시간지정) 에 int 리턴
// async : 비동기 함수임을 명시
// await 가 존재할 경우 비동기 함수임을 알려줌
Future<int> fn_2() async {
  // await 종료될때가지 대기
  //   Future.delayed(const Duration(seconds: 2)); 실행 마칠때까지 대기
  //  const Duration(seconds: 2) 시간 단위 : 2초
  //  Future.delayed(시간단위) : 시간단위만큼 기다리는 함수
  //   2초 기다리는 함수
  //  2초 기다린 후에 다음내용 실행
  await Future.delayed(const Duration(seconds: 2));
  return 20;
}

void main() async {
  print("main ---- 1");
  int r = fn_1();
  print("r : $r");
  print("main ---- 2");
  r = await fn_2(); // fn_2() : async 함수 이므로 리턴을 받기위해서는 await필요
  print("r : $r"); //2초 뒤에 실행
  print("main ---- 3");
  r = await fn_2(); // fn_2() : async 함수 이므로 리턴을 받기위해서는 await필요
  print("r : $r"); //2초 뒤에 실행
  print("main ---- 4");
  r = await fn_2(); // fn_2() : async 함수 이므로 리턴을 받기위해서는 await필요
  print("r : $r"); //2초 뒤에 실행
  print("main ---- 5");
}
