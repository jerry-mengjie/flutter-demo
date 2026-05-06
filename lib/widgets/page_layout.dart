import 'package:flutter/material.dart'; // 导入 Material 组件库。

class PageLayout extends StatelessWidget {
  // 定义通用页面布局组件。
  const PageLayout({
    // 声明常量构造函数。
    super.key, // 接收可选的组件 Key。
    required this.title, // 要求外部传入页面标题。
    required this.child, // 要求外部传入页面主体内容。
  }); // 构造函数结束。

  final String title; // 保存页面标题文本。
  final Widget child; // 保存页面主体组件。

  @override // 重写 build 方法。
  Widget build(BuildContext context) {
    // 根据上下文构建页面结构。
    return Scaffold(
      // 提供标准页面骨架。
      appBar: AppBar(
        // 构建页面顶部导航栏。
        title: Text(title), // 显示传入的标题。
      ), // AppBar 构建结束。
      body: SafeArea(
        // 使用安全区域避免内容被系统 UI 遮挡。
        child: child, // 渲染外部传入的主体内容。
      ), // SafeArea 构建结束。
    ); // Scaffold 构建结束。
  } // build 方法结束。
} // PageLayout 类结束。
