import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //디버깅 배너 지우기
      title: "마진패딩",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        backgroundColor: Colors.green,

        //Container - child 가 없으면 전체 화면을 채움
        //            child 존재시 child 만큼만 공간 확보
        body: SafeArea(
          child: Column(
            //mainAxisAlignment: MainAxisAlignment.center,
            //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //crossAxisAlignment: CrossAxisAlignment.end,
            //crossAxisAlignment: CrossAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                color: Colors.yellow,
                child: Text("나는 무너 꿈을 꾸는 무너"),
                //margin: EdgeInsets.all(30),
                margin: EdgeInsets.only(left: 30, top: 100),
                padding: EdgeInsets.symmetric(vertical: 60, horizontal: 20),
              ),

              Container(
                color: Colors.cyanAccent,
                child: Text("나는 2번째"),
                width: 100,
                height: 100,
              ),

              Container(
                color: Colors.deepOrange,
                child: Text("나는 3번째"),
                width: 100,
                height: 100,
                margin: EdgeInsets.only(left: 30, top: 20),
                padding: EdgeInsets.symmetric(vertical: 40, horizontal: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
