import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //디버깅 배너 지우기
      title: "스낵바2",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: Text("스낵바2 생성"),
          centerTitle: true,
          backgroundColor: Colors.red,
          elevation: 0,
        ),
        body: MySnackBar(),
      ),
    );
  }
}

class MySnackBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: () {
          // context : 현재 스케폴드 -> showSnackBar()스낵바로 보여준다
          // SnackBar(content: Text("스낵바를 눌렀구만요")) 스낵바 생성

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("스낵바2를 눌렀구만요", textAlign: TextAlign.center),
              backgroundColor: Colors.pink,
              duration: Duration(milliseconds: 1000), //스낵바 떠있는 시간
            ),
          );
        },
        child: Text("스낵바2 나오시지요"),
      ),
    );
  }
}
