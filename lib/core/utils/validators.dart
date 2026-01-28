import '../constants/regex_patterns.dart';

/// 表单验证器
class Validators {
  /// 验证邮箱
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return '请输入邮箱';
    }
    final regex = RegExp(RegexPatterns.email);
    if (!regex.hasMatch(value)) {
      return '请输入有效的邮箱地址';
    }
    return null;
  }

  /// 验证手机号
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return '请输入手机号';
    }
    final regex = RegExp(RegexPatterns.phoneCN);
    if (!regex.hasMatch(value)) {
      return '请输入有效的手机号';
    }
    return null;
  }

  /// 验证密码
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return '请输入密码';
    }
    if (value.length < 8) {
      return '密码长度至少8位';
    }
    final regex = RegExp(RegexPatterns.password);
    if (!regex.hasMatch(value)) {
      return '密码必须包含字母和数字';
    }
    return null;
  }

  /// 验证用户名
  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return '请输入用户名';
    }
    if (value.length < 4 || value.length > 20) {
      return '用户名长度为4-20位';
    }
    final regex = RegExp(RegexPatterns.username);
    if (!regex.hasMatch(value)) {
      return '用户名只能包含字母、数字和下划线';
    }
    return null;
  }

  /// 验证确认密码
  static String? validateConfirmPassword(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return '请确认密码';
    }
    if (value != password) {
      return '两次输入的密码不一致';
    }
    return null;
  }

  /// 验证是否为空
  static String? validateEmpty(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '请输入$fieldName';
    }
    return null;
  }

  /// 验证URL
  static String? validateUrl(String? value) {
    if (value == null || value.isEmpty) {
      return '请输入URL';
    }
    final regex = RegExp(RegexPatterns.url);
    if (!regex.hasMatch(value)) {
      return '请输入有效的URL';
    }
    return null;
  }
}
