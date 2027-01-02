import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

// 사용 가능한 카메라 목록을 담을 전역 변수
List<CameraDescription> cameras = [];

Future<void> main() async {
  // 플러터 바인딩 초기화
  WidgetsFlutterBinding.ensureInitialized();
  try {
    // 기기에서 사용 가능한 카메라 목록 조회
    cameras = await availableCameras();
  } on CameraException catch (e) {
    print('카메라를 불러오는 중 에러 발생: ${e.description}');
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(), // 카메라 앱에 어울리는 다크 테마
      home: const CameraScreen(),
    );
  }
}

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen>
    with WidgetsBindingObserver {
  CameraController? _controller;
  Future<void>? _initializeControllerFuture;
  int _selectedCameraIndex = 0; // 0: 후면, 1: 전면 등
  XFile? _capturedImage; // 최근 촬영한 이미지 파일

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (cameras.isNotEmpty) {
      _initCamera(_selectedCameraIndex);
    }
  }

  // 카메라 초기화 메소드
  Future<void> _initCamera(int cameraIndex) async {
    // 기존 컨트롤러가 있다면 해제
    if (_controller != null) {
      await _controller!.dispose();
    }

    _controller = CameraController(
      cameras[cameraIndex],
      ResolutionPreset.high, // 해상도 설정 (low, medium, high, max 등)
      enableAudio: true, // 오디오 녹음 활성화 여부
    );

    _initializeControllerFuture = _controller!.initialize();

    if (mounted) {
      setState(() {});
    }
  }

  // 앱이 백그라운드로 가거나 복귀할 때 카메라 제어
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final CameraController? cameraController = _controller;

    if (cameraController == null || !cameraController.value.isInitialized) {
      return;
    }

    if (state == AppLifecycleState.inactive) {
      cameraController.dispose();
    } else if (state == AppLifecycleState.resumed) {
      _initCamera(_selectedCameraIndex);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  // 사진 촬영 기능
  Future<void> _takePicture() async {
    if (_controller == null || !_controller!.value.isInitialized) {
      return;
    }

    if (_controller!.value.isTakingPicture) {
      return; // 이미 촬영 중이면 무시
    }

    try {
      await _initializeControllerFuture;

      // 사진 촬영 및 파일 저장
      final XFile image = await _controller!.takePicture();

      setState(() {
        _capturedImage = image;
      });

      // 촬영 성공 안내 스낵바
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('사진이 촬영되었습니다! (${image.name})'),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      print('사진 촬영 중 오류 발생: $e');
    }
  }

  // 전면/후면 카메라 전환 기능
  void _toggleCamera() {
    if (cameras.length < 2) return;
    setState(() {
      _selectedCameraIndex = (_selectedCameraIndex + 1) % cameras.length;
      _initCamera(_selectedCameraIndex);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (cameras.isEmpty) {
      return const Scaffold(body: Center(child: Text('사용 가능한 카메라가 없습니다.')));
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: FutureBuilder<void>(
        future: _initializeControllerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            // 카메라 화면 비율에 맞추기 위한 AspectRatio 위젯 적용
            return SafeArea(
              child: Column(
                children: [
                  // 1. 상단 바 (옵션)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 8.0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.flash_off,
                            color: Colors.white,
                          ),
                          onPressed: () {
                            // 플래시 모드 변경 로직 추가 가능
                          },
                        ),
                        const Text(
                          'CAMERA',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.settings, color: Colors.white),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),

                  // 2. 메인 카메라 프리뷰 화면
                  Expanded(
                    child: Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: AspectRatio(
                          aspectRatio: 1 / _controller!.value.aspectRatio,
                          child: CameraPreview(_controller!),
                        ),
                      ),
                    ),
                  ),

                  // 3. 하단 컨트롤 바
                  Container(
                    height: 140,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // 최근 촬영한 사진 미리보기 썸네일
                        GestureDetector(
                          onTap: () {
                            if (_capturedImage != null) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ImagePreviewScreen(
                                    imagePath: _capturedImage!.path,
                                  ),
                                ),
                              );
                            }
                          },
                          child: Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: Colors.white24,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: _capturedImage != null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.file(
                                      File(_capturedImage!.path),
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : const Icon(Icons.photo, color: Colors.white),
                          ),
                        ),

                        // 촬영 셔터 버튼
                        GestureDetector(
                          onTap: _takePicture,
                          child: Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 4),
                            ),
                            padding: const EdgeInsets.all(4),
                            child: Container(
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),

                        // 전/후면 카메라 전환 버튼
                        IconButton(
                          icon: const Icon(
                            Icons.flip_camera_ios,
                            size: 32,
                            color: Colors.white,
                          ),
                          onPressed: _toggleCamera,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          } else {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }
        },
      ),
    );
  }
}

// 촬영한 사진 전체 화면 보기용 스크린
class ImagePreviewScreen extends StatelessWidget {
  final String imagePath;

  const ImagePreviewScreen({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('촬영된 사진'),
        backgroundColor: Colors.black,
      ),
      body: Center(child: Image.file(File(imagePath))),
    );
  }
}
