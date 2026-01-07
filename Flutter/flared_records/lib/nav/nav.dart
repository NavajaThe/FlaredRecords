// lib/nav/nav.dart

import 'package:flared_records/nav/main_layout.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pocketbase/pocketbase.dart';

// Screens
import 'package:flared_records/screens/auth/login.dart';
import 'package:flared_records/screens/auth/first_auth.dart';
import 'package:flared_records/screens/error/api_error.dart';
import 'package:flared_records/screens/error/not_found_page.dart';
import 'package:flared_records/screens/records/records_panel.dart';
import 'package:flared_records/screens/dashboard/dashboard_page.dart';
import 'package:flared_records/screens/providers/providers_panel.dart';
import 'package:flared_records/screens/logs/logs_panel.dart';
import 'package:flared_records/screens/users/users_panel.dart';
import 'package:flared_records/screens/profile/profile_page.dart';

import 'package:flared_records/miscellaneous/services/api_service.dart';

class AuthListenable extends ChangeNotifier {
  AuthListenable(AuthStore store) {
    store.onChange.listen((_) => notifyListeners());
  }
}

class AppRouter {
  final PocketBase pb;
  late final GoRouter router;
  late final AuthListenable _authListenable;

  AppRouter(this.pb) {
    _authListenable = AuthListenable(pb.authStore);

    router = GoRouter(
      refreshListenable: _authListenable,
      initialLocation: '/',
      routes: <RouteBase>[
        GoRoute(
          path: '/login',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const SelectionArea(child: LoginPage()),
          ),
        ),
        GoRoute(
          path: '/first_auth',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const SelectionArea(child: FirstAuthPage()),
          ),
        ),
        GoRoute(
          path: '/api_error',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const SelectionArea(child: ApiErrorScreen()),
          ),
        ),
        ShellRoute(
          builder: (context, state, child) => MainLayout(child: child),
          routes: [
            GoRoute(
              path: '/profile', 
              pageBuilder: (context, state) => NoTransitionPage(key: state.pageKey, child: const ProfilePage())
            ),
            GoRoute(
              path: '/', 
              pageBuilder: (context, state) => NoTransitionPage(key: state.pageKey, child: const DashboardPage())
            ),
            GoRoute(
              path: '/records', 
              pageBuilder: (context, state) => NoTransitionPage(key: state.pageKey, child: const RecordsPanel())
            ),
            GoRoute(
              path: '/providers', 
              pageBuilder: (context, state) => NoTransitionPage(key: state.pageKey, child: const ProvidersPanel())
            ),
            GoRoute(
              path: '/logs', 
              pageBuilder: (context, state) => NoTransitionPage(key: state.pageKey, child: const LogsPanel())
            ),
            GoRoute(
              path: '/users', 
              pageBuilder: (context, state) => NoTransitionPage(key: state.pageKey, child: const UsersPanel())
            ),
          ],
        )
      ],
      redirect: (BuildContext context, GoRouterState state) async {
        try {
          final status = await getAppStatusAndConfig(); 
          if (!(status['api_running'] ?? false)) return '/api_error';

          final bool setupFinished = status['is_setup_complete'] == true;
          final bool loggedIn = pb.authStore.isValid;
          final String location = state.uri.toString();

          if (!setupFinished) {
            return location == '/first_auth' ? null : '/first_auth';
          } else if (location == '/first_auth') {
            return loggedIn ? '/' : '/login';
          }

          if (!loggedIn && location != '/login') {
            pb.authStore.clear(); 
            return '/login';
          }
          
          if (loggedIn && location == '/login') return '/';

          return null;
        } catch (e) {
          debugPrint("Router Redirect Error: $e");
          return '/api_error';
        }
      },
      errorBuilder: (context, state) => const NotFoundPage(),
    );
  }
}