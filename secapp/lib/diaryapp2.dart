import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //디버깅 배너 지우기
      title: "달력",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: Text("달력"),
          centerTitle: true,
          backgroundColor: Colors.red,
          elevation: 0,
        ),
        body: MyDiary(),
      ),
    );
  }
}

class MyDiary extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const titleArr = ["일", "월", "화", "수", "목", "금", "토"];
    int dd = 1;
    return SafeArea(
      child: Column(
        children: [
          Container(child: Text("2026년 12월")),
          Row(
            children: [
              for (int i = 0; i < titleArr.length; i++)
                Container(
                  color: Colors.lightGreenAccent,
                  margin: EdgeInsets.all(5),
                  width: 50,
                  height: 50,
                  alignment: Alignment.center,
                  child: Text(titleArr[i]),
                ),
            ],
          ),
          for (int r = 0; r < 5; r++)
            Row(
              children: [
                for (int c = 0; c < 7; c++)
                  Container(
                    color: Colors.tealAccent,
                    margin: EdgeInsets.all(5),
                    width: 50,
                    height: 50,
                    alignment: Alignment.center,
                    child: Text("${dd++}"),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
