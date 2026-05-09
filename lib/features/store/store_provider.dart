import 'package:flutter_riverpod/flutter_riverpod.dart'; // 导入 Riverpod 的 Provider 与 Notifier 类型。
import 'package:mmkv/mmkv.dart'; // 导入 MMKV 持久化存储库。

import 'store_state.dart'; // 导入 Store 状态模型。

final Provider<MMKV> mmkvProvider = Provider<MMKV>((Ref ref) {
  // 定义 MMKV 实例 Provider。
  return MMKV.defaultMMKV(); // 返回全局默认 MMKV 实例。
}); // mmkvProvider 定义结束。

final NotifierProvider<StoreNotifier, StoreState> storeProvider =
    NotifierProvider<StoreNotifier, StoreState>(
      StoreNotifier.new,
    ); // 定义 Store 页面状态 Provider。

class StoreNotifier extends Notifier<StoreState> {
  // 定义 Store 业务逻辑控制器。
  static const String _counterKey = 'store.counter'; // 定义计数缓存键名。
  static const String _textKey = 'store.text'; // 定义文本缓存键名。
  late final MMKV _mmkv; // 保存 MMKV 实例引用。

  @override // 重写 build 方法初始化状态。
  StoreState build() {
    // 首次创建 Provider 时读取缓存数据。
    _mmkv = ref.read(mmkvProvider); // 从 Provider 容器中获取 MMKV 实例。
    final int cachedCounter = _mmkv.decodeInt(
      _counterKey,
      defaultValue: 0,
    ); // 从缓存读取计数值，默认 0。
    final String cachedText =
        _mmkv.decodeString(_textKey) ?? ''; // 从缓存读取文本，默认空字符串。
    return StoreState(
      counter: cachedCounter,
      draftText: cachedText,
      savedText: cachedText,
      rootDir: MMKV.rootDir,
    ); // 返回初始状态并带出当前 MMKV 根目录。
  } // build 方法结束。

  void incrementCounter() {
    // 递增计数并持久化到 MMKV。
    final int nextCounter = state.counter + 1; // 计算递增后的计数值。
    _mmkv.encodeInt(_counterKey, nextCounter); // 将新计数写入缓存。
    state = state.copyWith(counter: nextCounter); // 更新内存状态触发 UI 刷新。
  } // incrementCounter 方法结束。

  void decrementCounter() {
    // 递减计数并持久化到 MMKV。
    final int nextCounter = state.counter - 1; // 计算递减后的计数值。
    _mmkv.encodeInt(_counterKey, nextCounter); // 将新计数写入缓存。
    state = state.copyWith(counter: nextCounter); // 更新内存状态触发 UI 刷新。
  } // decrementCounter 方法结束。

  void updateDraftText(String value) {
    // 更新输入框草稿文本但暂不持久化。
    state = state.copyWith(draftText: value); // 同步草稿到内存状态。
  } // updateDraftText 方法结束。

  void saveDraftText() {
    // 将草稿文本写入 MMKV 并更新已保存文本。
    _mmkv.encodeString(_textKey, state.draftText); // 持久化草稿文本到缓存。
    state = state.copyWith(savedText: state.draftText); // 同步已保存文本显示。
  } // saveDraftText 方法结束。

  void clearStoreCache() {
    // 清空当前 Store 相关缓存键并重置状态。
    _mmkv.removeValues(<String>[_counterKey, _textKey]); // 删除计数与文本两个缓存键。
    state = state.copyWith(
      counter: 0,
      draftText: '',
      savedText: '',
    ); // 将页面状态重置为初始值。
  } // clearStoreCache 方法结束。
} // StoreNotifier 类结束。
