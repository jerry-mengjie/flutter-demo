import 'package:flutter/material.dart'; // 导入 Material 组件库。
import 'package:flutter_riverpod/flutter_riverpod.dart'; // 导入 Riverpod 的 ConsumerStatefulWidget 支持。

import '../../l10n/app_strings.dart'; // 导入多语言文案工具。
import '../../widgets/page_layout.dart'; // 导入统一页面布局组件。
import 'store_provider.dart'; // 导入 Store Provider 与 Notifier。
import 'store_state.dart'; // 导入 Store 状态模型类型。

class StoreTabPage extends ConsumerStatefulWidget {
  // 定义 Store 演示 Tab 页面。
  const StoreTabPage({super.key}); // 页面构造函数。

  @override // 重写 createState 方法。
  ConsumerState<StoreTabPage> createState() => _StoreTabPageState(); // 绑定页面状态类。
} // StoreTabPage 类结束。

class _StoreTabPageState extends ConsumerState<StoreTabPage> {
  // 定义 Store 页面状态类。
  late final TextEditingController _textController; // 保存文本输入框控制器。

  @override // 重写 initState 生命周期。
  void initState() {
    // 初始化输入框控制器并填充缓存值。
    super.initState(); // 调用父类初始化逻辑。
    final StoreState state = ref.read(storeProvider); // 读取当前 Store 状态。
    _textController = TextEditingController(
      text: state.draftText,
    ); // 使用草稿文本初始化输入框。
  } // initState 方法结束。

  @override // 重写 dispose 生命周期。
  void dispose() {
    // 页面销毁时释放输入框控制器资源。
    _textController.dispose(); // 销毁文本控制器避免内存泄漏。
    super.dispose(); // 调用父类释放逻辑。
  } // dispose 方法结束。

  @override // 重写 build 方法。
  Widget build(BuildContext context) {
    // 构建 Store 页面 UI。
    final AppStrings strings = AppStrings.of(context); // 获取当前语言文案实例。
    final StoreState state = ref.watch(storeProvider); // 监听 Store 状态变化。
    final StoreNotifier notifier = ref.read(
      storeProvider.notifier,
    ); // 获取 Store 业务控制器。
    if (_textController.text != state.draftText) {
      // 当草稿状态变化时同步输入框文本。
      _textController.value = TextEditingValue(
        text: state.draftText,
        selection: TextSelection.collapsed(offset: state.draftText.length),
      ); // 将输入框内容和光标位置更新到最新状态。
    } // 输入框同步分支结束。
    return PageLayout(
      // 使用统一页面布局组件承载页面。
      title: strings.tr('store.title'), // 设置页面标题。
      child: ListView(
        // 使用滚动列表组织页面内容。
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ), // 设置统一内边距。
        children: <Widget>[
          ListTile(
            // 展示 MMKV 根目录信息。
            leading: const Icon(Icons.folder_outlined), // 显示目录图标。
            title: Text(strings.tr('store.rootDirTitle')), // 展示根目录标题。
            subtitle: Text(state.rootDir), // 展示实际 MMKV 根目录路径。
          ), // 根目录信息项结束。
          const Divider(), // 分隔目录信息与计数区域。
          ListTile(
            // 展示当前计数状态。
            leading: const Icon(Icons.exposure), // 显示计数图标。
            title: Text(strings.tr('store.counterTitle')), // 展示计数标题文案。
            subtitle: Text('${state.counter}'), // 展示当前计数值。
          ), // 计数状态项结束。
          Row(
            // 使用横向按钮控制计数操作。
            children: <Widget>[
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: notifier.decrementCounter, // 点击后执行计数减一。
                  icon: const Icon(Icons.remove), // 显示减号图标。
                  label: Text(strings.tr('store.decrementButton')), // 显示减一按钮文案。
                ), // 减一按钮结束。
              ), // 左侧按钮扩展结束。
              const SizedBox(width: 12), // 设置两个按钮之间间距。
              Expanded(
                child: FilledButton.icon(
                  onPressed: notifier.incrementCounter, // 点击后执行计数加一。
                  icon: const Icon(Icons.add), // 显示加号图标。
                  label: Text(strings.tr('store.incrementButton')), // 显示加一按钮文案。
                ), // 加一按钮结束。
              ), // 右侧按钮扩展结束。
            ], // Row children 结束。
          ), // 计数按钮行结束。
          const SizedBox(height: 16), // 设置计数区域与文本区域间距。
          Text(
            strings.tr('store.textTitle'),
            style: Theme.of(context).textTheme.titleMedium,
          ), // 展示文本存储区域标题。
          const SizedBox(height: 8), // 设置标题与输入框间距。
          TextField(
            // 提供文本输入用于持久化演示。
            key: const Key('store-text-input'), // 添加输入框测试定位 Key。
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              labelText: strings.tr('store.inputLabel'),
              hintText: strings.tr('store.inputHint'),
            ), // 设置输入框边框与提示文案。
            onChanged: notifier.updateDraftText, // 文本变化时同步到 Riverpod 状态。
            controller: _textController, // 绑定可复用输入框控制器。
          ), // 文本输入框结束。
          const SizedBox(height: 8), // 设置输入框与操作按钮间距。
          FilledButton(
            // 保存草稿文本按钮。
            onPressed: notifier.saveDraftText, // 点击后将文本写入 MMKV。
            child: Text(strings.tr('store.saveTextButton')), // 按钮文案。
          ), // 保存文本按钮结束。
          const SizedBox(height: 8), // 设置按钮间距。
          FilledButton.tonal(
            // 清空缓存按钮。
            onPressed: notifier.clearStoreCache, // 点击后清除 Store 相关缓存。
            child: Text(strings.tr('store.clearCacheButton')), // 按钮文案。
          ), // 清空缓存按钮结束。
          const SizedBox(height: 12), // 设置操作区与结果区间距。
          ListTile(
            // 展示最近一次已保存文本。
            leading: const Icon(Icons.save_outlined), // 显示保存图标。
            title: Text(strings.tr('store.savedTextTitle')), // 展示已保存文本标题。
            subtitle: Text(
              state.savedText.isEmpty
                  ? strings.tr('store.emptyText')
                  : state.savedText,
            ), // 文本为空时显示占位文案，否则显示已保存内容。
          ), // 已保存文本展示项结束。
        ], // ListView children 结束。
      ), // ListView 构建结束。
    ); // PageLayout 构建结束。
  } // build 方法结束。
} // _StoreTabPageState 类结束。
