import 'package:flutter/material.dart';

class TopInputSheet extends StatelessWidget {
  const TopInputSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Thiết lập chụp', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          TextField(
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Số người đang chụp'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            items: const [
              DropdownMenuItem(value: 'street', child: Text('Đường phố')),
              DropdownMenuItem(value: 'cafe', child: Text('Quán cafe')),
              DropdownMenuItem(value: 'beach', child: Text('Bãi biển')),
            ],
            onChanged: (_) {},
            decoration: const InputDecoration(labelText: 'Khung cảnh'),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Xác nhận'),
            ),
          ),
        ],
      ),
    );
  }
}
