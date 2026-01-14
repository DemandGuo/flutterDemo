// core/di/app_providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/app/presentation/app_view_model.dart';
import '../../features/app/presentation/app_state.dart';

final appViewModelProvider =
    NotifierProvider<AppViewModel, AppState>(
  AppViewModel.new,
);
