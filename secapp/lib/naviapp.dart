import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //디버깅 배너 지우기
      title: "네비게이션",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: Text("네비게이션"),
          centerTitle: true,
          backgroundColor: Colors.red,
          elevation: 0,
        ),
        body: Column(
          children: [
            SizedBox(height: 20),
            Text("첫번째페이지"),
            SizedBox(height: 20),
            ElevatedButton(onPressed: () {}, child: Text("두번째 페이지로 이동")),
            SizedBox(height: 20),
            ElevatedButton(onPressed: () {}, child: Text("세번째 페이지로 이동")),
          ],
        ),
      ),
    );
  }
}

class SecApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //디버깅 배너 지우기
      title: "네비게이션2",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: Text("두번째페이지"),
          centerTitle: true,
          backgroundColor: Colors.blue,
          elevation: 0,
        ),
        body: Column(
          children: [
            SizedBox(height: 20),
            Text("두번째페이지"),
            SizedBox(height: 20),
            ElevatedButton(onPressed: () {}, child: Text("메인 페이지로 이동")),
          ],
        ),
      ),
    );
  }
}
