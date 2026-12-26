import 'package:flutter/material.dart';

void main() => runApp(MyApp());

/*
                  StatelessWidget   StatefulWidget
state                 없음                있음
생명주기              build               iniState, didUpdateWidget....
리빌드                부모 리필드         옆의 조건 + setState()
                      상태관리변화
컨트롤러관리          직접관리X           각 컨트롤러등을 dispose()로 해제
상대적오버헤드        가벼움              State 객체생성,유지 등이 추가
*/

class MyApp extends StatelessWidget {
  bool obscurePw = true; // 비밀번호 보이기/안보이기 상태
  // true : 안보이기

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //디버깅 배너 지우기
      title: "입력폼",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: Text("입력폼"),
          centerTitle: true,
          backgroundColor: Colors.red,
          elevation: 0,
        ),

        // 스크롤 가능한 뷰
        body: ListView(
          padding: EdgeInsets.all(10),
          children: [
            //일반 텍스트
            TextField(
              decoration: InputDecoration(
                labelText: "이름",
                hintText: "장동건",
                prefixIcon: Icon(Icons.person_outline),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),

            TextField(
              // 이메일입력형식
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: "이메일",
                hintText: "aaa@aaa.com",
                prefixIcon: Icon(Icons.email_outlined),
                suffixIcon: IconButton(
                  onPressed: () => {print("이메일버튼눌렀어요")},
                  icon: Icon(Icons.clear),
                ),
                border: UnderlineInputBorder(),
              ),
            ),

            SizedBox(height: 10),

            TextField(
              // 비밀번호
              //obscureText: true, //비밀번호 내용 가리기
              obscureText: obscurePw, //비밀번호 내용 가리기
              decoration: InputDecoration(
                labelText: "비밀번호",
                prefixIcon: Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  onPressed: () {
                    //obscurePw = !obscurePw; // 값은 변경되었으나 화면 갱신은 하지 않음
                    setState(() {
                      obscurePw = !obscurePw;
                    });
                    print("비밀번호버튼눌렀어요 ${obscurePw}");
                  },
                  icon: Icon(
                    obscurePw ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
                border: UnderlineInputBorder(),
              ),
            ),

            SizedBox(height: 10),

            TextField(
              // 연락처입력형식
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: "연락처",
                hintText: "aaa@aaa.com",
                prefixIcon: Icon(Icons.email_outlined),
                suffixIcon: IconButton(
                  onPressed: () => {print("이메일버튼눌렀어요")},
                  icon: Icon(Icons.clear),
                ),
                border: UnderlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MyFormPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    throw UnimplementedError();
  }
}
