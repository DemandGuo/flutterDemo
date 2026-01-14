import '../domain/entities/app_entity.dart';
import '../domain/entities/home_tab.dart';

class AppState {
  final AppEntity data;
  final HomeTab currentTab;

  AppState({required this.data, required this.currentTab});

  AppState copyWith({AppEntity? data, HomeTab? currentTab}) {
    return AppState(
      data: data ?? this.data,
      currentTab: currentTab ?? this.currentTab,
    );
  }
}
