// 导入 Dart 异步支持库，提供 Timer、Stream 等异步工具
import 'dart:async';

// 导入 Flutter Material 组件库，提供 UI 组件和主题支持
import 'package:flutter/material.dart';

// 导入应用的国际化字符串工具类
import '../../l10n/app_strings.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// 定时器泄漏示例 — 周期性 Timer 未被取消，被静态引用持有而无法释放
// ═══════════════════════════════════════════════════════════════════════════════

// 定时器泄漏演示页面（StatefulWidget，需要状态管理）
class TimerLeakPage extends StatefulWidget {
  // 常量构造函数
  const TimerLeakPage({super.key});

  // 静态列表：存储所有泄漏的 Timer 实例（故意不释放，模拟泄漏）
  static final List<Timer> leakedTimers = [];

  // 静态 getter：获取当前泄漏的 Timer 数量
  static int get activeCount => leakedTimers.length;

  // 创建与此 Widget 关联的 State 对象
  @override
  State<TimerLeakPage> createState() => _TimerLeakPageState();
}

// TimerLeakPage 的私有 State 类（下划线前缀表示文件内私有）
class _TimerLeakPageState extends State<TimerLeakPage> {
  // 可空的 Timer 引用，用于持有或取消定时器
  Timer? _timer;
  // 计数器，记录定时器触发的次数
  int _counter = 0;
  // 标记是否正在进行泄漏演示
  bool _leaking = false;

