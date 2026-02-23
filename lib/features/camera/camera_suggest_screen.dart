import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'widgets/suggestion_gallery.dart';

class CameraSuggestScreen extends StatefulWidget {
  const CameraSuggestScreen({super.key});

  @override
  State<CameraSuggestScreen> createState() => _CameraSuggestScreenState();
}

class _CameraSuggestScreenState extends State<CameraSuggestScreen> {
  List<CameraDescription> _cameras = [];
  CameraController? _controller;
  int _selectedCameraIndex = 0;
  bool _loadingCamera = true;

  final List<String> _suggestAssets = const [
    'assets/mock/sug1.jpg',
    'assets/mock/sug2.jpg',
    'assets/mock/sug3.jpg',
    'assets/mock/sug4.jpg',
    'assets/mock/sug5.jpg',
  ];

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    setState(() => _loadingCamera = true);

    _cameras = await availableCameras();
    _selectedCameraIndex = _findBackCameraIndex(_cameras);

    await _startCamera(_selectedCameraIndex);

    if (mounted) setState(() => _loadingCamera = false);
  }

  int _findBackCameraIndex(List<CameraDescription> cams) {
    final idx = cams.indexWhere((c) => c.lensDirection == CameraLensDirection.back);
    return idx == -1 ? 0 : idx;
  }

  int _findFrontCameraIndex(List<CameraDescription> cams) {
    final idx = cams.indexWhere((c) => c.lensDirection == CameraLensDirection.front);
    return idx == -1 ? 0 : idx;
  }

  Future<void> _startCamera(int index) async {
    await _controller?.dispose();
    _controller = CameraController(
      _cameras[index],
      ResolutionPreset.high,
      enableAudio: false,
    );
    await _controller!.initialize();
  }

  Future<void> _switchCamera() async {
    if (_cameras.isEmpty) return;

    final current = _cameras[_selectedCameraIndex].lensDirection;
    final newIndex = current == CameraLensDirection.back
        ? _findFrontCameraIndex(_cameras)
        : _findBackCameraIndex(_cameras);

    setState(() => _loadingCamera = true);
    _selectedCameraIndex = newIndex;
    await _startCamera(newIndex);
    if (mounted) setState(() => _loadingCamera = false);
  }

  Future<void> _takePhoto() async {
    if (_controller == null) return;
    await _controller!.takePicture();
    // TODO: gọi AI -> cập nhật gợi ý
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chế độ: Chụp + gợi ý pose'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.cameraswitch),
            onPressed: _switchCamera,
          ),
        ],
      ),
      body: _loadingCamera || _controller == null
          ? const Center(child: CircularProgressIndicator())
          : Stack(
        children: [
          Positioned.fill(child: CameraPreview(_controller!)),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(12),
              color: Colors.black.withOpacity(0.28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 400,
                    child: SuggestionGallery(assetPaths: _suggestAssets),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: 64,
                    height: 64,
                    child: FloatingActionButton(
                      onPressed: _takePhoto,
                      child: const Icon(Icons.camera_alt),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
