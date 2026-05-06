import 'package:flutter/material.dart'; // 导入 Material 组件与 Key 类型。
import 'package:flutter_test/flutter_test.dart'; // 导入 Flutter 测试框架。

import 'package:flutter_application_4/app_settings.dart'; // 导入全局设置状态以便断言主题语言结果。
import 'package:flutter_application_4/main.dart'; // 导入应用入口组件。

void main() {
  // 测试入口函数。
  testWidgets('tab navigation and settings smoke test', (
    WidgetTester tester,
  ) async {
    // 定义包含导航与设置切换能力的冒烟测试。
    appSettings.toggleTheme(false); // 先重置主题为浅色，避免上次测试污染状态。
    appSettings.toggleLocale(false); // 先重置语言为中文，避免上次测试污染状态。

    await tester.pumpWidget(const MyApp()); // 构建应用并挂载根组件。
    await tester.pumpAndSettle(); // 等待首帧与路由动画稳定。

    expect(find.byKey(const Key('home-list')), findsOneWidget); // 断言默认进入首页列表。
    expect(find.text('首页内容 1'), findsOneWidget); // 断言首页中文文案显示正常。

    await tester.tap(find.text('我的')); // 点击“我的”Tab。
    await tester.pumpAndSettle(); // 等待切换动画稳定。
    expect(
      find.byKey(const Key('profile-page')),
      findsOneWidget,
    ); // 断言成功切换到“我的”页面。

    await tester.tap(find.text('设置')); // 点击“设置”Tab。
    await tester.pumpAndSettle(); // 等待切换动画稳定。
    expect(
      find.byKey(const Key('theme-switch-tile')),
      findsOneWidget,
    ); // 断言主题开关存在。
    expect(
      find.byKey(const Key('locale-switch-tile')),
      findsOneWidget,
    ); // 断言语言开关存在。

    await tester.tap(
      find.byKey(const Key('theme-switch-tile')),
    ); // 点击主题切换项触发深色模式。
    await tester.pumpAndSettle(); // 等待主题刷新完成。
    expect(appSettings.isDarkMode, isTrue); // 断言主题已切换为深色（黑色系）。

    await tester.tap(
      find.byKey(const Key('locale-switch-tile')),
    ); // 点击语言切换项触发英文模式。
    await tester.pumpAndSettle(); // 等待语言刷新完成。
    expect(appSettings.isEnglish, isTrue); // 断言语言已切换为英文。
    expect(find.text('Settings'), findsWidgets); // 断言设置相关文案已切换为英文。
    expect(find.text('Black/White theme'), findsOneWidget); // 断言主题设置文案已切换为英文。
    expect(find.text('Language'), findsOneWidget); // 断言语言设置文案已切换为英文。
  }); // 测试用例结束。
} // main 函数结束。
