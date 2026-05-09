class HttpRequestConfig {
  // 定义单次请求的可配置开关集合。
  const HttpRequestConfig({
    this.showLoading = true,
    this.showError = true,
    this.enableDedupe = true,
  }); // 构造函数支持按需覆盖默认配置。

  final bool showLoading; // 是否在本次请求期间显示 loading 状态。
  final bool showError; // 是否在本次请求失败时触发统一错误处理。
  final bool enableDedupe; // 是否对同一请求启用并发去重。

  Map<String, dynamic> toExtra() {
    // 将配置转换为 Dio RequestOptions.extra 结构。
    return <String, dynamic>{
      'showLoading': showLoading,
      'showError': showError,
      'enableDedupe': enableDedupe,
    }; // 返回 extra 键值映射用于注入请求上下文。
  } // toExtra 方法结束。

  static HttpRequestConfig fromExtra(Map<String, dynamic> extra) {
    // 从 RequestOptions.extra 读取配置并生成对象。
    return HttpRequestConfig(
      showLoading: extra['showLoading'] as bool? ?? true,
      showError: extra['showError'] as bool? ?? true,
      enableDedupe: extra['enableDedupe'] as bool? ?? true,
    ); // 未显式配置时回退到默认行为。
  } // fromExtra 方法结束。
} // HttpRequestConfig 类结束。
