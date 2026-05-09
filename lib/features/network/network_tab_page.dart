import 'package:dio/dio.dart'; // 导入 Dio 响应与异常类型。
import 'package:flutter/material.dart'; // 导入 Flutter Material 组件。

import '../../l10n/app_strings.dart'; // 导入多语言文案工具。
import '../../network/app_http_client.dart'; // 导入全局 HTTP 客户端。
import '../../network/http_request_config.dart'; // 导入请求配置模型。
import '../../widgets/page_layout.dart'; // 导入统一页面布局组件。

class NetworkTabPage extends StatefulWidget {
  // 定义网络请求演示 Tab 页面。
  const NetworkTabPage({super.key}); // 页面构造函数。

  @override // 重写 createState 方法。
  State<NetworkTabPage> createState() => _NetworkTabPageState(); // 绑定状态类。
} // NetworkTabPage 组件结束。

class _NetworkTabPageState extends State<NetworkTabPage> {
  // 定义网络请求页面的状态管理类。
  bool _showLoading = true; // 保存“显示 loading”配置开关状态。
  bool _showError = true; // 保存“显示错误处理”配置开关状态。
  bool _enableDedupe = true; // 保存“同请求去重”配置开关状态。
  String _resultText = '-'; // 保存请求结果文本用于界面展示。

  AppHttpClient get _httpClient => AppHttpClient.instance; // 获取全局 HTTP 客户端单例。

  @override // 重写 initState 生命周期。
  void initState() {
    // 页面初始化时注册全局错误监听。
    super.initState(); // 调用父类初始化逻辑。
    _httpClient.latestError.addListener(_onGlobalErrorChanged); // 监听统一错误消息变化。
  } // initState 方法结束。

  @override // 重写 dispose 生命周期。
  void dispose() {
    // 页面销毁时移除全局监听防止内存泄漏。
    _httpClient.latestError.removeListener(_onGlobalErrorChanged); // 卸载错误监听回调。
    super.dispose(); // 调用父类释放逻辑。
  } // dispose 方法结束。

  HttpRequestConfig get _requestConfig {
    // 根据当前开关状态组装请求配置。
    return HttpRequestConfig(
      showLoading: _showLoading,
      showError: _showError,
      enableDedupe: _enableDedupe,
    ); // 返回供本次请求使用的配置对象。
  } // _requestConfig 计算属性结束。

  Future<void> _sendSingleRequest() async {
    // 发送单次 GET 请求并展示结果。
    _httpClient.clearLatestError(); // 请求前清空历史错误消息。
    setState(() {
      // 先更新页面状态为加载中提示。
      _resultText = 'Requesting /todos/1 ...'; // 显示请求开始文本。
    }); // setState 更新结束。
    try {
      // 执行网络请求并捕获异常。
      final Response<dynamic> response = await _httpClient.get(
        '/todos/1',
        config: _requestConfig,
      ); // 请求示例接口。
      setState(() {
        // 请求成功后更新结果文本。
        _resultText = response.data.toString(); // 展示原始响应内容。
      }); // setState 更新结束。
    } on DioException catch (error) {
      // 捕获 Dio 异常并显示本地错误信息。
      setState(() {
        // 更新页面中的错误输出区域。
        _resultText = 'Request failed: ${error.message}'; // 展示错误文本。
      }); // setState 更新结束。
    } // try-catch 结束。
  } // _sendSingleRequest 方法结束。

  Future<void> _sendDuplicateRequests() async {
    // 并发发送两次同请求用于验证去重能力。
    _httpClient.clearLatestError(); // 请求前清空历史错误消息。
    setState(() {
      // 更新页面状态提示测试开始。
      _resultText = 'Sending duplicated requests ...'; // 展示并发请求提示文案。
    }); // setState 更新结束。
    try {
      // 并发发起两次完全相同的请求。
      final List<Response<dynamic>> responses =
          await Future.wait(<Future<Response<dynamic>>>[
            _httpClient.get('/todos/2', config: _requestConfig),
            _httpClient.get('/todos/2', config: _requestConfig),
          ]); // 去重开启时第二个请求会被拦截。
      setState(() {
        // 两次请求均成功时展示组合结果。
        _resultText = responses
            .map((Response<dynamic> item) => item.data)
            .join('\n---\n'); // 合并响应文本。
      }); // setState 更新结束。
    } on DioException catch (error) {
      // 捕获并发场景中的异常结果。
      setState(() {
        // 将异常文本展示在页面中。
        _resultText = 'Duplicate test failed: ${error.message}'; // 展示并发错误信息。
      }); // setState 更新结束。
    } // try-catch 结束。
  } // _sendDuplicateRequests 方法结束。

