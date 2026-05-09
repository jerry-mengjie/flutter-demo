import 'package:dio/dio.dart'; // 导入 Dio 核心网络库。
import 'package:flutter/foundation.dart'; // 导入 ValueNotifier 与 debugPrint。

import 'http_request_config.dart'; // 导入单次请求配置模型。

class AppHttpClient {
  // 定义应用级 HTTP 客户端封装。
  AppHttpClient._internal() {
    // 私有构造函数中完成 Dio 初始化。
    _dio = Dio(
      BaseOptions(
        baseUrl: 'https://jsonplaceholder.typicode.com',
        connectTimeout: const Duration(seconds: 8),
        receiveTimeout: const Duration(seconds: 8),
      ),
    ); // 创建 Dio 并设置基础请求参数。
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: _handleRequest,
        onResponse: _handleResponse,
        onError: _handleError,
      ),
    ); // 注册全局拦截器以统一处理请求生命周期。
  } // 私有构造函数结束。

  static final AppHttpClient instance = AppHttpClient._internal(); // 暴露全局单例实例。
  late final Dio _dio; // 保存内部 Dio 实例。
  final ValueNotifier<int> loadingCount = ValueNotifier<int>(
    0,
  ); // 通过计数器暴露全局 loading 状态。
  final ValueNotifier<String?> latestError = ValueNotifier<String?>(
    null,
  ); // 暴露最近一次统一错误信息。
  final Map<String, CancelToken> _pendingRequests =
      <String, CancelToken>{}; // 记录正在进行的请求用于去重。
  final String _requestKeyField = '__requestKey'; // 定义写入 extra 的请求唯一键字段名。

  Dio get dio => _dio; // 暴露 Dio 便于高级场景扩展。

  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    HttpRequestConfig config = const HttpRequestConfig(),
  }) {
    // 发起 GET 请求并注入配置与可取消令牌。
    final CancelToken cancelToken = CancelToken(); // 为当前请求创建取消令牌。
    return _dio.get<dynamic>(
      path,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
      options: Options(extra: <String, dynamic>{...config.toExtra()}),
    ); // 返回 Dio 的异步响应结果。
  } // get 方法结束。

  Future<Response<dynamic>> post(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    HttpRequestConfig config = const HttpRequestConfig(),
  }) {
    // 发起 POST 请求并注入配置与可取消令牌。
    final CancelToken cancelToken = CancelToken(); // 为当前请求创建取消令牌。
    return _dio.post<dynamic>(
      path,
      data: data,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
      options: Options(extra: <String, dynamic>{...config.toExtra()}),
    ); // 返回 Dio 的异步响应结果。
  } // post 方法结束。

  bool get isLoading => loadingCount.value > 0; // 提供是否存在 loading 请求的便捷判断。

  void clearLatestError() {
    // 清理最近一次错误信息，避免重复展示。
    latestError.value = null; // 将错误状态重置为空。
  } // clearLatestError 方法结束。

  void _handleRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    // 在请求发送前执行统一逻辑。
    final HttpRequestConfig config = HttpRequestConfig.fromExtra(
      options.extra,
    ); // 解析当前请求配置。
    final String requestKey = _buildRequestKey(options); // 生成当前请求唯一键。
    options.extra[_requestKeyField] = requestKey; // 将唯一键缓存到 extra 以供后续阶段复用。
    if (config.enableDedupe) {
      // 当启用去重时检查是否存在同键请求。
      if (_pendingRequests.containsKey(requestKey)) {
        // 命中重复请求时直接拦截并返回错误。
        handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.badResponse,
            error: 'Duplicate request blocked.',
            message: 'Duplicate request blocked.',
          ),
        ); // 拒绝重复请求，避免并发打爆接口。
        return; // 结束当前请求处理流程。
      } // 去重冲突分支结束。
      _pendingRequests[requestKey] =
          options.cancelToken ?? CancelToken(); // 记录当前请求为进行中状态。
    } // 去重逻辑分支结束。
    if (config.showLoading) {
      // 当请求要求显示 loading 时递增全局计数器。
      loadingCount.value = loadingCount.value + 1; // 触发 UI 侧 loading 状态更新。
    } // loading 处理分支结束。
    handler.next(options); // 放行请求进入发送阶段。
  } // _handleRequest 方法结束。

  void _handleResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    // 在响应成功后进行统一收尾。
    final HttpRequestConfig config = HttpRequestConfig.fromExtra(
      response.requestOptions.extra,
    ); // 读取本次请求配置。
    _finishRequest(response.requestOptions, config); // 清理 loading 与去重占用状态。
    handler.next(response); // 将响应继续传递给上层调用方。
  } // _handleResponse 方法结束。

  void _handleError(DioException error, ErrorInterceptorHandler handler) {
    // 在请求失败时进行统一收尾与错误处理。
    final HttpRequestConfig config = HttpRequestConfig.fromExtra(
      error.requestOptions.extra,
    ); // 读取本次请求配置。
    _finishRequest(error.requestOptions, config); // 清理 loading 与去重占用状态。
    if (config.showError) {
      // 仅在配置允许时进行统一错误提示处理。
      final String errorMessage =
          error.message ?? 'Network request failed.'; // 生成可读错误消息文本。
      latestError.value = errorMessage; // 广播错误消息给 UI 层。
      debugPrint('HTTP Error: $errorMessage'); // 输出调试日志便于定位问题。
    } // 错误统一处理分支结束。
    handler.next(error); // 继续抛出异常给业务代码决定是否兜底。
  } // _handleError 方法结束。

  void _finishRequest(RequestOptions options, HttpRequestConfig config) {
    // 封装请求结束后的统一清理逻辑。
    if (config.enableDedupe) {
      // 请求去重开启时释放进行中标记。
      final String? requestKey =
          options.extra[_requestKeyField] as String?; // 从 extra 读取缓存的唯一键。
      if (requestKey != null) {
        // 唯一键存在时移除 pending 记录。
        _pendingRequests.remove(requestKey); // 允许后续同键请求再次发起。
      } // requestKey 判空分支结束。
    } // 去重清理分支结束。
    if (config.showLoading && loadingCount.value > 0) {
      // 请求曾开启 loading 且计数器有效时递减计数。
      loadingCount.value = loadingCount.value - 1; // 更新全局 loading 状态。
    } // loading 清理分支结束。
  } // _finishRequest 方法结束。

  String _buildRequestKey(RequestOptions options) {
    // 基于请求要素构建稳定唯一键。
    final String method = options.method; // 提取请求方法。
    final String path = options.path; // 提取请求路径。
    final String query = options.queryParameters.toString(); // 序列化查询参数。
    final String data = options.data.toString(); // 序列化请求体。
    return '$method|$path|$query|$data'; // 拼接唯一键字符串。
  } // _buildRequestKey 方法结束。
} // AppHttpClient 类结束。
