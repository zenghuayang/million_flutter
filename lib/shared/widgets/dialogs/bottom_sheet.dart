import 'package:flutter/material.dart';

/// 底部弹窗组件
class AppBottomSheet {
  /// 显示底部弹窗
  static Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    bool isDismissible = true,
    bool enableDrag = true,
    double? maxHeight,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          constraints: BoxConstraints(
            maxHeight: maxHeight ?? MediaQuery.of(context).size.height * 0.9,
          ),
          child: builder(context),
        );
      },
    );
  }

  /// 显示带圆角的底部弹窗
  static Future<T?> showRounded<T>({
    required BuildContext context,
    required Widget child,
    bool isDismissible = true,
    bool enableDrag = true,
    double? maxHeight,
  }) {
    return show<T>(
      context: context,
      maxHeight: maxHeight,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: child,
        );
      },
    );
  }

  /// 显示动作列表底部弹窗
  static Future<int?> showActions({
    required BuildContext context,
    required List<String> actions,
    List<IconData>? icons,
    String? title,
    String? cancelText,
  }) {
    return showRounded<int>(
      context: context,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (title != null) ...[
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                title,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const Divider(height: 1),
          ],
          ListView.separated(
            shrinkWrap: true,
            itemCount: actions.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              return ListTile(
                leading: icons != null && icons.length > index
                    ? Icon(icons[index])
                    : null,
                title: Text(actions[index]),
                onTap: () => Navigator.pop(context, index),
              );
            },
          ),
          if (cancelText != null) ...[
            const Divider(height: 1),
            ListTile(
              title: Text(
                cancelText,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ],
      ),
    );
  }
}
