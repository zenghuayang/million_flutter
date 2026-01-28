/// 正则表达式常量
class RegexPatterns {
  // 邮箱
  static const String email =
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';

  // 手机号（中国大陆）
  static const String phoneCN = r'^1[3-9]\d{9}$';

  // 密码（至少8位，包含字母和数字）
  static const String password =
      r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*#?&]{8,}$';

  // 用户名（4-20位字母数字下划线）
  static const String username = r'^[a-zA-Z0-9_]{4,20}$';

  // URL
  static const String url =
      r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&\/=]*)$';

  // IP地址
  static const String ip =
      r'^((25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$';

  // 身份证号（中国大陆）
  static const String idCardCN =
      r'^[1-9]\d{5}(18|19|20)\d{2}((0[1-9])|(1[0-2]))(([0-2][1-9])|10|20|30|31)\d{3}[0-9Xx]$';

  // 数字
  static const String number = r'^\d+$';

  // 正整数
  static const String positiveNumber = r'^[1-9]\d*$';

  // 浮点数
  static const String decimal = r'^\d+(\.\d+)?$';

  // 十六进制颜色
  static const String hexColor = r'^#([A-Fa-f0-9]{6}|[A-Fa-f0-9]{3})$';

  // 日期 YYYY-MM-DD
  static const String date = r'^\d{4}-(0[1-9]|1[012])-(0[1-9]|[12][0-9]|3[01])$';
}
