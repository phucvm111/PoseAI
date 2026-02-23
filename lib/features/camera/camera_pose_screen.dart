import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'widgets/reference_gallery.dart';
import 'widgets/suggestion_gallery.dart';
import 'widgets/top_input_sheet.dart';

class CameraPoseScreen extends StatefulWidget {
  const CameraPoseScreen({super.key});

  @override
  State<CameraPoseScreen> createState() => _CameraPoseScreenState();
}

class _CameraPoseScreenState extends State<CameraPoseScreen> {
  List<CameraDescription> _cameras = [];
  CameraController? _controller;
  int _selectedCameraIndex = 0;
  bool _loadingCamera = true;

  String? _pinnedReferenceThumb;

  final List<String> _referenceAssets = const [
    'assets/mock/ref1.jpg',
    'assets/mock/ref2.jpg',
    'assets/mock/ref3.jpg',
    'assets/mock/ref4.jpg',
    'assets/mock/ref5.jpg',
  ];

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

  void _openTopForm() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const TopInputSheet(),
    );
  }

  Future<void> _takePhoto() async {
    if (_controller == null) return;
    await _controller!.takePicture();
    // TODO: gọi AI -> cập nhật 5 ảnh gợi ý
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
        title: const Text('Chế độ: Mẫu khung cảnh + chụp'),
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
      body: Column(
        children: [
          // TOP: bấm mở form + gallery ảnh mẫu
          Expanded(
            flex: 5,
            child: InkWell(
              onTap: _openTopForm,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: ReferenceGallery(
                  assetPaths: _referenceAssets,
                  onPinned: (thumb) => setState(() => _pinnedReferenceThumb = thumb),
                ),
              ),
            ),
          ),
          const Divider(height: 1),

          // BOTTOM: camera + gallery gợi ý + nút chụp
          Expanded(
            flex: 6,
            child: _loadingCamera || _controller == null
                ? const Center(child: CircularProgressIndicator())
                : Stack(
              children: [
                Positioned.fill(child: CameraPreview(_controller!)),

                if (_pinnedReferenceThumb != null)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.asset(_pinnedReferenceThumb!, fit: BoxFit.cover),
                    ),
                  ),

                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    color: Colors.black.withOpacity(0.28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          height: 200,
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
          ),
        ],
      ),
    );
  }
}
