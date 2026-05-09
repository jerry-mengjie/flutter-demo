import 'package:flutter/material.dart'; // 导入 Material 组件库。

import '../network/app_http_client.dart'; // 导入全局 HTTP 客户端用于监听 loading。

class GlobalLoadingOverlay extends StatelessWidget {
  // 定义全局 loading 覆盖层组件。
  const GlobalLoadingOverlay({
    super.key,
    required this.child,
  }); // 构造函数要求传入页面主体内容。

  final Widget child; // 保存被覆盖层包裹的主体组件。

  @override // 重写 build 方法。
  Widget build(BuildContext context) {
    // 构建全局覆盖层结构。
    return Stack(
      // 使用 Stack 将 loading 遮罩覆盖在页面之上。
      children: <Widget>[
        child, // 先渲染页面主体。
        ValueListenableBuilder<int>(
          // 监听全局 loading 计数变化。
          valueListenable:
              AppHttpClient.instance.loadingCount, // 绑定 loading 计数通知源。
          builder: (BuildContext context, int loadingCount, Widget? child) {
            // 根据 loading 计数决定是否显示遮罩。
            if (loadingCount <= 0) {
              // 没有请求处于 loading 时隐藏遮罩层。
              return const SizedBox.shrink(); // 返回空组件避免占位。
            } // 无 loading 分支结束。
            return Positioned.fill(
              // 让遮罩层填满整个应用可视区域。
              child: ColoredBox(
                // 使用半透明背景突出 loading 状态。
                color: Colors.black45, // 设置遮罩层背景颜色。
                child: Center(
                  // 将 loading 内容居中显示。
                  child: Container(
                    // 提供圆角卡片承载 loading 指示器。
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ), // 设置卡片内边距。
                    decoration: BoxDecoration(
                      color: Theme.of(
                        context,
                      ).colorScheme.surface, // 跟随当前主题表面色。
                      borderRadius: BorderRadius.circular(12), // 设置卡片圆角。
                    ), // 卡片样式定义结束。
                    child: const Column(
                      // 使用垂直布局组合转圈与文字。
                      mainAxisSize: MainAxisSize.min, // 让卡片尺寸按内容收缩。
                      children: <Widget>[
                        CircularProgressIndicator(), // 显示菊花加载动画。
                        // SizedBox(height: 12), // 设置动画与文字之间间距。
                        // Text('Loading...'), // 展示全局加载提示文案。
                      ], // children 列表结束。
                    ), // Column 构建结束。
                  ), // loading 卡片结束。
                ), // Center 构建结束。
              ), // ColoredBox 构建结束。
            ); // Positioned.fill 构建结束。
          }, // builder 回调结束。
        ), // ValueListenableBuilder 构建结束。
      ], // children 列表结束。
    ); // Stack 构建结束。
  } // build 方法结束。
} // GlobalLoadingOverlay 类结束。
