import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pose_ai/core/services/auth_service.dart';
import 'package:pose_ai/core/services/post_auth_navigator.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _loading = false;

  Future<void> _loginWithGoogle() async {
    setState(() => _loading = true);
    try {
      final auth = AuthService();
      final credential = await auth.signInWithGoogle();

      // user bấm cancel
      if (credential == null) return;

      if (!mounted) return;
      await PostAuthNavigator.goNext(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Google login lỗi: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Đăng nhập'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/auth'),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.login),
              label: const Text(
                'Đăng nhập bằng Google',
                style: TextStyle(fontSize: 18),
              ),
              onPressed: _loading ? null : _loginWithGoogle,
            ),
          ),
        ),
      ),
    );
  }
}
