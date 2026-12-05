class DDD {
  int a = 1000;
  int _b = 2000;
  int _c = 3000;

  // setter
  void setB(int b) {
    _b = b;
  }

  //getter
  int getB() {
    return _b;
  }

  //getter 축약
  // int cc 로 멤버변수선언
  //  get 을 사용하여 getter 로 지정
  //  => _c를 호출
  int get cc => _c;

  // setter 축약
  // cc 함수형태로 선언
  // cc 메소드 호출 :  _c = 매개변수 pc
  set cc(int pc) => _c = pc;

  void meth_1() {
    print("DDD meth_1() $a , $_b, $_c");
  }

  void _meth_2() {
    print("DDD meth_2() $a , $_b");
  }
}
