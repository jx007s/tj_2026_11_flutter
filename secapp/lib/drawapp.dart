import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //디버깅 배너 지우기
      title: "드로우",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: Text("드로우메뉴만들기"),
          centerTitle: true,
          backgroundColor: Colors.red,
          elevation: 0,

          /*
          // 앱바 좌측 상단 메뉴버튼 생성
          leading: IconButton(
            onPressed: () {
              print("메뉴버튼 클릭이지롱");
            },
            icon: Icon(Icons.menu),
          ),*/

          // 앱바 우측 상단 버튼생성
          actions: <Widget>[
            IconButton(
              onPressed: () {
                print("검색버튼 클릭이지롱");
              },
              icon: Icon(Icons.search),
            ),

            IconButton(
              onPressed: () {
                print("이메일버튼 클릭이지롱");
              },
              icon: Icon(Icons.email),
            ),
          ],
        ),

        // appBar > leading 이 없어야 작동가능
        drawer: Drawer(
          child: ListView(
            children: [
              // 여러 항목을 넣기 위해 children 사용 및 리스트 적용
              UserAccountsDrawerHeader(
                accountName: Text("드로우이름"),
                accountEmail: Text("이메일칸이야"),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.yellow,
                  backgroundImage: AssetImage("fff/son_1.jpg"),
                ),
                onDetailsPressed: () {},
                decoration: BoxDecoration(
                  color: Colors.green[700], //바탕색
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
