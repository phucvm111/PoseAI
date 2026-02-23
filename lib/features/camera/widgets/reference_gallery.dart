import 'package:flutter/material.dart';

class ReferenceGallery extends StatefulWidget {
  final List<String> assetPaths;
  final ValueChanged<String> onPinned;

  const ReferenceGallery({
    super.key,
    required this.assetPaths,
    required this.onPinned,
  });

  @override
  State<ReferenceGallery> createState() => _ReferenceGalleryState();
}

class _ReferenceGalleryState extends State<ReferenceGallery> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final paths = widget.assetPaths;

    return Column(
      children: [
        Row(
          children: const [
            Text('Ảnh mẫu / khung cảnh', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            Spacer(),
            Text('Giữ lâu để ghim', style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        const SizedBox(height: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: InteractiveViewer(
              minScale: 0.8,
              maxScale: 4.0,
              child: Image.asset(paths[_selectedIndex], fit: BoxFit.cover, width: double.infinity),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 72,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: paths.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final isSelected = i == _selectedIndex;
              return GestureDetector(
                onTap: () => setState(() => _selectedIndex = i),
                onLongPress: () => widget.onPinned(paths[i]),
                child: Container(
                  width: 72,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: isSelected ? Colors.blue : Colors.grey.shade400, width: 2),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(paths[i], fit: BoxFit.cover),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
