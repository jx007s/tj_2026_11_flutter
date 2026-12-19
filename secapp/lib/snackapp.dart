import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //디버깅 배너 지우기
      title: "스낵바",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: Text("스낵바 생성"),
          centerTitle: true,
          backgroundColor: Colors.red,
          elevation: 0,
        ),
        body: Builder(builder: fn_1), // 위젯을 매개변수로 이용하여 생성하는 객체
      ),
    );
  }
}

// 위젯을 리턴하는 함수 -->
// BuildContext context :매개변수 - 리턴하고자 하는 환경을 매개변수로 받는다
Widget fn_1(BuildContext context) {
  return Center(
    child: TextButton(
      onPressed: () {
        //print("스낵바 누르셨군요");

        // context : 현재 스케폴드 -> showSnackBar()스낵바로 보여준다
        // SnackBar(content: Text("스낵바를 눌렀구만요")) 스낵바 생성 
        
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("스낵바를 눌렀구만요")));
      },
      child: Text("스낵바 나오시지요"),
    ),
  );
}
