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
                otherAccountsPictures: <Widget>[
                  // 다른계정 이미지
                  CircleAvatar(
                    backgroundColor: Colors.yellow,
                    backgroundImage: AssetImage("fff/son_2.jpg"),
                  ),
                  CircleAvatar(
                    backgroundColor: Colors.yellow,
                    backgroundImage: AssetImage("fff/son_3.jpg"),
                  ),
                ],
              ),

              ListTile(
                //왼쪽 아이콘
                leading: Icon(Icons.home, color: Colors.grey[850]),
                title: Text("홈"),
                //오른쪽 아이콘
                trailing: Icon(Icons.add),
                onTap: () {
                  print("홈버튼 클릭");
                },
              ),

              ListTile(
                //왼쪽 아이콘
                leading: Icon(Icons.emoji_events, color: Colors.grey[850]),
                title: Text("이벤트"),
                //오른쪽 아이콘
                trailing: Icon(Icons.add),
                onTap: () {
                  print("이벤트 클릭");
                },
              ),

              ListTile(
                //왼쪽 아이콘
                leading: Icon(
                  Icons.enhance_photo_translate,
                  color: Colors.grey[850],
                ),
                title: Text("포토"),
                //오른쪽 아이콘
                trailing: Icon(Icons.add),
                onTap: () {
                  print("포토버튼 클릭");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/*
thirdapp 에
drawapp2.dart
 drawer 화면과 
  2개의 ListTile을 구성해 주세요
*/
