void main() {
  try {
    print("try --- 1");
    List<int> arr = [11, 22, 33];

    int a = 3 % 1; // 에러발생 --> catch 구간으로 이동

    // 이하구문은 실행하지 않음
    print("a : $a");
    print("try --- 2");
    print("arr[1] : ${arr[1]}");
    print("try --- 3");
    print("arr[3] : ${arr[3]}"); //에러발생
    print("try --- 4");
  } catch (e) {
    print("catch : ${e}"); // e : 에러타입
  }

  print("종료 ------");
}
/* 
1 -> 20  3,6,9 게임 출력하세요 
for, try~catch 만 사용하세요
(if, switch 사용금지)

1 
2 
짝 
4 
5 
짝 
7 
8 
짝 
10 
11 
12 
짝 
14 
15 
짝 
17 
18 
짝 
20


*/