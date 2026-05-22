import 'package:flutter/material.dart'; // 导入 Material 组件。
import 'package:go_router/go_router.dart'; // 导入 go_router 导航类型。

import '../l10n/app_strings.dart'; // 导入应用文案工具。

class MainTabScaffold extends StatelessWidget {
  // 定义主 Tab 壳组件。
  const MainTabScaffold({
    super.key,
    required this.navigationShell,
  }); // 构造函数注入导航壳。

  final StatefulNavigationShell navigationShell; // 保存当前 shell 的导航状态。

  void _onTap(int index) {
    // 处理底部 Tab 点击事件。
    navigationShell.goBranch(
      // 跳转到目标分支。
      index, // 目标分支索引。
      initialLocation:
          index == navigationShell.currentIndex, // 点击当前 Tab 时回到分支初始路由。
    ); // goBranch 调用结束。
  } // _onTap 方法结束。

  @override // 重写 build 方法。
  Widget build(BuildContext context) {
    // 构建壳页面布局。
    final AppStrings strings = AppStrings.of(context); // 获取当前语言对应文案。
    return Scaffold(
      // 使用 Scaffold 作为页面框架。
      body: navigationShell, // 页面主体由当前分支页面承载。
      bottomNavigationBar: NavigationBar(
        // 底部导航栏组件。
        selectedIndex: navigationShell.currentIndex, // 当前选中的 Tab 索引。
        onDestinationSelected: _onTap, // 点击目标后的回调方法。
        destinations: <NavigationDestination>[
          // 定义所有 Tab 目的地并支持国际化文案。
          NavigationDestination(
            // 首页目的地配置。
            icon: Icon(Icons.home_outlined), // 首页未选中图标。
            selectedIcon: Icon(Icons.home), // 首页选中图标。
            label: strings.tr('home.title'), // 首页标签文本。
          ), // 首页目的地结束。
          NavigationDestination(
            // 我的目的地配置。
            icon: Icon(Icons.person_outline), // 我的未选中图标。
            selectedIcon: Icon(Icons.person), // 我的选中图标。
            label: strings.tr('profile.title'), // 我的标签文本。
          ), // 我的目的地结束。
          NavigationDestination(
            // 网络目的地配置。
            icon: Icon(Icons.cloud_outlined), // 网络未选中图标。
            selectedIcon: Icon(Icons.cloud), // 网络选中图标。
            label: strings.tr('network.title'), // 网络标签文本。
          ), // 网络目的地结束。
          NavigationDestination(
            // Store 目的地配置。
            icon: Icon(Icons.storage_outlined), // Store 未选中图标。
            selectedIcon: Icon(Icons.storage), // Store 选中图标。
            label: strings.tr('store.title'), // Store 标签文本。
          ), // Store 目的地结束。
          NavigationDestination(
            // 内存泄露目的地配置。
            icon: Icon(Icons.bug_report_outlined), // 内存泄露未选中图标。
            selectedIcon: Icon(Icons.bug_report), // 内存泄露选中图标。
            label: strings.tr('memoryLeak.title'), // 内存泄露标签文本。
          ), // 内存泄露目的地结束。
          NavigationDestination(
            // 设置目的地配置。
            icon: Icon(Icons.settings_outlined), // 设置未选中图标。
            selectedIcon: Icon(Icons.settings), // 设置选中图标。
            label: strings.tr('setting.title'), // 设置标签文本。
          ), // 设置目的地结束。
        ], // destinations 列表结束。
      ), // NavigationBar 配置结束。
    ); // Scaffold 构建结束。
  } // build 方法结束。
} // MainTabScaffold 类结束。
