/// 日期时间工具类
class DateTimeUtils {
  /// 私有构造，不允许实例化
  DateTimeUtils._();

  /// 格式化日期时间
  static String format(DateTime dateTime, [String pattern = 'yyyy-MM-dd HH:mm:ss']) {
    // TODO: 实现完整的日期格式化逻辑
    switch (pattern) {
      case 'yyyy-MM-dd':
        return '${dateTime.year}-${_twoDigits(dateTime.month)}-${_twoDigits(dateTime.day)}';
      case 'HH:mm:ss':
        return '${_twoDigits(dateTime.hour)}:${_twoDigits(dateTime.minute)}:${_twoDigits(dateTime.second)}';
      case 'yyyy-MM-dd HH:mm:ss':
      default:
        return '${dateTime.year}-${_twoDigits(dateTime.month)}-${_twoDigits(dateTime.day)} '
            '${_twoDigits(dateTime.hour)}:${_twoDigits(dateTime.minute)}:${_twoDigits(dateTime.second)}';
    }
  }

  /// 将数字转为两位数
  static String _twoDigits(int n) {
    if (n >= 10) return '$n';
    return '0$n';
  }

  /// 解析日期字符串
  static DateTime? parse(String dateString) {
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      return null;
    }
  }

  /// 获取友好的时间描述
  static String getFriendlyTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return '刚刚';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}分钟前';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}小时前';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}天前';
    } else if (difference.inDays < 30) {
      return '${(difference.inDays / 7).floor()}周前';
    } else if (difference.inDays < 365) {
      return '${(difference.inDays / 30).floor()}个月前';
    } else {
      return '${(difference.inDays / 365).floor()}年前';
    }
  }

  /// 判断是否是今天
  static bool isToday(DateTime dateTime) {
    final now = DateTime.now();
    return dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day;
  }

  /// 判断是否是昨天
  static bool isYesterday(DateTime dateTime) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return dateTime.year == yesterday.year &&
        dateTime.month == yesterday.month &&
        dateTime.day == yesterday.day;
  }

  /// 获取当月第一天
  static DateTime firstDayOfMonth(DateTime dateTime) {
    return DateTime(dateTime.year, dateTime.month, 1);
  }

  /// 获取当月最后一天
  static DateTime lastDayOfMonth(DateTime dateTime) {
    final nextMonth = dateTime.month == 12
        ? DateTime(dateTime.year + 1, 1, 1)
        : DateTime(dateTime.year, dateTime.month + 1, 1);
    return nextMonth.subtract(const Duration(days: 1));
  }

  /// 获取本周第一天（周一）
  static DateTime firstDayOfWeek(DateTime dateTime) {
    final dayOfWeek = dateTime.weekday;
    return dateTime.subtract(Duration(days: dayOfWeek - 1));
  }

  /// 获取本周最后一天（周日）
  static DateTime lastDayOfWeek(DateTime dateTime) {
    final dayOfWeek = dateTime.weekday;
    return dateTime.add(Duration(days: DateTime.daysPerWeek - dayOfWeek));
  }

  /// 计算两个日期之间的天数差
  static int daysBetween(DateTime from, DateTime to) {
    final fromNormalized = DateTime(from.year, from.month, from.day);
    final toNormalized = DateTime(to.year, to.month, to.day);
    return toNormalized.difference(fromNormalized).inDays;
  }

  /// 添加工作日（跳过周末）
  static DateTime addWorkDays(DateTime dateTime, int days) {
    var result = dateTime;
    var remainingDays = days;

    while (remainingDays > 0) {
      result = result.add(const Duration(days: 1));
      if (result.weekday != DateTime.saturday && result.weekday != DateTime.sunday) {
        remainingDays--;
      }
    }

    return result;
  }

  /// 判断是否是工作日
  static bool isWorkDay(DateTime dateTime) {
    return dateTime.weekday != DateTime.saturday && dateTime.weekday != DateTime.sunday;
  }

  /// 获取季度
  static int getQuarter(DateTime dateTime) {
    return (dateTime.month / 3).ceil();
  }
}
