/// 应用常量
class AppConstants {
  // 应用信息
  static const String appName = 'Flutter App';
  static const String appVersion = '1.0.0';

  // 默认值
  static const int defaultPage = 1;
  static const int defaultPageSize = 20;
  static const int defaultTimeout = 30;

  // 缓存相关
  static const int maxCacheSize = 100;
  static const Duration cacheTimeout = Duration(minutes: 5);

  // 图片相关
  static const double maxImageSize = 5.0; // MB
  static const List<String> supportedImageFormats = ['jpg', 'jpeg', 'png', 'gif'];

  // 防抖节流时间
  static const Duration debounceTime = Duration(milliseconds: 500);
  static const Duration throttleTime = Duration(milliseconds: 300);

  // 动画时长
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration shortAnimationDuration = Duration(milliseconds: 150);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);

  // 保留两位小数格式
  static const String decimalFormat = '0.00';

  // 日期格式
  static const String dateFormat = 'yyyy-MM-dd';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';
  static const String timeFormat = 'HH:mm:ss';
}
