import 'dart:io';
import 'package:flutter/material.dart';
import 'package:pose_ai/l10n/app_localizations.dart';

class CameraPreviewResultScreen extends StatelessWidget {
  final String imagePath;

  const CameraPreviewResultScreen({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kết quả'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Ảnh vừa chụp
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.file(
              File(imagePath),
              height: 300,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 24),

          // Tiêu đề ảnh tương tự
          Text(
            l10n.similarImages,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),

          // Danh sách ảnh tương tự
          SizedBox(
            height: 120,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _similarImageCard(context, 'assets/mock/similar_1.jpg'),
                _similarImageCard(context, 'assets/mock/similar_2.jpg'),
                _similarImageCard(context, 'assets/mock/similar_3.jpg'),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Pose suggestion
          Text(
            l10n.poseSuggestion,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),

          Card(
            child: ListTile(
              leading: Image.asset(
                'assets/mock/pose_1.jpg',
                width: 64,
                height: 64,
              ),
              title: const Text('Pose #1'),
              subtitle: const Text('Xoay vai trái, nâng cằm'),
            ),
          ),

          const SizedBox(height: 24),

          // Buttons
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.refresh),
                label: Text(l10n.retake),
              ),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: () {
                  // TODO: lưu ảnh
                },
                icon: const Icon(Icons.save),
                label: const Text('Lưu'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Card ảnh tương tự
  Widget _similarImageCard(BuildContext context, String asset) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: GestureDetector(
        onTap: () {
          showDialog(
            context: context,
            builder: (_) => Dialog(
              child: Image.asset(
                asset,
                fit: BoxFit.contain,
              ),
            ),
          );
        },
        child: Container(
          width: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: DecorationImage(
              image: AssetImage(asset),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
