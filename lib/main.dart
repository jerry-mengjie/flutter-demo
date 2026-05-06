import 'package:flutter/material.dart'; // 导入 Material 组件库。

import 'app_router.dart'; // 导入全局路由配置。

void main() {
  // 应用入口函数。
  runApp(const MyApp()); // 挂载根组件并启动应用。
} // main 函数结束。

class MyApp extends StatelessWidget {
  // 应用根组件定义。
  const MyApp({super.key}); // 根组件构造函数。

  @override // 重写构建方法。
  Widget build(BuildContext context) {
    // 构建应用顶层 Widget。
    return MaterialApp.router(
      // 使用 Router 版本的 MaterialApp。
      title: 'Flutter Demo', // 设置应用标题。
      theme: ThemeData(
        // 配置应用主题。
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ), // 使用种子色生成配色方案。
      ), // ThemeData 配置结束。
      routerConfig: appRouter, // 注入 go_router 的路由配置。
    ); // MaterialApp.router 构建结束。
  } // build 方法结束。
} // MyApp 类定义结束。
