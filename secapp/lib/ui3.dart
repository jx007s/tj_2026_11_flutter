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

  print("ui3 실행");
  runApp(ABCD());
}

class ABCD extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "ui3 목이지",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: Text('ui3제목이지'),
          centerTitle: true, //속성 설정
          backgroundColor: Colors.redAccent,
        ),
        body: Padding(
          padding: EdgeInsets.fromLTRB(100, 100, 100, 100), //패딩간격
          child: ColoredBox(
            color: Color.fromRGBO(255, 255, 0, 1),

            //                      R     G   B   투명도
            //                      0~255         0~1
            child: Column(
              children:
                  //객체나열
                  [Text('아기상어'), Text('엄마상어'), Text('아빠상어')],
            ),
          ),
        ),
      ),
    );
  }
}
