class Par {
  String a = "부모a", b = "부모b";

  void meth_1() {
    print("부모 meth_1 ${a}, ${b}");
  }

  void meth_2() {
    print("부모 meth_2  ${a}, ${b}");
  }
}

class Child extends Par {
  String a = "자식a", c = "자식c";

  void meth_1() {
    print("자식 meth_1 ${a}, ${b}, ${c}");
  }

  void meth_3() {
    print("자식 meth_3 ${a}, ${b}, ${c}");
  }
}

void main() {
  Par pp = Par();
  Par pc = Child();
  //Child cp = Par();
  Child cc = Child();

  print("pp : ${pp.a}, ${pp.b}");
  //print("pp : ${pp.c}");
  pp.meth_1();
  pp.meth_2();
  //pp.meth_3();
  print("pc : ${pc.a}, ${pc.b}");
  //print("pc : ${pc.c}");
  pc.meth_1();
  pc.meth_2();
  //pc.meth_3();

  cc.a = "cc_a";
  cc.b = "cc_b";
  cc.c = "cc_c";
  print("cc : ${cc.a}, ${cc.b}");
  print("cc : ${cc.c}");
  cc.meth_1();
  cc.meth_2();
  cc.meth_3();

  Par pcc = cc;
  print("pcc : ${pcc.a}, ${pcc.b}");
  //print("pcc : ${pcc.c}");
  pcc.meth_1();
  pcc.meth_2();
  //pcc.meth_3();

  Child cpcc = pcc as Child; // 강제 형변환
  print("cpcc : ${cpcc.a}, ${cpcc.b}");
  print("cpcc : ${cpcc.c}");
  cpcc.meth_1();
  cpcc.meth_2();
  cpcc.meth_3();

  //Child cpp = pp as Child;  에러발생

  // 형변환 가능확인
  print("cc is Child ${cc is Child}");
  print("pp is Child ${pp is Child}");
}
