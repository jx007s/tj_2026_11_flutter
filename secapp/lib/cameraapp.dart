import 'package:camera/camera.dart'; //카메라 컨트롤러, 카메라Preview 사용
import 'package:flutter/material.dart';

//지연 선언 : 앱시작 직후 카메라 기기 조회하여 목록(_cameras)으로 저장
late List<CameraDescription> _cameras;

void main() async {
  // 플랫폼 호출 전에 Flutter 엔진 바이딩 초기화
  //  --> 카메라 사용응답(availableCameras();)을 위해서 사용
  WidgetsFlutterBinding.ensureInitialized();

  _cameras = await availableCameras();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //디버깅 배너 지우기
      title: "카메라앱",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: Text("카메라앱"),
          centerTitle: true,
          backgroundColor: Colors.red,
          elevation: 0,
        ),
      ),
    );
  }
}

class CameraHome extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => CamHomeState();
}

class CamHomeState extends State<CameraHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("카메라앱 타이틀"),
        centerTitle: true,
        backgroundColor: Colors.red,
        elevation: 0,
      ),
    );
  }
}
