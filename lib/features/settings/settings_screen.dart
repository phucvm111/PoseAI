import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pose_ai/l10n/app_localizations.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Thông tin cá nhân'),
            subtitle: const Text('Xem / chỉnh sửa tên, tuổi, số điện thoại...'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/profile/edit'), // ✅ push để pop quay lại Settings
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.language),
            title: Text('Ngôn ngữ'),
            subtitle: Text('Đổi ngôn ngữ sẽ làm sau'),
          ),
        ],
      ),
    );
  }
}
