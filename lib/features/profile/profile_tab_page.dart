import 'package:flutter/material.dart'; // 导入 Material 组件库。

import '../../widgets/page_layout.dart'; // 导入通用页面布局组件。

class ProfileTabPage extends StatelessWidget {
  // 定义“我的”Tab 页面组件。
  const ProfileTabPage({super.key}); // 组件构造函数。

  @override // 重写 build 方法。
  Widget build(BuildContext context) {
    // 构建“我的”页面 UI。
    return const PageLayout(
      // 使用统一页面布局包裹内容。
      title: '我的', // 设置页面标题。
      child: Center(
        // 使用 Center 将内容居中显示。
        key: Key('profile-page'), // 添加测试定位用 Key。
        child: Column(
          // 使用纵向布局组织头像与文本。
          mainAxisSize: MainAxisSize.min, // 列高度按内容最小化。
          children: <Widget>[
            // 声明静态子组件列表。
            CircleAvatar(radius: 30, child: Icon(Icons.person)), // 显示用户头像占位。
            SizedBox(height: 12), // 设置头像与文本间距。
            Text('我的页面'), // 显示页面主标题。
            Text('切换到该 Tab 时才会初始化构建'), // 显示按需初始化说明。
          ], // children 列表结束。
        ), // Column 构建结束。
      ), // Center 构建结束。
    ); // PageLayout 构建结束。
  } // build 方法结束。
} // ProfileTabPage 类结束。
