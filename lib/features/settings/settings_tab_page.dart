import 'package:flutter/material.dart'; // 导入 Material 组件库。

import '../../app_settings.dart'; // 导入全局应用设置状态。
import '../../l10n/app_strings.dart'; // 导入应用文案工具。
import '../../widgets/page_layout.dart'; // 导入统一页面布局组件。

class SettingsTabPage extends StatelessWidget {
  // 定义设置 Tab 页面组件。
  const SettingsTabPage({super.key}); // 设置页面构造函数。

  @override // 重写 build 方法。
  Widget build(BuildContext context) {
    // 构建设置页面 UI。
    final AppStrings strings = AppStrings.of(context); // 获取当前语言对应文案。
    return PageLayout(
      // 使用统一布局组件包裹页面内容。
      title: strings.tr('setting.title'), // 设置页面标题。
      child: AnimatedBuilder(
        // 监听全局设置变化并按需重建页面。
        animation: appSettings, // 绑定设置状态监听源。
        builder: (BuildContext context, Widget? child) {
          // 根据最新设置构建页面主体。
          return ListView(
            // 使用列表承载多个设置项。
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ), // 设置列表内边距。
            children: <Widget>[
              // 声明设置项组件列表。
              SwitchListTile(
                // 黑白主题切换开关。
                key: const Key('theme-switch-tile'), // 添加测试定位用 Key。
                title: Text(
                  strings.tr('setting.themeSwitchTitle'),
                ), // 显示主题开关标题。
                subtitle: Text(
                  strings.tr('setting.themeSwitchSubtitle'),
                ), // 显示主题开关说明。
                value: appSettings.isDarkMode, // 绑定当前主题开关状态。
                onChanged: appSettings.toggleTheme, // 切换时更新主题模式。
                secondary: const Icon(Icons.contrast), // 显示主题设置图标。
              ), // 主题开关组件结束。
              const SizedBox(height: 8), // 设置组件间距。
              ListTile(
                // 展示当前主题状态文案。
                title: Text(
                  appSettings.isDarkMode
                      ? strings.tr('setting.darkModeLabel')
                      : strings.tr('setting.lightModeLabel'),
                ), // 根据状态显示黑色或白色标签。
              ), // 主题状态展示项结束。
              const Divider(), // 分隔不同设置分组。
              SwitchListTile(
                // 语言切换开关。
                key: const Key('locale-switch-tile'), // 添加测试定位用 Key。
                title: Text(
                  strings.tr('setting.localeSwitchTitle'),
                ), // 显示语言开关标题。
                subtitle: Text(
                  strings.tr('setting.localeSwitchSubtitle'),
                ), // 显示语言开关说明。
                value: appSettings.isEnglish, // 绑定当前语言开关状态。
                onChanged: appSettings.toggleLocale, // 切换时更新语言环境。
                secondary: const Icon(Icons.language), // 显示语言设置图标。
              ), // 语言开关组件结束。
              const SizedBox(height: 8), // 设置组件间距。
              ListTile(
                // 展示当前语言状态文案。
                title: Text(
                  appSettings.isEnglish
                      ? strings.tr('setting.englishLabel')
                      : strings.tr('setting.chineseLabel'),
                ), // 根据状态显示当前语言标签。
              ), // 语言状态展示项结束。
            ], // 设置项列表结束。
          ); // ListView 构建结束。
        }, // AnimatedBuilder builder 回调结束。
      ), // AnimatedBuilder 构建结束。
    ); // PageLayout 构建结束。
  } // build 方法结束。
} // SettingsTabPage 类结束。
