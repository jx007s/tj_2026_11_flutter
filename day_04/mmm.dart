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

  void meth_1() {
    print("DDD meth_1() $a , $_b");
  }

  void _meth_2() {
    print("DDD meth_2() $a , $_b");
  }
}
