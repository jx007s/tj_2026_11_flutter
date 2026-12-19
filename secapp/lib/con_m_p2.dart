import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //디버깅 배너 지우기
      title: "마진패딩2",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        backgroundColor: Colors.green,

        //Container - child 가 없으면 전체 화면을 채움
        //            child 존재시 child 만큼만 공간 확보
        body: SafeArea(
          child: Column(
            children: [
              Container(
                color: Colors.yellow,
                child: Text("나는 1번째"),
                width: 50,
                height: 100,
              ),

              Container(
                color: Colors.cyanAccent,
                child: Text("나는 2번째"),
                width: 150,
                height: 100,
              ),

              Container(
                color: Colors.deepOrange,
                child: Text("나는 3번째"),
                width: 100,
                height: 100,
              ),
            ],
            //verticalDirection: VerticalDirection.down,
            /*
            1
            2
            3
            ....
             */
            verticalDirection: VerticalDirection.up,

            /*
            ....
            3
            2
            1
             */
          ),
        ),
      ),
    );
  }
}
