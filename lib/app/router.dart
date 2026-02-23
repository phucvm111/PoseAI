import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/auth_landing_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/register_screen.dart';

import '../features/profile/profile_setup_screen.dart';
import '../features/profile/profile_edit_screen.dart';

import '../features/shell/user_shell.dart';
import '../features/home/home_screen.dart';
import '../features/camera/camera_screen.dart';
import '../features/camera/camera_pose_screen.dart';
import '../features/camera/camera_suggest_screen.dart';
import '../features/history/history_screen.dart';
import '../features/settings/settings_screen.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

GoRouter createRouter() {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/auth',
    routes: [
      // ===== AUTH =====
      GoRoute(
        path: '/auth',
        builder: (context, state) => const AuthLandingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),

      // ===== PROFILE =====
      GoRoute(
        path: '/profile/setup',
        builder: (context, state) => const ProfileSetupScreen(),
      ),
      GoRoute(
        path: '/profile/edit',
        builder: (context, state) => const ProfileEditScreen(),
      ),

      // ===== CAMERA MODES (full screen) =====
      GoRoute(
        path: '/camera/pose',
        builder: (context, state) => const CameraPoseScreen(),
      ),
      GoRoute(
        path: '/camera/suggest',
        builder: (context, state) => const CameraSuggestScreen(),
      ),

      // ===== MAIN SHELL (Bottom Nav) =====
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            UserShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/camera',
                builder: (context, state) => const CameraScreen(), // màn chọn 2 chế độ
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/history',
                builder: (context, state) => const HistoryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
