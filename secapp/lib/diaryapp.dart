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
    return SafeArea(
      child: Column(
        children: [
          Container(child: Text("2026년 12월")),
          Row(
            children: [
              Container(child: Text("일")),
              Container(child: Text("월")),
              Container(child: Text("화")),
              Container(child: Text("수")),
              Container(child: Text("목")),
              Container(child: Text("금")),
              Container(child: Text("토")),
            ],
          ),
          Row(
            children: [
              Container(child: Text(" ")),
              Container(child: Text(" ")),
              Container(child: Text("1")),
              Container(child: Text("2")),
              Container(child: Text("3")),
              Container(child: Text("4")),
              Container(child: Text("5")),
            ],
          ),
          Row(
            children: [
              Container(child: Text("6")),
              Container(child: Text("7")),
              Container(child: Text("8")),
              Container(child: Text("9")),
              Container(child: Text("10")),
              Container(child: Text("11")),
              Container(child: Text("12")),
            ],
          ),
          Row(
            children: [
              Container(child: Text("13")),
              Container(child: Text("14")),
              Container(child: Text("15")),
              Container(child: Text("16")),
              Container(child: Text("17")),
              Container(child: Text("18")),
              Container(child: Text("19")),
            ],
          ),
          Row(
            children: [
              Container(child: Text("20")),
              Container(child: Text("21")),
              Container(child: Text("22")),
              Container(child: Text("23")),
              Container(child: Text("24")),
              Container(child: Text("25")),
              Container(child: Text("26")),
            ],
          ),
          Row(
            children: [
              Container(child: Text("27")),
              Container(child: Text("28")),
              Container(child: Text("29")),
              Container(child: Text("30")),
              Container(child: Text("31")),
              Container(child: Text("")),
              Container(child: Text("")),
            ],
          ),
        ],
      ),
    );
  }
}
