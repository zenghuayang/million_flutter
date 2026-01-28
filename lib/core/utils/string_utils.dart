import 'dart:convert';

/// 字符串工具类
class StringUtils {
  /// 私有构造，不允许实例化
  StringUtils._();

  /// 判断字符串是否为空
  static bool isEmpty(String? str) {
    return str == null || str.isEmpty;
  }

  /// 判断字符串是否不为空
  static bool isNotEmpty(String? str) {
    return !isEmpty(str);
  }

  /// 判断字符串是否为空白（只包含空格、制表符等）
  static bool isBlank(String? str) {
    if (str == null) return true;
    return str.trim().isEmpty;
  }

  /// 判断字符串是否不为空白
  static bool isNotBlank(String? str) {
    return !isBlank(str);
  }

  /// 如果为空则返回默认值
  static String defaultIfEmpty(String? str, String defaultValue) {
    return isEmpty(str) ? defaultValue : str!;
  }

  /// 首字母大写
  static String capitalize(String str) {
    if (isEmpty(str)) return str;
    return str[0].toUpperCase() + str.substring(1);
  }

  /// 首字母小写
  static String uncapitalize(String str) {
    if (isEmpty(str)) return str;
    return str[0].toLowerCase() + str.substring(1);
  }

  /// 驼峰命名转下划线
  static String camelToSnake(String str) {
    return str.replaceAllMapped(
      RegExp(r'[A-Z]'),
      (match) => '_${match.group(0)!.toLowerCase()}',
    );
  }

  /// 下划线转驼峰命名
  static String snakeToCamel(String str) {
    final parts = str.split('_');
    final result = [parts.first];
    for (var i = 1; i < parts.length; i++) {
      result.add(capitalize(parts[i]));
    }
    return result.join();
  }

  /// Base64编码
  static String base64Encode(String str) {
    final bytes = utf8.encode(str);
    return base64.encode(bytes);
  }

  /// Base64解码
  static String? base64Decode(String str) {
    try {
      final bytes = const Base64Decoder().convert(str);
      return utf8.decode(bytes);
    } catch (e) {
      return null;
    }
  }

  /// 计算字符串字节长度（中文占2字节）
  static int byteLength(String str) {
    int length = 0;
    for (var i = 0; i < str.length; i++) {
      final codeUnit = str.codeUnitAt(i);
      if (codeUnit >= 0x4e00 && codeUnit <= 0x9fa5) {
        length += 2; // 中文字符
      } else {
        length += 1;
      }
    }
    return length;
  }

  /// 截断字符串（按字节长度）
  static String truncateByBytes(String str, int maxBytes, {String suffix = '...'}) {
    if (byteLength(str) <= maxBytes) return str;

    int currentBytes = 0;
    final buffer = StringBuffer();

    for (var i = 0; i < str.length; i++) {
      final codeUnit = str.codeUnitAt(i);
      final charBytes = (codeUnit >= 0x4e00 && codeUnit <= 0x9fa5) ? 2 : 1;

      if (currentBytes + charBytes > maxBytes - suffix.length) {
        break;
      }

      buffer.write(str[i]);
      currentBytes += charBytes;
    }

    return buffer.toString() + suffix;
  }

  /// 随机字符串
  static String random(int length, {String chars = 'abcdefghijklmnopqrstuvwxyz0123456789'}) {
    final random = DateTime.now().millisecondsSinceEpoch;
    final result = StringBuffer();

    for (var i = 0; i < length; i++) {
      final index = (random + i) % chars.length;
      result.write(chars[index]);
    }

    return result.toString();
  }

  /// 生成UUID
  static String uuid() {
    return DateTime.now().millisecondsSinceEpoch.toString() +
        random(8).toString();
  }

  /// 移除所有空白字符
  static String removeAllWhitespace(String str) {
    return str.replaceAll(RegExp(r'\s+'), '');
  }

  /// 判断是否包含中文
  static bool containsChinese(String str) {
    return RegExp(r'[\u4e00-\u9fa5]').hasMatch(str);
  }

  /// 提取数字
  static String extractNumbers(String str) {
    return str.replaceAll(RegExp(r'[^\d]'), '');
  }

  /// 手机号脱敏
  static String maskPhone(String phone) {
    if (phone.length != 11) return phone;
    return '${phone.substring(0, 3)}****${phone.substring(7)}';
  }

  /// 身份证号脱敏
  static String maskIdCard(String idCard) {
    if (idCard.length == 18) {
      return '${idCard.substring(0, 6)}********${idCard.substring(14)}';
    } else if (idCard.length == 15) {
      return '${idCard.substring(0, 6)}*****${idCard.substring(11)}';
    }
    return idCard;
  }

  /// 姓名脱敏
  static String maskName(String name) {
    if (name.length <= 1) return name;
    if (name.length == 2) return '${name[0]}*';
    return '${name[0]}${'*' * (name.length - 2)}${name[name.length - 1]}';
  }
}