  // 启动泄漏：创建周期性 Timer 并存入静态列表
  void _startLeak() {
    // 创建一个每秒触发一次的周期性定时器
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      // 每次触发，计数器加一
      _counter++;
      // 调试输出：打印当前泄漏的 Timer 编号和 tick 次数
      debugPrint(
        '[Timer Leak]  Timer #${TimerLeakPage.leakedTimers.length} '
        'still running — tick $_counter',
      );
      // 如果 Widget 仍在树中，触发 UI 重建以更新显示
      if (mounted) setState(() {});
    });
    // 将 Timer 加入静态列表，使其被全局引用持有，防止被 GC 回收
    TimerLeakPage.leakedTimers.add(_timer!);
    // 更新 UI 状态，标记为"正在泄漏"
    setState(() => _leaking = true);
  }

  // 清理泄漏：取消定时器并从静态列表中移除
  void _cleanUp() {
    // 取消定时器，停止周期性回调
    _timer?.cancel();
    // 从静态列表中移除该定时器引用
    TimerLeakPage.leakedTimers.remove(_timer);
    // 将引用置空，便于 GC 回收
    _timer = null;
    // 批量更新 UI 状态
    setState(() {
      // 标记泄漏已停止
      _leaking = false;
      // 重置计数器
      _counter = 0;
    });
  }

  // Widget 从树中移除时调用（生命周期方法）
  @override
  void dispose() {
    // 故意泄漏：dispose 中不取消定时器，静态列表仍持有引用
    // 因此定时器在 Widget 销毁后依然运行
    super.dispose();
  }

  // 构建 UI（每次 setState 后都会重新调用）
  @override
  Widget build(BuildContext context) {
    // 获取国际化字符串实例
    final strings = AppStrings.of(context);
    // 返回页面脚手架：包含 AppBar 和主体内容
    return Scaffold(
      // 顶部导航栏，标题使用国际化字符串
      appBar: AppBar(title: Text(strings.tr('memoryLeak.timerTitle'))),
      // SafeArea 避免内容被系统状态栏/刘海遮挡
      body: SafeArea(
        child: Padding(
          // 页面四周 16 像素内边距
          padding: const EdgeInsets.all(16),
          child: Column(
            // 子组件沿交叉轴拉伸填满宽度
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 描述文本
              Text(
                strings.tr('memoryLeak.timerDesc'),
                // 使用 bodyLarge 文字样式
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              // 24 像素垂直间距
              const SizedBox(height: 24),
              // 信息卡片：显示泄漏状态和计数
              Card(
                // 根据泄漏状态切换背景色：泄漏中显示错误色，否则显示默认色
                color: _leaking
                    ? Theme.of(context).colorScheme.errorContainer
                    : Theme.of(context).colorScheme.surfaceContainerHighest,
                child: Padding(
                  // 卡片内边距 16 像素
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // 显示当前泄漏的 Timer 总数
                      Text(
                        strings.tr('memoryLeak.leakedCount',
                            args: ['${TimerLeakPage.activeCount}']),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      // 仅在泄漏状态下显示 tick 计数
                      if (_leaking) ...[
                        const SizedBox(height: 8),
                        Text(
                          strings.tr('memoryLeak.timerTicks',
                              args: ['$_counter']),
                          // 使用 headlineMedium 大号字体突出显示
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // "开始泄漏"按钮（带图标）
              ElevatedButton.icon(
                // 泄漏中时禁用按钮
                onPressed: _leaking ? null : _startLeak,
                // 播放图标
                icon: const Icon(Icons.play_arrow),
                label: Text(strings.tr('memoryLeak.startLeak')),
              ),
              const SizedBox(height: 12),
              // "清理"按钮（带图标）
              OutlinedButton.icon(
                // 未泄漏时禁用按钮
                onPressed: !_leaking ? null : _cleanUp,
                icon: const Icon(Icons.cleaning_services),
                label: Text(strings.tr('memoryLeak.cleanUp')),
              ),
              const SizedBox(height: 12),
              // "返回"按钮（带泄漏提示）
              OutlinedButton.icon(
                // 点击返回上一页（不清理泄漏，故意保留）
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back),
                label: Text(strings.tr('memoryLeak.goBackLeaky')),
              ),
              const SizedBox(height: 8),
              // 底部警告提示文本
              Text(
                strings.tr('memoryLeak.leakHint'),
                // 使用 bodySmall 样式并覆盖为错误色
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                // 文本居中对齐
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// 流控制器泄漏示例 — StreamController 未被关闭，持续占用资源
// ═══════════════════════════════════════════════════════════════════════════════

// 流泄漏演示页面
class StreamLeakPage extends StatefulWidget {
  // 常量构造函数
  const StreamLeakPage({super.key});

  // 静态列表：存储所有未关闭的 StreamController 实例
  static final List<StreamController<int>> leakedControllers = [];

  // 静态 getter：获取当前泄漏的 StreamController 数量
  static int get activeCount => leakedControllers.length;

  // 创建关联的 State 对象
  @override
  State<StreamLeakPage> createState() => _StreamLeakPageState();
}

// StreamLeakPage 的私有 State 类
class _StreamLeakPageState extends State<StreamLeakPage> {
  // 可空的 StreamController，用于创建和管理整数流
  StreamController<int>? _controller;
  // 可空的 StreamSubscription，用于监听流数据
  StreamSubscription<int>? _subscription;
  // 当前从流中接收到的值
  int _value = 0;
  // 发射计数，记录向流中添加数据的次数
  int _emitCount = 0;
  // 标记是否正在进行泄漏演示
  bool _leaking = false;

  // 启动泄漏：创建 StreamController 并加入静态列表
  void _startLeak() {
    // 创建一个整数类型的 StreamController
    _controller = StreamController<int>();
    // 将 controller 加入静态列表，使其被全局引用持有
    StreamLeakPage.leakedControllers.add(_controller!);
    // 订阅流的输出，监听每个发射的值
    _subscription = _controller!.stream.listen((v) {
      // 调试输出：打印接收到的值
      debugPrint('[Stream Leak] Stream emitted: $v');
      // 更新当前值
      _value = v;
      // 如果 Widget 仍在树中，触发 UI 重建
      if (mounted) setState(() {});
    });
    // 创建周期性定时器，每秒向流中添加数据
    Timer.periodic(const Duration(seconds: 1), (t) {
      // 如果 controller 已被清空或已关闭，取消定时器并退出
      if (_controller == null || _controller!.isClosed) {
        t.cancel();
        return;
      }
      // 发射计数加一
      _emitCount++;
      // 向流中添加新数据
      _controller!.add(_emitCount);
    });
    // 更新 UI 状态为"正在泄漏"
    setState(() => _leaking = true);
  }

  // 清理泄漏：取消订阅、关闭 controller 并从静态列表中移除
  void _cleanUp() {
    // 取消流订阅，停止接收数据
    _subscription?.cancel();
    // 将订阅引用置空
    _subscription = null;
    // 关闭 StreamController，释放底层资源
    _controller?.close();
    // 从静态列表中移除该 controller 引用
    StreamLeakPage.leakedControllers.remove(_controller);
    // 将 controller 引用置空
    _controller = null;
    // 批量更新 UI 状态
    setState(() {
      // 标记泄漏已停止
      _leaking = false;
      // 重置发射计数
      _emitCount = 0;
      // 重置当前值
      _value = 0;
    });
  }

  // Widget 销毁时的生命周期方法
  @override
  void dispose() {
    // 故意泄漏：不关闭 StreamController，静态列表仍持有引用
    super.dispose();
  }

  // 构建 UI
  @override
  Widget build(BuildContext context) {
    // 获取国际化字符串
    final strings = AppStrings.of(context);
    return Scaffold(
      // 顶部导航栏
      appBar: AppBar(title: Text(strings.tr('memoryLeak.streamTitle'))),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 描述文本
              Text(
                strings.tr('memoryLeak.streamDesc'),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              // 信息卡片
              Card(
                // 根据泄漏状态切换背景色
                color: _leaking
                    ? Theme.of(context).colorScheme.errorContainer
                    : Theme.of(context).colorScheme.surfaceContainerHighest,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // 显示泄漏的 controller 总数
                      Text(
                        strings.tr('memoryLeak.leakedCount',
                            args: ['${StreamLeakPage.activeCount}']),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      // 仅在泄漏状态下显示当前流值
                      if (_leaking) ...[
                        const SizedBox(height: 8),
                        Text(
                          strings.tr('memoryLeak.streamValue',
                              args: ['$_value']),
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // "开始泄漏"按钮
              ElevatedButton.icon(
                onPressed: _leaking ? null : _startLeak,
                icon: const Icon(Icons.play_arrow),
                label: Text(strings.tr('memoryLeak.startLeak')),
              ),
              const SizedBox(height: 12),
              // "清理"按钮
              OutlinedButton.icon(
                onPressed: !_leaking ? null : _cleanUp,
                icon: const Icon(Icons.cleaning_services),
                label: Text(strings.tr('memoryLeak.cleanUp')),
              ),
              const SizedBox(height: 12),
              // "返回"按钮（不清理，故意泄漏）
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back),
                label: Text(strings.tr('memoryLeak.goBackLeaky')),
              ),
              const SizedBox(height: 8),
              // 底部警告提示
              Text(
                strings.tr('memoryLeak.leakHint'),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// 文本编辑控制器泄漏示例 — TextEditingController 被静态引用持有，未 dispose
// ═══════════════════════════════════════════════════════════════════════════════

// 文本控制器泄漏演示页面
class TextControllerLeakPage extends StatefulWidget {
  // 常量构造函数
  const TextControllerLeakPage({super.key});

  // 静态列表：存储所有未 dispose 的 TextEditingController 实例
  static final List<TextEditingController> leakedControllers = [];

  // 静态 getter：获取当前泄漏的 controller 数量
  static int get activeCount => leakedControllers.length;

  // 创建关联的 State 对象
  @override
  State<TextControllerLeakPage> createState() => _TextControllerLeakPageState();
}

// TextControllerLeakPage 的私有 State 类
class _TextControllerLeakPageState extends State<TextControllerLeakPage> {
  // 可空的 TextEditingController，用于管理文本输入
  TextEditingController? _controller;
  // 标记是否正在进行泄漏演示
  bool _leaking = false;

  // 启动泄漏：创建 TextEditingController 并加入静态列表
  void _startLeak() {
    // 创建文本编辑控制器
    _controller = TextEditingController();
    // 将 controller 加入静态列表，使其被全局引用持有
    TextControllerLeakPage.leakedControllers.add(_controller!);
    // 添加文本变化监听器
    _controller!.addListener(() {
      // 调试输出：打印当前文本内容
      debugPrint(
        '[TextController Leak] Text changed: "${_controller!.text}"',
      );
    });
    // 更新 UI 状态为"正在泄漏"
    setState(() => _leaking = true);
  }

  // 清理泄漏：dispose 控制器并从静态列表中移除
  void _cleanUp() {
    // 调用 dispose 释放控制器占用的资源
    _controller?.dispose();
    // 从静态列表中移除该控制器引用
    TextControllerLeakPage.leakedControllers.remove(_controller);
    // 将引用置空
    _controller = null;
    // 更新 UI 状态
    setState(() => _leaking = false);
  }

  // Widget 销毁时的生命周期方法
  @override
  void dispose() {
    // 故意泄漏：不调用 controller.dispose()，静态列表仍持有引用
    super.dispose();
  }

  // 构建 UI
  @override
  Widget build(BuildContext context) {
    // 获取国际化字符串
    final strings = AppStrings.of(context);
    return Scaffold(
      // 顶部导航栏
      appBar: AppBar(
        title: Text(strings.tr('memoryLeak.textControllerTitle')),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 描述文本
              Text(
                strings.tr('memoryLeak.textControllerDesc'),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              // 信息卡片（始终使用错误色，因为控制器即使不输入也占用资源）
              Card(
                color: Theme.of(context).colorScheme.errorContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    strings.tr('memoryLeak.leakedCount',
                        args: ['${TextControllerLeakPage.activeCount}']),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // 仅在泄漏状态下显示文本输入框
              if (_leaking)
                TextField(
                  // 绑定泄漏的 controller
                  controller: _controller,
                  // 输入框装饰：标签、提示文字和边框样式
                  decoration: InputDecoration(
                    labelText: strings.tr('memoryLeak.textInputLabel'),
                    hintText: strings.tr('memoryLeak.textInputHint'),
                    border: const OutlineInputBorder(),
                  ),
                ),
              // 未泄漏时用空白间距占位
              if (!_leaking) const SizedBox(height: 24),
              const SizedBox(height: 24),
              // "开始泄漏"按钮
              ElevatedButton.icon(
                onPressed: _leaking ? null : _startLeak,
                icon: const Icon(Icons.play_arrow),
                label: Text(strings.tr('memoryLeak.startLeak')),
              ),
              const SizedBox(height: 12),
              // "清理"按钮
              OutlinedButton.icon(
                onPressed: !_leaking ? null : _cleanUp,
                icon: const Icon(Icons.cleaning_services),
                label: Text(strings.tr('memoryLeak.cleanUp')),
              ),
              const SizedBox(height: 12),
              // "返回"按钮
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back),
                label: Text(strings.tr('memoryLeak.goBackLeaky')),
              ),
              const SizedBox(height: 8),
              // 底部警告提示
              Text(
                strings.tr('memoryLeak.leakHint'),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// 动画控制器泄漏示例 — AnimationController 被静态引用持有，未 dispose
// ═══════════════════════════════════════════════════════════════════════════════

// 动画控制器泄漏演示页面
class AnimationLeakPage extends StatefulWidget {
  // 常量构造函数
  const AnimationLeakPage({super.key});

  // 静态列表：存储所有未 dispose 的 AnimationController 实例
  static final List<AnimationController> leakedControllers = [];

  // 静态 getter：获取当前泄漏的 controller 数量
  static int get activeCount => leakedControllers.length;

  // 创建关联的 State 对象
  @override
  State<AnimationLeakPage> createState() => _AnimationLeakPageState();
}

// AnimationLeakPage 的私有 State 类，混入 SingleTickerProviderStateMixin 以提供 Ticker
class _AnimationLeakPageState extends State<AnimationLeakPage>
    with SingleTickerProviderStateMixin {
  // 可空的 AnimationController，用于驱动动画
  AnimationController? _controller;
  // 标记是否正在进行泄漏演示
  bool _leaking = false;

  // 启动泄漏：创建 AnimationController 并加入静态列表
  void _startLeak() {
    // 创建 AnimationController，绑定 vsync 并设置 2 秒动画时长
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(); // 级联调用 repeat()，使动画循环播放
    // 将 controller 加入静态列表，使其被全局引用持有
    AnimationLeakPage.leakedControllers.add(_controller!);
    // 添加动画值变化监听器
    _controller!.addListener(() {
      // 调试输出：打印当前动画值（保留两位小数）
      debugPrint(
        '[Animation Leak] value = ${_controller!.value.toStringAsFixed(2)}',
      );
      // 如果 Widget 仍在树中，触发 UI 重建
      if (mounted) setState(() {});
    });
    // 更新 UI 状态为"正在泄漏"
    setState(() => _leaking = true);
  }

  // 清理泄漏：dispose 控制器并从静态列表中移除
  void _cleanUp() {
    // 调用 dispose 释放 AnimationController 资源
    _controller?.dispose();
    // 从静态列表中移除该控制器引用
    AnimationLeakPage.leakedControllers.remove(_controller);
    // 将引用置空
    _controller = null;
    // 更新 UI 状态
    setState(() => _leaking = false);
  }

  // Widget 销毁时的生命周期方法
  @override
  void dispose() {
    // 故意泄漏：不调用 controller.dispose()
    // 静态引用使对象保持存活，即使其 Ticker 已失效
    super.dispose();
  }

  // 构建 UI
  @override
  Widget build(BuildContext context) {
    // 获取国际化字符串
    final strings = AppStrings.of(context);
    // 获取当前动画值，controller 为空时默认为 0.0
    final value = _controller?.value ?? 0.0;
    return Scaffold(
      // 顶部导航栏
      appBar: AppBar(
        title: Text(strings.tr('memoryLeak.animationTitle')),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 描述文本
              Text(
                strings.tr('memoryLeak.animationDesc'),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              // 信息卡片
              Card(
                // 根据泄漏状态切换背景色
                color: _leaking
                    ? Theme.of(context).colorScheme.errorContainer
                    : Theme.of(context).colorScheme.surfaceContainerHighest,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // 显示泄漏的 controller 总数
                      Text(
                        strings.tr('memoryLeak.leakedCount',
                            args: ['${AnimationLeakPage.activeCount}']),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      // 仅在泄漏状态下显示进度条和数值
                      if (_leaking) ...[
                        const SizedBox(height: 16),
                        // 线性进度指示器，反映动画当前值
                        LinearProgressIndicator(value: value),
                        const SizedBox(height: 8),
                        Text(
                          strings.tr('memoryLeak.animationValue',
                              args: [value.toStringAsFixed(2)]),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // "开始泄漏"按钮
              ElevatedButton.icon(
                onPressed: _leaking ? null : _startLeak,
                icon: const Icon(Icons.play_arrow),
                label: Text(strings.tr('memoryLeak.startLeak')),
              ),
              const SizedBox(height: 12),
              // "清理"按钮
              OutlinedButton.icon(
                onPressed: !_leaking ? null : _cleanUp,
                icon: const Icon(Icons.cleaning_services),
                label: Text(strings.tr('memoryLeak.cleanUp')),
              ),
              const SizedBox(height: 12),
              // "返回"按钮
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back),
                label: Text(strings.tr('memoryLeak.goBackLeaky')),
              ),
              const SizedBox(height: 8),
              // 底部警告提示
              Text(
                strings.tr('memoryLeak.leakHint'),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// 监听器泄漏示例 — 对静态 ChangeNotifier 调用 addListener 后未 removeListener
// ═══════════════════════════════════════════════════════════════════════════════

// 私有通知器类：用于演示监听器泄漏的静态 ChangeNotifier
class _LeakyNotifier extends ChangeNotifier {
  // 计数器
  int counter = 0;
  // 递增计数器并通知所有监听器
  void increment() {
    counter++;
    // 通知所有已注册的监听器
    notifyListeners();
  }
}

// 监听器泄漏演示页面
class ListenerLeakPage extends StatefulWidget {
  // 常量构造函数
  const ListenerLeakPage({super.key});

  // 忽略将私有类型用于公共 API 的 lint 警告（此处为演示需要）
  // ignore: library_private_types_in_public_api
  // 静态全局通知器实例，被多个页面共享
  static final _LeakyNotifier notifier = _LeakyNotifier();
  // 静态计数器：记录已注册但未移除的监听器数量
  static int listenerCount = 0;

  // 创建关联的 State 对象
  @override
  State<ListenerLeakPage> createState() => _ListenerLeakPageState();
}

// ListenerLeakPage 的私有 State 类
class _ListenerLeakPageState extends State<ListenerLeakPage> {
  // 本地计数器，记录监听器被触发的次数
  int _localCounter = 0;
  // 可空的回调引用，持有注册到 notifier 的监听器
  VoidCallback? _listener;
  // 标记是否正在进行泄漏演示
  bool _leaking = false;

  // 启动泄漏：注册监听器到静态 notifier，但不计划移除
  void _startLeak() {
    // 创建监听器回调（闭包捕获了 _localCounter 和 setState）
    _listener = () {
      // 每次 notifier 触发时，本地计数器加一
      _localCounter++;
      // 调试输出
      debugPrint(
        '[Listener Leak] Notifier fired, local count = $_localCounter',
      );
      // 如果 Widget 仍在树中，触发 UI 重建
      if (mounted) setState(() {});
    };
    // 将监听器注册到静态 notifier
    ListenerLeakPage.notifier.addListener(_listener!);
    // 全局监听器计数加一
    ListenerLeakPage.listenerCount++;
    // 更新 UI 状态为"正在泄漏"
    setState(() => _leaking = true);
  }

  // 清理泄漏：从静态 notifier 移除监听器
  void _cleanUp() {
    // 如果监听器不为空，执行清理
    if (_listener != null) {
      // 从 notifier 移除监听器
      ListenerLeakPage.notifier.removeListener(_listener!);
      // 全局监听器计数减一
      ListenerLeakPage.listenerCount--;
    }
    // 将回调引用置空
    _listener = null;
    // 批量更新 UI 状态
    setState(() {
      // 标记泄漏已停止
      _leaking = false;
      // 重置本地计数器
      _localCounter = 0;
    });
  }

  // Widget 销毁时的生命周期方法
  @override
  void dispose() {
    // 故意泄漏：监听器未从静态 notifier 中移除
    // 即使 Widget 已销毁，监听器回调通过闭包捕获了此 State，阻止 GC 回收
    super.dispose();
  }

  // 构建 UI
  @override
  Widget build(BuildContext context) {
    // 获取国际化字符串
    final strings = AppStrings.of(context);
    return Scaffold(
      // 顶部导航栏
      appBar: AppBar(
        title: Text(strings.tr('memoryLeak.listenerTitle')),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 描述文本
              Text(
                strings.tr('memoryLeak.listenerDesc'),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              // 信息卡片
              Card(
                // 根据泄漏状态切换背景色
                color: _leaking
                    ? Theme.of(context).colorScheme.errorContainer
                    : Theme.of(context).colorScheme.surfaceContainerHighest,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // 显示全局泄漏的监听器总数
                      Text(
                        strings.tr('memoryLeak.leakedListenerCount',
                            args: ['${ListenerLeakPage.listenerCount}']),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      // 仅在泄漏状态下显示本地触发次数
                      if (_leaking) ...[
                        const SizedBox(height: 8),
                        Text(
                          strings.tr('memoryLeak.listenerFired',
                              args: ['$_localCounter']),
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // 水平排列两个按钮
              Row(
                children: [
                  // "开始泄漏"按钮（占一半宽度）
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _leaking ? null : _startLeak,
                      icon: const Icon(Icons.play_arrow),
                      label: Text(strings.tr('memoryLeak.startLeak')),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // "触发通知"按钮（占一半宽度，点击时递增 notifier 计数器）
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // 触发 UI 重建（无实际数据变化）
                        setState(() {});
                        // 递增静态 notifier 的计数器，通知所有监听器
                        ListenerLeakPage.notifier.increment();
                      },
                      icon: const Icon(Icons.notifications_active),
                      label: Text(strings.tr('memoryLeak.fireNotifier')),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // "清理"按钮
              OutlinedButton.icon(
                onPressed: !_leaking ? null : _cleanUp,
                icon: const Icon(Icons.cleaning_services),
                label: Text(strings.tr('memoryLeak.cleanUp')),
              ),
              const SizedBox(height: 12),
              // "返回"按钮
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back),
                label: Text(strings.tr('memoryLeak.goBackLeaky')),
              ),
              const SizedBox(height: 8),
              // 底部警告提示
              Text(
                strings.tr('memoryLeak.leakHint'),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
