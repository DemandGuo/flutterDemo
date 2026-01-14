**项目概要**
- **定位**: Flutter Android-only 演示应用，包含登录流程、主框架、列表/收藏示例。
- **核心模块**: 路由与导航、共享布局、状态管理（Riverpod）、登录用例（分层）。

**架构与技术栈**
- **框架**: Flutter（Material3）。
- **路由**: GoRouter（基于 URL 的声明式导航）。
- **状态管理**: Riverpod Notifier（应用状态、登录状态）。
- **依赖注入**: Riverpod Provider 组合（API → Repository → UseCase → ViewModel）。
- **示例业务**: 单词生成与收藏（english_words），登录流程为本地模拟。

**路由设计**
- **入口与重定向**: [lib/core/routers/app_router.dart](lib/core/routers/app_router.dart)
	- **全局**: 未登录访问非 `/login` 路由会被重定向到 `/login`；已登录访问 `/login` 会被重定向到 `/home`。
	- **Home 父路由**: `path: '/home'` 作为共享布局父级，不再使用父级 redirect；改为配置一个“索引子路由”。
	- **索引子路由（关键修复）**: 访问 `/home` 时直接渲染生成页，无需 redirect。
- **有效子路由**:
	- `/home` 或 `/home/generator` → 生成页：在 [lib/features/app/presentation/generator_page.dart](lib/features/app/presentation/generator_page.dart)
	- `/home/favorites` → 收藏页：在 [lib/features/app/presentation/favorites_page.dart](lib/features/app/presentation/favorites_page.dart)
- **共享布局容器**: [lib/features/app/presentation/home_page.dart](lib/features/app/presentation/home_page.dart)
	- 通过 `HomePage(child: ...)` 承载子页面内容；侧边栏 `NavigationRail` 使用 `GoRouter` 导航。

**应用界面与交互**
- **Home 布局**: [lib/features/app/presentation/home_page.dart](lib/features/app/presentation/home_page.dart)
	- **侧边栏**: `NavigationRail` 两个目的地：Home（生成页）与 Favorites（收藏）。
	- **选中逻辑**: 通过 URL 判定 `selectedIndex`（`_indexFromLocation()` 检查是否包含 `favorites`）。
	- **导航动作**: 点击后调用 `context.go('/home/generator' | '/home/favorites')`。
- **生成页**: [lib/features/app/presentation/generator_page.dart](lib/features/app/presentation/generator_page.dart)
	- **功能**: 生成随机单词、点赞收藏、下一条。
	- **状态**: 读取 `appViewModelProvider` 的 `AppState`，调用 Notifier 的 `getNext()`、`toggleFavorite()`。
- **收藏页**: [lib/features/app/presentation/favorites_page.dart](lib/features/app/presentation/favorites_page.dart)
	- **功能**: 列表展示收藏的单词对。

**状态管理（App）**
- **实体与状态**: [lib/features/app/domain/entities/app_entity.dart](lib/features/app/domain/entities/app_entity.dart)、[lib/features/app/presentation/app_state.dart](lib/features/app/presentation/app_state.dart)
- **视图模型**: [lib/features/app/presentation/app_view_model.dart](lib/features/app/presentation/app_view_model.dart)
	- **职责**: 维护 `current` 与 `favorites`；提供 `getNext()` 与 `toggleFavorite()`。
- **提供者**: [lib/core/di/app_state_providers.dart](lib/core/di/app_state_providers.dart)
	- `appViewModelProvider = NotifierProvider<AppViewModel, AppState>(...)`

**登录模块（演示分层）**
- **UI**: [lib/features/login/presentation/login_page.dart](lib/features/login/presentation/login_page.dart)
	- 点击“登录”会触发用例登录，并通过 `authProvider.notifier.logIn()` 标记为已登录。
- **状态**: [lib/features/login/presentation/login_state.dart](lib/features/login/presentation/login_state.dart)
- **用例**: [lib/features/login/domain/usecases/login_usecase.dart](lib/features/login/domain/usecases/login_usecase.dart)
- **仓库**: [lib/features/login/domain/repositories/auth_repository.dart](lib/features/login/domain/repositories/auth_repository.dart) + 实现 [lib/features/login/data/repositories/auth_repository_impl.dart](lib/features/login/data/repositories/auth_repository_impl.dart)
- **数据源**: [lib/features/login/data/datasources/auth_api.dart](lib/features/login/data/datasources/auth_api.dart)（本地模拟 API）
- **依赖装配**: [lib/core/di/providers.dart](lib/core/di/providers.dart)

**依赖注入（全局）**
- **ProviderScope 包装**: [lib/core/di/app_providers.dart](lib/core/di/app_providers.dart)
	- 在入口将应用包裹于 `ProviderScope`。
- **应用入口**: [lib/main.dart](lib/main.dart)
	- 使用 `AppProviders` 与 `goRouterProvider` 构建 `MaterialApp.router`。
	- 文件中同时保留了基于 `provider` 包的早期示例代码（`MyAppState` 等），与当前 Riverpod 方案并存但不影响新路由流程。

**运行与调试**
- **运行**:
	```bash
	flutter run -d "MI 8 UD"
	```
- **热更新**:
	- `r`: Hot Reload（推荐用于 UI 变更）
	- `R`: Hot Restart（用于路由/依赖变更）
- **DevTools**: 运行期终端会输出 VM Service 与 DevTools 地址，可用于调试性能与内存。

**常见问题与修复**
- **症状**: 点击侧边栏“Favorites”时不跳转，日志显示 `state.matchedLocation: /home`。
- **根因**: 父路由 `/home` 上的 redirect 在其上下文中总是匹配到 `/home`，从而拦截了对子路由 `/home/favorites` 的导航。
- **修复**: 移除父级 redirect，改为在 `/home` 下添加“索引子路由”（`path: ''`）作为默认页。
	- 参考实现: [lib/core/routers/app_router.dart](lib/core/routers/app_router.dart)
	- 好处: 子路由导航不再被拦截，结构更清晰；若未来改为 `ShellRoute` 也同样适用。

**如何扩展一个新页面（示例）**
- **新增路由**: 在 `/home` 的 `routes` 中追加：
	- `path: 'settings'` → `builder: (ctx, st) => HomePage(child: const SettingsPage())`
- **新增页面**: 在 `lib/features/app/presentation/` 下创建 `settings_page.dart`。
- **侧边栏入口**: 在 `HomePage` 的 `NavigationRail.destinations` 中添加条目，并在 `onDestinationSelected` 中调用 `context.go('/home/settings')`。

**下一步建议**
- **统一状态管理**: 清理 `lib/main.dart` 中旧的 `provider` 示例，全部迁移到 Riverpod。
- **认证与路由守卫**: 将 `authProvider` 与持久化结合（如本地存储 token），增强登录态恢复。
- **错误处理与提示**: 登录失败时展示错误信息，完善 UI 提示。

