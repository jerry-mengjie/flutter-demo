import 'package:flutter/material.dart'; // 导入 Material 组件库。
import 'package:flutter_localizations/flutter_localizations.dart'; // 导入 Flutter 内置国际化委托。
import 'package:flutter_riverpod/flutter_riverpod.dart'; // 导入 Riverpod 根作用域组件。
import 'package:mmkv/mmkv.dart'; // 导入 MMKV 初始化能力。

import 'app_settings.dart'; // 导入全局应用设置状态。
import 'app_router.dart'; // 导入全局路由配置。
import 'l10n/app_strings.dart'; // 导入应用文案工具。
import 'widgets/global_loading_overlay.dart'; // 导入全局 loading 覆盖层组件。

Future<void> main() async {
  // 应用入口函数。
  WidgetsFlutterBinding.ensureInitialized(); // 确保 Flutter 引擎初始化完成后再执行异步插件调用。
  await MMKV.initialize(); // 在应用启动时初始化 MMKV 持久化存储。
  runApp(const ProviderScope(child: MyApp())); // 挂载 ProviderScope 与根组件并启动应用。
} // main 函数结束。

class MyApp extends StatelessWidget {
  // 应用根组件定义。
  const MyApp({super.key}); // 根组件构造函数。

  @override // 重写构建方法。
  Widget build(BuildContext context) {
    // 构建应用顶层 Widget。
    return AnimatedBuilder(
      // 监听设置变化并整体刷新应用配置。
      animation: appSettings, // 绑定全局设置监听源。
      builder: (BuildContext context, Widget? child) {
        // 根据最新设置重建 MaterialApp。
        return MaterialApp.router(
          // 使用 Router 版本的 MaterialApp。
          title: AppStrings.fromLocale(
            appSettings.locale,
          ).tr('app.title'), // 设置应用标题文案。
          theme: ThemeData(
            // 配置浅色主题（白色系）。
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
            scaffoldBackgroundColor: Colors.white,
          ), // 浅色主题配置结束。
          darkTheme: ThemeData(
            // 配置深色主题（黑色系）。
            colorScheme: ColorScheme.fromSeed(
              brightness: Brightness.dark,
              seedColor: Colors.black,
            ),
            scaffoldBackgroundColor: Colors.black,
          ), // 深色主题配置结束。
          themeMode: appSettings.themeMode, // 根据设置应用当前主题模式。
          locale: appSettings.locale, // 根据设置应用当前语言环境。
          supportedLocales: const <Locale>[
            // 声明支持的语言环境列表。
            Locale('zh'), // 支持中文。
            Locale('en'), // 支持英文。
          ], // 支持语言列表结束。
          localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
            // 声明 Flutter 内置国际化委托。
            GlobalMaterialLocalizations.delegate, // Material 组件国际化支持。
            GlobalWidgetsLocalizations.delegate, // Widgets 层国际化支持。
            GlobalCupertinoLocalizations.delegate, // Cupertino 组件国际化支持。
          ], // 国际化委托列表结束。
          routerConfig: appRouter, // 注入 go_router 的路由配置。
          builder: (BuildContext context, Widget? child) {
            // 为所有路由页面统一注入全局 loading 层。
            if (child == null) {
              // child 为空时返回空组件避免空指针。
              return const SizedBox.shrink(); // 直接返回空视图。
            } // child 判空分支结束。
            return GlobalLoadingOverlay(
              child: child,
            ); // 包裹路由页面并开启全局 loading 监听。
          }, // builder 配置结束。
        ); // MaterialApp.router 构建结束。
      }, // AnimatedBuilder builder 回调结束。
    ); // AnimatedBuilder 构建结束。
  } // build 方法结束。
} // MyApp 类定义结束。