  void _onGlobalErrorChanged() {
    // 统一错误变化时在页面上弹出提示。
    final String? message = _httpClient.latestError.value; // 读取当前错误消息。
    if (!mounted || message == null || message.isEmpty) {
      // 页面不可用或无消息时直接跳过。
      return; // 结束回调。
    } // 守卫条件分支结束。
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message))); // 使用 SnackBar 展示全局错误处理结果。
  } // _onGlobalErrorChanged 方法结束。

  @override // 重写 build 方法。
  Widget build(BuildContext context) {
    // 构建网络演示页 UI。
    final AppStrings strings = AppStrings.of(context); // 获取当前语言文案实例。
    return PageLayout(
      // 使用统一页面布局。
      title: strings.tr('network.title'), // 设置页面标题。
      child: ListView(
        // 使用滚动列表承载控制项和输出内容。
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ), // 设置内容边距。
        children: <Widget>[
          SwitchListTile(
            // 配置是否显示 loading。
            title: Text(strings.tr('network.showLoadingTitle')), // 开关标题。
            subtitle: Text(strings.tr('network.showLoadingSubtitle')), // 开关说明。
            value: _showLoading, // 绑定开关状态。
            onChanged: (bool value) {
              // 更新 loading 配置状态。
              setState(() {
                _showLoading = value; // 保存新的 loading 配置。
              }); // setState 更新结束。
            }, // onChanged 回调结束。
          ), // loading 开关结束。
          SwitchListTile(
            // 配置是否展示统一错误处理。
            title: Text(strings.tr('network.showErrorTitle')), // 开关标题。
            subtitle: Text(strings.tr('network.showErrorSubtitle')), // 开关说明。
            value: _showError, // 绑定开关状态。
            onChanged: (bool value) {
              // 更新错误处理配置状态。
              setState(() {
                _showError = value; // 保存新的错误处理配置。
              }); // setState 更新结束。
            }, // onChanged 回调结束。
          ), // 错误处理开关结束。
          SwitchListTile(
            // 配置是否开启同请求去重。
            title: Text(strings.tr('network.enableDedupeTitle')), // 开关标题。
            subtitle: Text(strings.tr('network.enableDedupeSubtitle')), // 开关说明。
            value: _enableDedupe, // 绑定开关状态。
            onChanged: (bool value) {
              // 更新去重配置状态。
              setState(() {
                _enableDedupe = value; // 保存新的去重配置。
              }); // setState 更新结束。
            }, // onChanged 回调结束。
          ), // 去重开关结束。
          const SizedBox(height: 8), // 设置按钮区域上边距。
          FilledButton(
            // 单次请求按钮。
            onPressed: _sendSingleRequest, // 点击发送单次请求。
            child: Text(strings.tr('network.sendSingleRequestButton')), // 按钮文本。
          ), // 单次请求按钮结束。
          const SizedBox(height: 8), // 设置按钮间距。
          FilledButton.tonal(
            // 并发重复请求按钮。
            onPressed: _sendDuplicateRequests, // 点击发送重复请求。
            child: Text(
              strings.tr('network.sendDuplicateRequestButton'),
            ), // 按钮文本。
          ), // 并发重复请求按钮结束。
          const SizedBox(height: 12), // 设置状态区域间距。
          ValueListenableBuilder<int>(
            // 监听全局 loading 计数变化。
            valueListenable: _httpClient.loadingCount, // 绑定 loading 计数监听源。
            builder: (BuildContext context, int loadingCount, Widget? child) {
              // 根据 loading 计数绘制状态提示。
              final bool isLoading = loadingCount > 0; // 判断当前是否处于加载中。
              return ListTile(
                // 使用列表项展示 loading 状态。
                leading: Icon(
                  isLoading ? Icons.sync : Icons.check_circle_outline,
                ), // 根据状态切换图标。
                title: Text(
                  isLoading
                      ? strings.tr('network.loading')
                      : strings.tr('network.idle'),
                ), // 根据状态展示文本。
                subtitle: Text('loadingCount = $loadingCount'), // 显示当前计数值。
              ); // 返回 loading 状态组件。
            }, // builder 回调结束。
          ), // loading 状态监听组件结束。
          const Divider(), // 分隔状态区与结果区。
          Text(
            strings.tr('network.resultTitle'),
            style: Theme.of(context).textTheme.titleMedium,
          ), // 显示结果区标题。
          const SizedBox(height: 8), // 设置标题与内容间距。
          SelectableText(_resultText), // 可复制展示请求结果文本。
        ], // children 列表结束。
      ), // ListView 构建结束。
    ); // PageLayout 构建结束。
  } // build 方法结束。
} // _NetworkTabPageState 类结束。
