import 'package:flutter/material.dart'; // 导入 Material 组件库。

import '../../l10n/app_strings.dart'; // 导入应用文案工具。
import '../../widgets/page_layout.dart'; // 导入通用页面布局组件。

class HomeTabPage extends StatelessWidget {
  // 定义首页 Tab 页面组件。
  const HomeTabPage({super.key}); // 首页组件构造函数。

  @override // 重写 build 方法。
  Widget build(BuildContext context) {
    // 构建首页 UI。
    final AppStrings strings = AppStrings.of(context); // 获取当前语言对应文案。
    return PageLayout(
      // 使用统一页面布局包裹内容。
      title: strings.tr('home.title'), // 设置页面标题。
      child: ListView.builder(
        // 使用懒构建列表减少一次性构建成本。
        key: const Key('home-list'), // 添加测试和定位用 Key。
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 24,
        ), // 设置列表内边距。
        itemCount: 20, // 设置列表项总数。
        itemBuilder: (BuildContext context, int index) {
          // 逐项构建列表单元。
          return Card(
            // 使用卡片作为每条内容容器。
            child: ListTile(
              // 卡片内部使用标准列表项布局。
              title: Text(
                '${strings.tr('home.itemPrefix')} ${index + 1}',
              ), // 显示当前条目的标题。
              subtitle: Text(strings.tr('common.lazyBuildHint')), // 显示按需构建说明文本。
              leading: const Icon(Icons.article_outlined), // 显示条目前置图标。
            ), // ListTile 构建结束。
          ); // Card 构建结束。
        }, // itemBuilder 回调结束。
      ), // ListView.builder 构建结束。
    ); // PageLayout 构建结束。
  } // build 方法结束。
} // HomeTabPage 类结束。
