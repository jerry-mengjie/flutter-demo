class StoreState {
  // 定义 Store Tab 的页面状态模型。
  const StoreState({
    required this.counter,
    required this.draftText,
    required this.savedText,
    required this.rootDir,
  }); // 构造函数要求完整传入状态字段。

  final int counter; // 保存当前计数值。
  final String draftText; // 保存输入框中的草稿文本。
  final String savedText; // 保存已经持久化到缓存的文本。
  final String rootDir; // 保存 MMKV 初始化后的根目录路径。

  StoreState copyWith({
    int? counter,
    String? draftText,
    String? savedText,
    String? rootDir,
  }) {
    // 提供不可变状态拷贝方法。
    return StoreState(
      counter: counter ?? this.counter,
      draftText: draftText ?? this.draftText,
      savedText: savedText ?? this.savedText,
      rootDir: rootDir ?? this.rootDir,
    ); // 返回合并后的新状态实例。
  } // copyWith 方法结束。
} // StoreState 类结束。
