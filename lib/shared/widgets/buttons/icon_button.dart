import 'package:flutter/material.dart';

/// 图标按钮组件
class AppIconButton extends StatelessWidget {
  /// 图标
  final IconData icon;

  /// 点击回调
  final VoidCallback? onPressed;

  /// 图标颜色
  final Color? color;

  /// 背景颜色
  final Color? backgroundColor;

  /// 图标大小
  final double? iconSize;

  /// 按钮大小
  final double? size;

  /// 提示文本
  final String? tooltip;

  const AppIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.color,
    this.backgroundColor,
    this.iconSize,
    this.size,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconColor = color ?? theme.colorScheme.onSurface;

    Widget button = Container(
      width: size ?? 40,
      height: size ?? 40,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(size != null ? size! / 2 : 20),
      ),
      child: Icon(
        icon,
        color: iconColor,
        size: iconSize ?? 24,
      ),
    );

    if (onPressed != null) {
      button = Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(size != null ? size! / 2 : 20),
          child: button,
        ),
      );
    }

    if (tooltip != null) {
      button = Tooltip(
        message: tooltip!,
        child: button,
      );
    }

    return button;
  }
}
