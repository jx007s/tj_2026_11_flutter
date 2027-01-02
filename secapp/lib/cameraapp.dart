import 'dart:io';

import 'package:camera/camera.dart'; //카메라 컨트롤러, 카메라Preview 사용
import 'package:gal/gal.dart'; //촬영한 이미지를 기기 갤러리에 저장
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

//지연 선언 : 앱시작 직후 카메라 기기 조회하여 목록(_cameras)으로 저장
late List<CameraDescription> _cameras;

void main() async {
  // 플랫폼 호출 전에 Flutter 엔진 바이딩 초기화
  //  --> 카메라 사용응답(availableCameras();)을 위해서 사용
  WidgetsFlutterBinding.ensureInitialized();

  _cameras = await availableCameras();

  print("_cameras.length : ${_cameras.length}");

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //디버깅 배너 지우기
      title: "카메라앱",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: CameraHome(),
    );
  }
}

class CameraHome extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => CamHomeState();
}

/*
라이프사이클

initState()  -> build()  ->   dispose()


*/

class CamHomeState extends State<CameraHome> {
  late CameraController _controller; //카메라 하드웨어 제어하는 컨트롤러
  final _picker = ImagePicker(); // 갤러리 선택 인스턴스
  String? _savePath = "경로없음"; // 촬영한 사진의 임시 저장 경로
  bool _hasImg = false; //실제 파일 경로가 있는지 여부(촬영,불러오기시 확인)

  // 앱 실행(build) 전 초기화 하는 메소드(자동실행)
  @override
  void initState() {
    // TODO: implement initState
    super.initState(); //필수요소

    // 첫번째 카메라(보통 후면카메라)와 해상도:medium  으로 컨트롤러 생성
    _controller = CameraController(_cameras.first, ResolutionPreset.medium);

    //카메라 초기화 시작 -> 완료시 콜백에서 화면 갱신
    _controller.initialize().then((_) {
      if (mounted) setState(() {}); //mounted(카메라초기화완료) : 화면재실행 요청
    });
    print("initState() 실행");
  }

  @override
  void dispose() {
    // 앱 종료시 실행
    _controller.dispose(); // 카메라 세션/리소스 해제
    super.dispose(); //부모 State 정리
  }

  @override
  Widget build(BuildContext context) {
    //카메라 준비 전
    if (!_controller.value.isInitialized) {
      return Scaffold(
        appBar: AppBar(
          title: Text("카메라앱 준비 전"),
          centerTitle: true,
          backgroundColor: Colors.red,
          elevation: 0,
        ),
        // 카메라 준비 전에는 회전하는 인디케이터
        body: Center(child: CircularProgressIndicator()),
      );
    }

    //카메라 준비 완료
    return Scaffold(
      appBar: AppBar(
        title: Text("카메라앱 준비완료"),
        centerTitle: true,
        backgroundColor: Colors.red,
        elevation: 0,
      ),

      body: Column(
        children: [
          // 카메라 프리뷰
          Expanded(child: CameraPreview(_controller)),

          // 사진 보기(촬영 또는 불러오기에서 사진이 있을때만)
          if (_hasImg && _savePath != "경로없음")
            SizedBox(
              height: 100,
              child: Image.file(File(_savePath!), fit: BoxFit.cover),
            ),

          // 촬영경로
          Text("경로 : $_savePath", maxLines: 1),

          // 카메라 촬영버튼
          Padding(
            padding: EdgeInsets.all(16),
            child: ElevatedButton(onPressed: _takePhoto, child: Text("촬영")),
          ),
          SizedBox(height: 20),

          //가져오기 버튼
          Padding(
            padding: EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: _pickGall,
              child: Text("갤러리 가져오기"),
            ),
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }

  //사진 촬영 후 작업
  Future<void> _takePhoto() async {
    // 촬영 및 임시 파일
    final file = await _controller.takePicture();

    // 임시 파일 경로를 시스템 갤러리에 복사,저장
    await Gal.putImage(file.path);

    if (!mounted) return; // 활영중 화면 결합이 없다면 실행하지 않고 나가기
    //화면 갱신
    setState(() {
      _savePath = file.path;
      // 선택한 이미지가 있다
      _hasImg = true;
    });
  }

  // 갤러리에서 사진 1장 가져오기
  Future<void> _pickGall() async {
    // 실제 갤러리 : ImageSource.gallery
    // 소스로부터 파일1개 선택 : _picker.pickImage(소스)
    // picked : 선택하여 가져온 파일
    final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);

    if (picked == null) {
      // 사용자가 선택 취소하여 파일이 없는 경우
      _savePath = "경로없음";
      // 선택한 이미지가 없음
      _hasImg = false;

      return;
    }
    if (!mounted) return; // 활영중 화면 결합이 없다면 실행하지 않고 나가기

    //화면 갱신
    setState(() {
      // 선택한 파일의 경로
      _savePath = picked.path;
      // 선택한 이미지가 있다
      _hasImg = true;
    });
  }
}
