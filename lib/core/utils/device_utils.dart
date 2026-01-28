import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;

/// 设备工具类
class DeviceUtils {
  /// 私有构造，不允许实例化
  DeviceUtils._();

  /// 是否是iOS
  static bool get isIOS => !kIsWeb && Platform.isIOS;

  /// 是否是Android
  static bool get isAndroid => !kIsWeb && Platform.isAndroid;

  /// 是否是Web
  static bool get isWeb => kIsWeb;

  /// 是否是MacOS
  static bool get isMacOS => !kIsWeb && Platform.isMacOS;

  /// 是否是Windows
  static bool get isWindows => !kIsWeb && Platform.isWindows;

  /// 是否是Linux
  static bool get isLinux => !kIsWeb && Platform.isLinux;

  /// 是否是移动端（iOS或Android）
  static bool get isMobile => isIOS || isAndroid;

  /// 是否是桌面端（MacOS、Windows或Linux）
  static bool get isDesktop => isMacOS || isWindows || isLinux;

  /// 获取平台名称
  static String get platformName {
    if (kIsWeb) return 'Web';
    if (Platform.isIOS) return 'iOS';
    if (Platform.isAndroid) return 'Android';
    if (Platform.isMacOS) return 'macOS';
    if (Platform.isWindows) return 'Windows';
    if (Platform.isLinux) return 'Linux';
    return 'Unknown';
  }

  /// 判断是否是平板（基于屏幕宽度的简单判断）
  static bool isTablet(double screenWidth) {
    // 一般认为宽度大于600的设备是平板
    return screenWidth > 600;
  }

  /// 根据平台获取正确的后缀（用于文件路径等）
  static String get platformPathSeparator {
    if (Platform.isWindows) return '\\';
    return '/';
  }
}
