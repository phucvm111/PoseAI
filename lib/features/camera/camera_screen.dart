import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CameraScreen extends StatelessWidget {
  const CameraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Camera')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.auto_awesome),
            title: const Text('Chế độ: Mẫu khung cảnh + chụp'),
            subtitle: const Text('Nhập số người/khung cảnh, xem ảnh mẫu, chụp và nhận gợi ý'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/camera/pose'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.camera_alt),
            title: const Text('Chế độ: Chụp + gợi ý pose'),
            subtitle: const Text('Chụp ảnh và nhận 5 ảnh gợi ý + zoom'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/camera/suggest'),
          ),
        ],
      ),
    );
  }
}
