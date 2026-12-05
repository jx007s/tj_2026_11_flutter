class Rec {
  int width = 0, height = 0, border = 0, area = 0;

  void input(int width, int height) {
    this.width = width;
    this.height = height;
    calc();
  }

  void calc() {
    border = (width + height) * 2;
    area = width * height;
  }

  void ppp() {
    String ttt = "$width\t$height\t$border\t$area";
    print(ttt);
  }
}

void main() {
  List<Rec> recs = List.generate(5, (i) => Rec());
  recs[0].input(5, 6);
  recs[1].input(10, 10);
  recs[2].input(20, 10);
  recs[3].input(9, 8);
  recs[4].input(7, 7);
  for (var rr in recs) {
    rr.ppp();
  }
}

/*
07_rectangle.dart
직사각형 클래스를 정의하고 객체 생성후 출력하세요

멤버변수 : 가로,세로, 둘레, 넓이

둘레 : (가로 + 세로) * 2
넓이 : 가로 * 세로


직사각형 5 개 출력

*/
