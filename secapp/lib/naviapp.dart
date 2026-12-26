import 'package:flutter/material.dart';
import 'third_app.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  String pid = "aaa";
  int age = 27;
  bool marriage = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //디버깅 배너 지우기
      title: "네비게이션",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Builder(
        builder: (innerContxt) => Scaffold(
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
              Text("${pid} , ${age} , ${marriage}"),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  final res = await Navigator.push(
                    // push : 현재 페이지 위에 SecApp을 올려놓는다
                    innerContxt, // 출발지 context
                    MaterialPageRoute(
                      builder: (context) =>
                          SecApp(pid: pid, age: age, marriage: marriage),
                    ),
                    //context : 새 화면을 만들때  넘겨주는 context
                  );

                  if (res != null) {
                    print('두번째페이지 돌아온값 : ${res}');
                  }
                },
                child: Text("두번째 페이지로 이동"),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    // push : 현재 페이지 위에 SecApp을 올려놓는다
                    innerContxt, // 출발지 context
                    MaterialPageRoute(builder: (context) => ThirdApp()),
                    //context : 새 화면을 만들때  넘겨주는 context
                  );
                },
                child: Text("세번째 페이지로 이동"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SecApp extends StatelessWidget {
  SecApp({
    super.key,
    required this.pid,
    required this.age,
    required this.marriage,
  });

  final String pid;
  final int age;
  final bool marriage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          Text("${pid} , ${age} , ${marriage}"),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, {
                "pid": "bbb",
                "age": age + 1,
              }); //pop : 현재 가장 맨위의 페이지를 꺼낸다(삭제한다)
              // {  pid: "bbb",     age: age + 1, }  메인페이지에 리턴할 데이터
            },
            child: Text("메인 페이지로 이동"),
          ),
        ],
      ),
    );
  }
}
