import 'package:flutter/material.dart';

class SuggestionGallery extends StatefulWidget {
  final List<String> assetPaths;

  const SuggestionGallery({
    super.key,
    required this.assetPaths,
  });

  @override
  State<SuggestionGallery> createState() => _SuggestionGalleryState();
}

class _SuggestionGalleryState extends State<SuggestionGallery> {
  int _selectedIndex = 0;
  bool _expanded = false;

  void _select(int index) {
    setState(() {
      _selectedIndex = index;
      _expanded = true;
    });
  }

  void _close() {
    setState(() => _expanded = false);
  }

  @override
  Widget build(BuildContext context) {
    final paths = widget.assetPaths;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Ảnh gợi ý',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const Spacer(),
            if (_expanded)
              IconButton(
                onPressed: _close,
                icon: const Icon(Icons.close),
                tooltip: 'Đóng',
              ),
          ],
        ),
        const SizedBox(height: 8),

        // Nội dung thay đổi: List 5 ảnh <-> 1 ảnh phóng to
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: _expanded
                ? _ExpandedImage(
              key: ValueKey('expanded_${paths[_selectedIndex]}'),
              path: paths[_selectedIndex],
            )
                : _ThumbList(
              key: const ValueKey('thumb_list'),
              paths: paths,
              selectedIndex: _selectedIndex,
              onTap: _select,
            ),
          ),
        ),
      ],
    );
  }
}

class _ExpandedImage extends StatelessWidget {
  final String path;

  const _ExpandedImage({
    super.key,
    required this.path,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        color: Colors.black.withOpacity(0.12),
        alignment: Alignment.center,
        child: InteractiveViewer(
          minScale: 1.0,
          maxScale: 4.0,
          child: Image.asset(
            path,
            fit: BoxFit.fitHeight, // ✅ nhìn rõ toàn bộ ảnh
            width: double.infinity,
          ),
        ),
      ),
    );
  }
}

class _ThumbList extends StatelessWidget {
  final List<String> paths;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const _ThumbList({
    super.key,
    required this.paths,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: SizedBox(
        height: 72,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: paths.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, i) {
            final isSelected = i == selectedIndex;
            return GestureDetector(
              onTap: () => onTap(i),
              child: Container(
                width: 72,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isSelected ? Colors.amber : Colors.white54,
                    width: 2,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(paths[i], fit: BoxFit.cover, width: double.infinity,
                  height: double.infinity,),
              ),
            );
          },
        ),
      ),
    );
  }
}
