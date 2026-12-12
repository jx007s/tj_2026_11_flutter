Future<String> fn_2(String pp) async {
  print("$pp 시작");
  await Future.delayed(const Duration(seconds: 2));
  print("$pp 실행");
  return "$pp 종료";
}

void main() async {
  print("main 시작");
  Future<String> r1 = fn_2("아기상어"); // await 하지 않음(기다리지 않겠다 - 비동기 처리)
  final r2 = fn_2("엄마상어"); // await 하지 않음(기다리지 않겠다 - 비동기 처리)
  final r3 = fn_2("아빠상어"); // await 하지 않음(기다리지 않겠다 - 비동기 처리)
  // 리턴을 각각 받음
  print("main --- 2");
  // print(r1);
  // print(r2);
  // print(r3);

  // r1,r2,r3는 Future<String> 객체 : 결과값을 받을때까지 대기하여 처리
  // r1,r2,r3 가 모두 완료 될때까지 대기후 리스트형태로 리턴
  final arr = await Future.wait([r1, r2, r3]);
  // await 하였으므로 main에 async 필요
  print("arr[0] : ${arr[0]}");
  print("arr[1] : ${arr[1]}");
  print("arr[2] : ${arr[2]}");
}
