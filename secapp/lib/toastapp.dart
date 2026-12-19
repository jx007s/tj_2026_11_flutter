import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //디버깅 배너 지우기
      title: "토스트",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: Text("토스트 앱"),
          centerTitle: true,
          backgroundColor: Colors.red,
          elevation: 0,
        ),
        body: Center(
          child: TextButton(
            onPressed: () {
              print("눌렀구나");
            },
            child: Text("버튼이야", style: TextStyle(color: Colors.white)),
            style: TextButton.styleFrom(backgroundColor: Colors.black),
          ),
        ),
      ),
    );
  }
}
