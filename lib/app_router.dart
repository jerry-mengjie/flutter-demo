import 'package:flutter/material.dart'; // 导入 Flutter 基础 UI 库。
import 'package:go_router/go_router.dart'; // 导入 go_router 路由库。

import 'features/home/home_tab_page.dart'; // 导入首页 Tab 页面。
import 'features/network/network_tab_page.dart'; // 导入网络请求演示 Tab 页面。
import 'features/profile/profile_tab_page.dart'; // 导入个人页 Tab 页面。
import 'features/memory_leak/memory_leak_tab_page.dart'; // 导入内存泄露演示 Tab 页面。
import 'features/settings/settings_tab_page.dart'; // 导入设置 Tab 页面。
import 'features/store/store_tab_page.dart'; // 导入 Store 持久化演示 Tab 页面。
import 'shell/main_tab_scaffold.dart'; // 导入底部导航壳页面。

final GoRouter appRouter = GoRouter(
  // 创建全局唯一路由实例。
  initialLocation: '/home', // 设置应用首次进入的初始路由。
  routes: <RouteBase>[
    // 定义根级路由集合。
    StatefulShellRoute.indexedStack(
      // 使用 indexedStack 保留分支状态。
      builder: // 定义壳层路由的构建回调。
          (
            // builder 参数列表开始。
            BuildContext context, // 当前构建上下文。
            GoRouterState state, // 当前路由状态。
            StatefulNavigationShell navigationShell, // 可切换分支的导航壳。
          ) {
            // builder 方法体开始。
            return MainTabScaffold(
              navigationShell: navigationShell,
            ); // 返回带底部导航的壳组件。
          }, // builder 回调结束。
      branches: <StatefulShellBranch>[
        // 定义五个 Tab 分支路由。
        StatefulShellBranch(
          // 定义第一个分支（首页）。
          preload: false, // 关闭预加载以实现按需初始化。
          routes: <RouteBase>[
            // 首页分支下的路由列表。
            GoRoute(
              // 定义首页路由节点。
              path: '/home', // 首页路由路径。
              builder: (BuildContext context, GoRouterState state) {
                // 首页页面构建函数。
                return const HomeTabPage(); // 返回首页 Tab 组件。
              }, // 首页 builder 结束。
            ), // 首页 GoRoute 定义结束。
          ], // 首页分支 routes 结束。
        ), // 首页分支定义结束。
        StatefulShellBranch(
          // 定义第二个分支（我的）。
          preload: false, // 关闭预加载以实现按需初始化。
          routes: <RouteBase>[
            // 我的分支下的路由列表。
            GoRoute(
              // 定义我的路由节点。
              path: '/profile', // 我的路由路径。
              builder: (BuildContext context, GoRouterState state) {
                // 我的页面构建函数。
                return const ProfileTabPage(); // 返回我的 Tab 组件。
              }, // 我的 builder 结束。
            ), // 我的 GoRoute 定义结束。
          ], // 我的分支 routes 结束。
        ), // 我的分支定义结束。
        StatefulShellBranch(
          // 定义第三个分支（网络）。
          preload: false, // 关闭预加载以实现按需初始化。
          routes: <RouteBase>[
            // 网络分支下的路由列表。
            GoRoute(
              // 定义网络路由节点。
              path: '/network', // 网络路由路径。
              builder: (BuildContext context, GoRouterState state) {
                // 网络页面构建函数。
                return const NetworkTabPage(); // 返回网络 Tab 组件。
              }, // 网络 builder 结束。
            ), // 网络 GoRoute 定义结束。
          ], // 网络分支 routes 结束。
        ), // 网络分支定义结束。
        StatefulShellBranch(
          // 定义第四个分支（Store）。
          preload: false, // 关闭预加载以实现按需初始化。
          routes: <RouteBase>[
            // Store 分支下的路由列表。
            GoRoute(
              // 定义 Store 路由节点。
              path: '/store', // Store 路由路径。
              builder: (BuildContext context, GoRouterState state) {
                // Store 页面构建函数。
                return const StoreTabPage(); // 返回 Store Tab 组件。
              }, // Store builder 结束。
            ), // Store GoRoute 定义结束。
          ], // Store 分支 routes 结束。
        ), // Store 分支定义结束。
        StatefulShellBranch(
          // 定义第五个分支（内存泄露）。
          preload: false, // 关闭预加载以实现按需初始化。
          routes: <RouteBase>[
            // 内存泄露分支下的路由列表。
            GoRoute(
              // 定义内存泄露路由节点。
              path: '/memory-leak', // 内存泄露路由路径。
              builder: (BuildContext context, GoRouterState state) {
                // 内存泄露页面构建函数。
                return const MemoryLeakTabPage(); // 返回内存泄露 Tab 组件。
              }, // 内存泄露 builder 结束。
            ), // 内存泄露 GoRoute 定义结束。
          ], // 内存泄露分支 routes 结束。
        ), // 内存泄露分支定义结束。
        StatefulShellBranch(
          // 定义第六个分支（设置）。
          preload: false, // 关闭预加载以实现按需初始化。
          routes: <RouteBase>[
            // 设置分支下的路由列表。
            GoRoute(
              // 定义设置路由节点。
              path: '/settings', // 设置路由路径。
              builder: (BuildContext context, GoRouterState state) {
                // 设置页面构建函数。
                return const SettingsTabPage(); // 返回设置 Tab 组件。
              }, // 设置 builder 结束。
            ), // 设置 GoRoute 定义结束。
          ], // 设置分支 routes 结束。
        ), // 设置分支定义结束。
      ], // 分支列表定义结束。
    ), // StatefulShellRoute 配置结束。
  ], // 根路由集合结束。
); // appRouter 实例创建结束。
