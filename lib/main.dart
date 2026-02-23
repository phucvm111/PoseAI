import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';  // ← THÊM
import 'firebase_options.dart';  // ← THÊM
import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // FIREBASE INIT ← THÊM
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const PoseAiApp());

}
