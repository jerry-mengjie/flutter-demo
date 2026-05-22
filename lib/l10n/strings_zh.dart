const Map<String, String> stringsZh = <String, String>{
  'app.title': 'Flutter 示例',
  'home.title': '首页',
  'profile.title': '我的',
  'setting.title': '设置',
  'home.itemPrefix': '首页内容',
  'common.lazyBuildHint': '按需进入后再构建此 Tab',
  'profile.pageTitle': '我的页面',
  'profile.hint': '切换到该 Tab 时才会初始化构建',
  'network.title': '网络', // 网络 Tab 标题。
  'network.showLoadingTitle': '显示 loading', // loading 开关标题。
  'network.showLoadingSubtitle': '请求期间显示全局 loading 状态', // loading 开关说明。
  'network.showErrorTitle': '显示错误处理', // 错误处理开关标题。
  'network.showErrorSubtitle': '请求失败时触发全局错误提示', // 错误处理开关说明。
  'network.enableDedupeTitle': '同请求去重', // 去重开关标题。
  'network.enableDedupeSubtitle': '并发相同请求时拦截重复请求', // 去重开关说明。
  'network.sendSingleRequestButton': '发送单次请求', // 单次请求按钮文案。
  'network.sendDuplicateRequestButton': '发送重复请求测试', // 重复请求测试按钮文案。
  'network.loading': '加载中...', // loading 状态文案。
  'network.idle': '空闲', // 空闲状态文案。
  'network.resultTitle': '请求结果', // 请求结果标题文案。
  'store.title': 'Store', // Store Tab 标题。
  'store.rootDirTitle': 'MMKV 根目录', // MMKV 根目录标题文案。
  'store.counterTitle': '计数器（Riverpod + MMKV）', // 计数区域标题文案。
  'store.decrementButton': '减一并缓存', // 计数减一按钮文案。
  'store.incrementButton': '加一并缓存', // 计数加一按钮文案。
  'store.textTitle': '文本持久化', // 文本持久化标题文案。
  'store.inputLabel': '输入文本', // 输入框标签文案。
  'store.inputHint': '输入后点击保存到 MMKV', // 输入框提示文案。
  'store.saveTextButton': '保存文本到缓存', // 保存文本按钮文案。
  'store.clearCacheButton': '清空 Store 缓存', // 清空缓存按钮文案。
  'store.savedTextTitle': '已保存文本', // 已保存文本标题文案。
  'store.emptyText': '暂无已保存内容', // 空文本占位文案。
  'setting.themeSwitchTitle': '黑白主题',
  'setting.themeSwitchSubtitle': '在黑色与白色主题间切换',
  'setting.localeSwitchTitle': '语言',
  'setting.localeSwitchSubtitle': '在中文与英文之间切换',
  'setting.darkModeLabel': '黑色',
  'setting.lightModeLabel': '白色',
  'setting.englishLabel': '英文',
  'setting.chineseLabel': '中文',
  'memoryLeak.title': '内存泄露',
  'memoryLeak.timerTitle': 'Timer 泄露',
  'memoryLeak.timerSubtitle': '周期性 Timer 未 cancel，被静态引用持有',
  'memoryLeak.timerDesc': '启动一个每秒触发的周期性 Timer 并存入静态列表。返回上一页时故意不取消 Timer — 它将继续在后台运行，静态引用阻止其被 GC 回收。',
  'memoryLeak.timerTicks': 'Timer 滴答: {0}',
  'memoryLeak.streamTitle': 'StreamController 泄露',
  'memoryLeak.streamSubtitle': 'StreamController 未 close，流持续活跃',
  'memoryLeak.streamDesc': '创建一个 StreamController 并用 Timer 持续推送数据。返回时故意不关闭 controller — 流继续产生事件，controller 对象被静态引用持有无法回收。',
  'memoryLeak.streamValue': '流事件值: {0}',
  'memoryLeak.textControllerTitle': 'TextEditingController 泄露',
  'memoryLeak.textControllerSubtitle': 'TextEditingController 未 dispose，监听器残留',
  'memoryLeak.textControllerDesc': '创建 TextEditingController 并存入静态列表，添加 listener 监听文本变化。返回时故意不调用 dispose — controller 及其 listener 被静态引用持有。',
  'memoryLeak.textInputLabel': '输入文本（触发 listener）',
  'memoryLeak.textInputHint': '在这里输入观察控制台输出',
  'memoryLeak.animationTitle': 'AnimationController 泄露',
  'memoryLeak.animationSubtitle': 'AnimationController 未 dispose，动画对象残留',
  'memoryLeak.animationDesc': '创建 AnimationController 并存入静态列表，添加 listener 监听动画值。返回时故意不 dispose — ticker 虽会随 state 销毁，但 controller 对象被静态引用持有无法 GC。',
  'memoryLeak.animationValue': '动画值: {0}',
  'memoryLeak.listenerTitle': 'Listener 泄露',
  'memoryLeak.listenerSubtitle': 'addListener 后未 removeListener，回调残留',
  'memoryLeak.listenerDesc': '向静态 ChangeNotifier 注册 listener，返回时故意不移除。即使页面已销毁，listener 回调仍持有对 State 的闭包引用，导致整个 State 对象无法被 GC。',
  'memoryLeak.listenerFired': '回调触发: {0}',
  'memoryLeak.leakedCount': '已泄露资源数: {0}',
  'memoryLeak.leakedListenerCount': '已泄露监听器数: {0}',
  'memoryLeak.startLeak': '开始泄露',
  'memoryLeak.cleanUp': '手动清理',
  'memoryLeak.goBackLeaky': '返回（资源泄露）',
  'memoryLeak.fireNotifier': '触发通知',
  'memoryLeak.leakHint': '点击返回后资源不会被释放，请观察控制台输出确认泄露仍在继续',
};
