import 'package:flutter/material.dart'; // 导入 Material 组件库。
import 'package:webview_flutter/webview_flutter.dart'; // 导入 WebView Flutter 插件。

import '../../l10n/app_strings.dart'; // 导入应用文案工具。
import '../../widgets/page_layout.dart'; // 导入通用页面布局组件。

class ProfileTabPage extends StatefulWidget {
  // 定义“我的”Tab 页面组件（WebView 版本）。
  const ProfileTabPage({super.key}); // 组件构造函数。

  @override // 重写 createState 方法。
  State<ProfileTabPage> createState() => _ProfileTabPageState(); // 绑定状态类。
} // ProfileTabPage 组件结束。

class _ProfileTabPageState extends State<ProfileTabPage> {
  // 定义“我的”页面状态类。
  static const String _profileUrl = 'https://m.baidu.com/'; // 定义需要加载的网页地址。
  late final WebViewController _controller; // 保存 WebView 控制器实例。
  bool _isLoading = true; // 记录页面是否处于加载中状态。

  @override // 重写 initState 生命周期。
  void initState() {
    // 初始化 WebView 控制器并发起页面加载。
    super.initState(); // 调用父类初始化逻辑。
    _controller =
        WebViewController() // 创建 WebView 控制器。
          ..setJavaScriptMode(JavaScriptMode.unrestricted) // 允许网页执行 JavaScript。
          ..setNavigationDelegate(
            NavigationDelegate(
              onPageStarted: (String url) {
                // 网页开始加载时更新 loading 状态。
                if (!mounted) {
                  // 组件已销毁时不再更新状态。
                  return; // 结束回调。
                } // mounted 守卫分支结束。
                setState(() {
                  // 触发界面刷新显示进度条。
                  _isLoading = true; // 标记当前处于加载中。
                }); // setState 调用结束。
              }, // onPageStarted 回调结束。
              onPageFinished: (String url) {
                // 网页加载完成时关闭 loading 状态。
                if (!mounted) {
                  // 组件已销毁时不再更新状态。
                  return; // 结束回调。
                } // mounted 守卫分支结束。
                setState(() {
                  // 触发界面刷新隐藏进度条。
                  _isLoading = false; // 标记当前已加载完成。
                }); // setState 调用结束。
              }, // onPageFinished 回调结束。
              onWebResourceError: (WebResourceError error) {
                // 网页加载失败时也要关闭 loading 状态。
                if (!mounted) {
                  // 组件已销毁时不再更新状态。
                  return; // 结束回调。
                } // mounted 守卫分支结束。
                setState(() {
                  // 触发界面刷新隐藏进度条。
                  _isLoading = false; // 标记当前已结束加载流程。
                }); // setState 调用结束。
              }, // onWebResourceError 回调结束。
            ), // NavigationDelegate 配置结束。
          )
          ..loadRequest(Uri.parse(_profileUrl)); // 加载目标网页地址。
  } // initState 方法结束。

  @override // 重写 build 方法。
  Widget build(BuildContext context) {
    // 构建“我的”页面 UI（内嵌 WebView）。
    final AppStrings strings = AppStrings.of(context); // 获取当前语言对应文案。
    return PageLayout(
      // 使用统一页面布局包裹内容。
      title: strings.tr('profile.title'), // 设置页面标题。
      child: Column(
        // 使用纵向布局放置进度条与 WebView。
        children: <Widget>[
          if (_isLoading) const LinearProgressIndicator(), // 网页加载时显示顶部进度条。
          Expanded(
            child: WebViewWidget(
              key: const Key('profile-webview'), // 添加 WebView 测试定位 Key。
              controller: _controller, // 绑定页面控制器。
            ), // WebViewWidget 构建结束。
          ), // Expanded 构建结束。
        ], // children 列表结束。
      ), // Column 构建结束。
    ); // PageLayout 构建结束。
  } // build 方法结束。
} // _ProfileTabPageState 类结束。
