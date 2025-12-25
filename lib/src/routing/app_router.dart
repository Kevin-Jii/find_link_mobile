import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../features/authentication/presentation/controllers/auth_controller.dart';
import '../features/authentication/presentation/widgets/login_screen.dart';
import '../features/friends/presentation/widgets/friends_screen.dart';
import '../features/main/main_shell.dart';
import '../features/map/presentation/widgets/map_screen.dart';
import '../features/network/presentation/widgets/network_screen.dart';
import '../features/profile/presentation/widgets/profile_screen.dart';
import 'app_routes.dart';

part 'app_router.g.dart';

/// Navigation shell key for maintaining state
final _shellNavigatorKey = GlobalKey<NavigatorState>();

@riverpod
GoRouter goRouter(Ref ref) {
  final authState = ref.watch(authControllerProvider);

  return GoRouter(
    initialLocation: AppRoutes.map,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isLoggedIn = authState.valueOrNull != null;
      final isLoggingIn = state.matchedLocation == AppRoutes.login;
      final isSigningUp = state.matchedLocation == AppRoutes.signUp;

      // 如果正在加载认证状态，不做跳转
      if (authState.isLoading) return null;

      // 未登录且不在登录/注册页面，跳转到登录页
      if (!isLoggedIn && !isLoggingIn && !isSigningUp) {
        return AppRoutes.login;
      }

      // 已登录但在登录/注册页面，跳转到首页
      if (isLoggedIn && (isLoggingIn || isSigningUp)) {
        return AppRoutes.map;
      }

      return null;
    },
    routes: [
      // Auth routes (outside shell)
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.signUp,
        name: 'signUp',
        builder: (context, state) => const LoginScreen(), // TODO: 替换为注册页面
      ),
      // Main shell with bottom navigation
      // Requirements: 1.1, 1.2, 1.3
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShell(
            currentIndex: navigationShell.currentIndex,
            onTabSelected: (index) {
              navigationShell.goBranch(
                index,
                initialLocation: index == navigationShell.currentIndex,
              );
            },
            child: navigationShell,
          );
        },
        branches: [
          // Map tab
          StatefulShellBranch(
            navigatorKey: _shellNavigatorKey,
            routes: [
              GoRoute(
                path: AppRoutes.map,
                name: 'map',
                builder: (context, state) => const MapScreen(),
              ),
            ],
          ),
          // Devices tab
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.devices,
                name: 'devices',
                builder: (context, state) => const NetworkScreen(),
              ),
            ],
          ),
          // Friends tab
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.friends,
                name: 'friends',
                builder: (context, state) => const FriendsScreen(),
              ),
            ],
          ),
          // Me/Profile tab
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.me,
                name: 'me',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      // Debug route
      GoRoute(
        path: AppRoutes.debug,
        name: 'debug',
        builder: (context, state) => const _DebugScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('Route not found: ${state.uri}')),
    ),
  );
}

class _DebugScreen extends StatelessWidget {
  const _DebugScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Debug')),
      body: const Center(child: Text('Debug Screen')),
    );
  }
}
