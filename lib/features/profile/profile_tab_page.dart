import 'package:flutter/material.dart'; // 导入 Material 组件库。

import '../../l10n/app_strings.dart'; // 导入应用文案工具。
import '../../widgets/page_layout.dart'; // 导入通用页面布局组件。

class ProfileTabPage extends StatelessWidget {
  // 定义“我的”Tab 页面组件。
  const ProfileTabPage({super.key}); // 组件构造函数。

  @override // 重写 build 方法。
  Widget build(BuildContext context) {
    // 构建“我的”页面 UI。
    final AppStrings strings = AppStrings.of(context); // 获取当前语言对应文案。
    return PageLayout(
      // 使用统一页面布局包裹内容。
      title: strings.tr('profile.title'), // 设置页面标题。
      child: Center(
        // 使用 Center 将内容居中显示。
        key: const Key('profile-page'), // 添加测试定位用 Key。
        child: Column(
          // 使用纵向布局组织头像与文本。
          mainAxisSize: MainAxisSize.min, // 列高度按内容最小化。
          children: <Widget>[
            // 声明静态子组件列表。
            const CircleAvatar(
              radius: 30,
              child: Icon(Icons.person),
            ), // 显示用户头像占位。
            const SizedBox(height: 12), // 设置头像与文本间距。
            Text(strings.tr('profile.pageTitle')), // 显示页面主标题。
            Text(strings.tr('profile.hint')), // 显示按需初始化说明。
          ], // children 列表结束。
        ), // Column 构建结束。
      ), // Center 构建结束。
    ); // PageLayout 构建结束。
  } // build 方法结束。
} // ProfileTabPage 类结束。
