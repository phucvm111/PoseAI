import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'profile_service.dart';

class PostAuthNavigator {
  static Future<void> goNext(BuildContext context) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final has = await ProfileService().hasProfile(user.uid);
    if (!context.mounted) return;

    if (has) {
      context.go('/home');
    } else {
      context.go('/profile/setup');
    }
  }
}
