import 'package:flutter/material.dart';

class ThirdApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("세번째페이지"),
        centerTitle: true,
        backgroundColor: Colors.amber,
        elevation: 0,
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          Text("세번째페이지"),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // 현재 가장 맨위의 페이지를 꺼낸다(삭제한다)
            },
            child: Text("메인 페이지로 이동"),
          ),
        ],
      ),
    );
  }
}