import 'package:flutter/material.dart';

// 어떤 클래스를 생성하여 실행할지
//      클래스 extends Widget
// main --> runApp(매개변수)
//                 ABCD()
//                 Widget인스턴스  ---> build() 실행
//                                      Widget(ABCD)에 정의된 메소드
//                                        ---> 리턴값 : Widget 으로 화면처리
//                                                     MaterialApp();
void main() {
  //runApp(); 실행하지 않으면 App 화면 구동이 없음

  print("main 실행");
  runApp(
    MaterialApp(
      title: "Material제목이지",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Scaffold(
        appBar: AppBar(title: Text('제목이지')),
        body: Center(child: Text("내용이지")),
      ),
    ),
  );
}

