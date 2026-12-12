import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UiGo이지롱',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Scaffold(
        appBar: AppBar(title: Text("UiGo 제목이지롱")),
        body: Center(child: Text("UiGo 내용이지")),
      ),
    );
  }
}
// thirdapp -->  lib/third.dart
//  title: 세번째이지롱 appBar : 세번째bar이지롱 , body:세번째이지롱