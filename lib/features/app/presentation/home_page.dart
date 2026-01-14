import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/app_state_providers.dart';
import '../domain/entities/home_tab.dart';

class HomePage extends ConsumerWidget {
  final Widget? child;
  final StatefulNavigationShell? navigationShell;
  const HomePage({super.key, this.child, required this.navigationShell});

  // 版本二 底部导航栏
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appViewModelProvider);
    final notifier = ref.read(appViewModelProvider.notifier);

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell!.currentIndex,
        onTap: (index) => {
          navigationShell!.goBranch(
            index,
            initialLocation: index == navigationShell!.currentIndex,
          ),
          // notifier.switchTab(
          //   value == 0 ? HomeTab.generator : HomeTab.favorites,
          //   context,
          // ),
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }

  /*** 版本一 侧边栏导航
   * 
   * 
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          body: Row(
            children: [
              SafeArea(
                child: NavigationRail(
                  extended: constraints.maxWidth >= 600,
                  selectedIndex: _indexFromLocation(context),
                  onDestinationSelected: (index) {
                    print('Selected index: $index');
                    if (index == 0) {
                      context.go('/home/generator');
                    } else {
                      print('Navigating to favorites');
                      context.go('/home/favorites');
                    }
                  },
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home),
                      label: Text('Home'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.favorite),
                      label: Text('Favorites'),
                    ),
                  ],
                  // selectedIndex and onDestinationSelected should be managed by parent
                ),
              ),
              Expanded(
                child: Container(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  child: child,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
**/
  int _indexFromLocation(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    return location.contains('favorites') ? 1 : 0;
  }
}
