import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../domain/entities/app_entity.dart';
import '../domain/entities/home_tab.dart';
import 'app_state.dart';

class AppViewModel extends Notifier<AppState> {
  @override
  AppState build() {
    final initialEntity = AppEntity(current: WordPair.random(), favorites: []);
    return AppState(data: initialEntity, currentTab: HomeTab.generator);
  }

  void switchTab(HomeTab tab, BuildContext context) {
    state = state.copyWith(currentTab: tab);
    switch (tab) {
      case HomeTab.generator:
        context.go('/home/generator');
        break;
      case HomeTab.favorites:
        context.go('/home/favorites');
        break;
    }
  }

  void syncTab(HomeTab tab) {
    if (tab != state.currentTab) {
      state = state.copyWith(currentTab: tab);
    }
  }

  void getNext() {
    state = state.copyWith(
      data: AppEntity(
        current: WordPair.random(),
        favorites: state.data.favorites,
      ),
    );
  }

  Future<void> toggleFavorite() async {
    final currentWord = state.data.current;
    final favorites = List<WordPair>.from(state.data.favorites);
    if (favorites.contains(currentWord)) {
      favorites.remove(currentWord);
    } else {
      favorites.add(currentWord);
    }
    state = state.copyWith(
      data: AppEntity(current: currentWord, favorites: favorites),
    );
  }
}
