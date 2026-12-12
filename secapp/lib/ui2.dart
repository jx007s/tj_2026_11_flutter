import 'package:flutter/material.dart';

// 어떤 클래스를 생성하여 실행할지
//      클래스 extends Widget
// main --> runApp(매개변수)
//           MaterialApp() 생성하여 실행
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
        body: Center(
          child: Column(children: [Text('아기상어'), Text('엄마상어'), Text('아빠상어')]),
        ),
      ),
    ),
  );
}
