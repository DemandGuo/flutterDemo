import 'package:demo_android_only_app/core/auth/auth_provider.dart';
import 'package:demo_android_only_app/features/app/presentation/favorites_page.dart';
import 'package:demo_android_only_app/features/app/presentation/generator_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/app/domain/entities/home_tab.dart';
import '../../features/app/presentation/home_page.dart';
import '../../features/login/presentation/login_page.dart';
import '../di/app_state_providers.dart';
import '../../features/app/presentation/generator_detail_page.dart';

// Make sure HomePage is defined to accept Widget as child parameter

final goRouterProvider = Provider<GoRouter>((ref) {
  final _rootNavigatorKey = GlobalKey<NavigatorState>();

  final authState = ref.watch(
    authProvider,
  ); // Placeholder for actual auth state

  return GoRouter(
    initialLocation: '/login',
    navigatorKey: _rootNavigatorKey,
    redirect: (context, state) {
      // Here you can add logic to redirect based on authentication
      final loggedIn = authState.isLoggedIn; // Replace with actual auth check
      final loggingIn = state.matchedLocation == '/login';
      if (!loggedIn && !loggingIn) {
        return '/login';
      }

      if (loggedIn && loggingIn) {
        print('User is logged in, redirecting to home');
        return '/home/generator';
      }
      return null; // No redirection
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      // 版本一
      // GoRoute(
      //   path: '/home',
      //   builder: (context, state) => const SizedBox.shrink(),
      //   routes: [
      //     // Index route: visiting /home shows generator by default
      //     GoRoute(
      //       path: '/',
      //       builder: (context, state) => HomePage(child: const GeneratorPage()),
      //     ),
      //     GoRoute(
      //       path: 'generator',
      //       builder: (context, state) => HomePage(child: const GeneratorPage()),
      //     ),
      //     GoRoute(
      //       path: 'favorites',
      //       builder: (context, state) => HomePage(child: const FavoritesPage()),
      //     ),
      //   ],
      // ),
      // 版本二
      // ShellRoute(
      //   builder: (context, state, child) {
      //     final notifier = ProviderScope.containerOf(
      //       context,
      //     ).read(appViewModelProvider.notifier);

      //     if (state.matchedLocation.contains('favorites')) {
      //       notifier.syncTab(HomeTab.favorites);
      //     } else {
      //       notifier.syncTab(HomeTab.generator);
      //     }
      //     return HomePage(child: child);
      //   },
      //   routes: [
      //     GoRoute(
      //       path: '/home/generator',
      //       builder: (context, state) => const GeneratorPage(),
      //     ),
      //     GoRoute(
      //       path: '/home/favorites',
      //       builder: (context, state) => const FavoritesPage(),
      //     ),
      //   ],
      // ),
      // 版本三
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            HomePage(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home/generator',
                builder: (context, state) => const GeneratorPage(),
                // routes: [
                //   GoRoute(
                //     path: 'detail',
                //     builder: (_, _) => const GeneratorDetailPage(),
                //   ),
                // ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home/favorites',
                builder: (context, state) => const FavoritesPage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/generator/detail',
        builder: (context, state) => const GeneratorDetailPage(),
      ),
    ],
  );
});

// class AppRouter {
//   static const String login = '/login';
//   // static final routes = {
//   //   login: (context) => const LoginPage(),
//   // };
//   static final router = GoRouter(
//     initialLocation: login,

//     routes: [
//       GoRoute(path: login, builder: (context, state) => const LoginPage()),
//     ],
//   );
// }

//  static final router = GoRouter(
//     initialLocation: '/login',
//     routes: [
//       GoRoute(
//         path: login,
//         builder: (context, state) => const LoginPage(),
//       ),
//     ],
//   );
