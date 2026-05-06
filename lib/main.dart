import 'package:flutter/material.dart'; // 导入 Flutter 的 Material 组件库。

void main() {
  // 应用入口函数。
  runApp(const MyApp()); // 启动应用，并挂载根组件 MyApp。
} // main 函数结束。

class MyApp extends StatelessWidget {
  // 定义应用根组件，且为无状态组件。
  const MyApp({super.key}); // 构造函数，接收可选 key。

  @override
  // 重写 build 方法，返回组件树。
  Widget build(BuildContext context) {
    // 根据上下文构建 UI。
    return MaterialApp(
      // 返回一个 Material 风格应用。
      title: 'Flutter Demo', // 应用标题（任务管理器等处可能显示）。
      theme: ThemeData(
        // 配置全局主题。
        colorScheme: ColorScheme.fromSeed(
          // 通过种子色生成一套配色。
          seedColor: Colors.deepPurple, // 设置主题种子颜色为深紫色。
        ), // 结束 colorScheme 配置。
      ), // 结束 theme 配置。
      home: const MyHomePage(title: 'Flutter Demo Home Page'), // 设置首页组件。
    ); // 结束 MaterialApp。
  } // build 方法结束。
} // MyApp 类结束。

class MyHomePage extends StatefulWidget {
  // 定义首页组件，为有状态组件。
  const MyHomePage({super.key, required this.title}); // 构造函数，title 必填。

  final String title; // 保存页面标题。

  @override
  // 重写 createState 方法，创建状态对象。
  State<MyHomePage> createState() => _MyHomePageState(); // 绑定状态类。
} // MyHomePage 类结束。

class _MyHomePageState extends State<MyHomePage> {
  // 首页状态类，负责管理可变数据。
  int _counter = 0; // 计数器初始值为 0。

  void _incrementCounter() {
    // 定义点击按钮后的计数逻辑。
    setState(() {
      // 通知框架状态变化并触发重建。
      _counter++; // 计数器加 1。
    }); // setState 结束。
  } // _incrementCounter 方法结束。

  @override
  // 重写 build 方法，渲染页面。
  Widget build(BuildContext context) {
    // 根据当前状态构建界面。
    return Scaffold(
      // 使用 Scaffold 提供标准页面结构。
      appBar: AppBar(
        // 顶部导航栏。
        backgroundColor: Theme.of(context).colorScheme.inversePrimary, // 设置 AppBar 背景色。
        title: Text(widget.title), // 显示从组件传入的标题。
      ), // AppBar 结束。
      body: Center(
        // 页面主体居中布局。
        child: Column(
          // 使用竖向布局放置多个子组件。
          mainAxisAlignment: MainAxisAlignment.center, // 在主轴（垂直方向）居中。
          children: [
            // 子组件列表开始。
            const Text('You have pushed the button this many times:'), // 提示文本。
            Text(
              // 显示动态计数值。
              '$_counter', // 将计数器转换为文本。
              style: Theme.of(context).textTheme.headlineMedium, // 使用中号标题样式。
            ), // 计数文本结束。
          ], // children 列表结束。
        ), // Column 结束。
      ), // body 结束。
      floatingActionButton: FloatingActionButton(
        // 右下角悬浮按钮。
        onPressed: _incrementCounter, // 点击时执行计数加一。
        tooltip: 'Increment', // 长按提示文本。
        child: const Icon(Icons.add), // 按钮图标为加号。
      ), // FloatingActionButton 结束。
    ); // Scaffold 结束。
  } // build 方法结束。
} // _MyHomePageState 类结束。
