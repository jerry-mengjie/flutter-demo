import 'package:flutter/material.dart'; // 导入 Flutter Material 包，提供 Locale 与 BuildContext 等类型。

import 'strings_en.dart'; // 导入英文文案映射表。
import 'strings_zh.dart'; // 导入中文文案映射表。

class AppStrings {
  // 定义文案访问器，统一封装多语言读取逻辑。
  const AppStrings._(this._strings); // 私有构造函数，通过外部工厂方法创建实例。

  final Map<String, String> _strings; // 当前语言对应的键值文案表。

  static AppStrings of(BuildContext context) {
    // 通过上下文获取当前 Locale 并返回文案实例。
    final Locale locale = Localizations.localeOf(context); // 从本地化系统中读取当前语言环境。
    return AppStrings.fromLocale(locale); // 根据 Locale 选择对应语言文案。
  }

  static AppStrings fromLocale(Locale locale) {
    // 根据传入 Locale 创建文案访问实例。
    final bool isEnglish = locale.languageCode == 'en'; // 判断当前是否为英文语言代码。
    return AppStrings._(
      isEnglish ? stringsEn : stringsZh,
    ); // 英文返回 stringsEn，否则返回 stringsZh。
  }

  String tr(String key) {
    // 根据 key 获取文案，不存在时回退显示 key 本身。
    return _strings[key] ?? key; // 返回命中文案或默认 key。
  }
}
