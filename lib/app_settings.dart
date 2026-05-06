import 'package:flutter/material.dart'; // 导入 Flutter 的基础 UI 与状态管理库。

class AppSettings extends ChangeNotifier {
  // 定义应用全局设置状态类，负责主题与语言切换。
  ThemeMode _themeMode = ThemeMode.light; // 保存当前主题模式，默认浅色模式。
  Locale _locale = const Locale('zh'); // 保存当前语言环境，默认中文。

  ThemeMode get themeMode => _themeMode; // 对外暴露当前主题模式只读访问器。
  Locale get locale => _locale; // 对外暴露当前语言环境只读访问器。

  bool get isDarkMode => _themeMode == ThemeMode.dark; // 提供是否深色主题的便捷判断。
  bool get isEnglish => _locale.languageCode == 'en'; // 提供是否英文语言的便捷判断。

  void toggleTheme(bool enabled) {
    // 根据开关状态切换黑白主题模式。
    _themeMode = enabled
        ? ThemeMode.dark
        : ThemeMode.light; // 开启时切到黑色系，关闭时切到白色系。
    notifyListeners(); // 通知所有监听者刷新界面。
  } // toggleTheme 方法结束。

  void toggleLocale(bool enabled) {
    // 根据开关状态切换中英文语言环境。
    _locale = enabled
        ? const Locale('en')
        : const Locale('zh'); // 开启时切英文，关闭时切中文。
    notifyListeners(); // 通知所有监听者刷新界面。
  } // toggleLocale 方法结束。
} // AppSettings 类结束。

final AppSettings appSettings = AppSettings(); // 创建全局唯一的应用设置实例。
