class Stud {
  //이름, 과목성적,총점,평균
  //멤버변수는 null 을 허용하지 않음
  String pname = "";
  List<int> jum = [];
  int tot = 0, avg = 0;

  void input(String pname, int kor, int eng, int mat) {
    this.pname = pname;
    jum = [kor, eng, mat];

    calc();
  }

  void calc() {
    tot = 0;
    for (var j in jum) {
      tot += j;
    }
    avg = tot ~/ jum.length;
  }

  void ppp() {
    String ttt = "$pname\t$jum\t$tot\t$avg";
    print(ttt);
  }
}

void main() {
  //Stud st1 = Stud();
  //st1.pname = "차은우";
  //st1.jum = [89, 78, 67];
  //st1.input("배은우", 67, 65, 69);
  //st1.ppp();

  //5개의 Stud를 가지고 있는 List 생성
  List<Stud> studs = List.generate(5, (i) => Stud());
  studs[0].input("배은우", 67, 65, 69);
  studs[1].input("자전은우", 97, 95, 99);
  studs[2].input("차은우", 77, 75, 79);
  studs[3].input("뱅기은우", 57, 55, 59);
  studs[4].input("기차은우", 87, 85, 89);
  for (var st in studs) {
    st.ppp();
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
