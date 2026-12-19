import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //디버깅 배너 지우기
      title: "마진패딩3",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        backgroundColor: Colors.green,

        //Container - child 가 없으면 전체 화면을 채움
        //            child 존재시 child 만큼만 공간 확보
        body: SafeArea(
          child: Row(
            children: [
              Container(
                color: Colors.yellow,
                child: Text("나는 1번째"),
                width: 50,
                height: 100,
              ),

              Column(
                //컬럼의 영역을 전체로 처리
                mainAxisSize: MainAxisSize.min, //컬럼의 영역을 가장작은 크기로 처리
                children: [
                  Container(
                    color: Colors.deepPurple,
                    child: Text("안쪽 1번째"),
                    width: 150,
                    height: 30,
                  ),

                  Container(
                    color: Colors.limeAccent,
                    child: Text("안쪽 2번째"),
                    width: 150,
                    height: 60,
                  ),

                  Container(
                    color: Colors.purpleAccent,
                    child: Text("안쪽 3번째"),
                    width: 150,
                    height: 20,
                  ),
                ],
              ),

              Container(
                color: Colors.deepOrange,
                child: Text("나는 3번째"),
                width: 100,
                height: 100,
              ),
            ],
            mainAxisAlignment: MainAxisAlignment.end,
          ),
        ),
      ),
    );
  }
}

//// diaryapp.dart
