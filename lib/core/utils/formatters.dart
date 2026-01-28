/// 格式化工具类
class Formatters {
  /// 格式化金额（保留两位小数）
  static String formatAmount(double amount, {int decimalDigits = 2}) {
    return amount.toStringAsFixed(decimalDigits);
  }

  /// 格式化手机号（3-4-4格式）
  static String formatPhone(String phone) {
    if (phone.length == 11) {
      return '${phone.substring(0, 3)} ${phone.substring(3, 7)} ${phone.substring(7)}';
    }
    return phone;
  }

  /// 格式化身份证号（隐藏中间部分）
  static String formatIdCard(String idCard) {
    if (idCard.length == 18) {
      return '${idCard.substring(0, 6)}********${idCard.substring(14)}';
    } else if (idCard.length == 15) {
      return '${idCard.substring(0, 6)}*****${idCard.substring(11)}';
    }
    return idCard;
  }

  /// 格式化银行卡号（4-4-4-4格式）
  static String formatBankCard(String cardNumber) {
    final buffer = StringBuffer();
    for (int i = 0; i < cardNumber.length; i++) {
      if (i > 0 && i % 4 == 0) {
        buffer.write(' ');
      }
      buffer.write(cardNumber[i]);
    }
    return buffer.toString();
  }

  /// 隐藏银行卡号中间部分
  static String hideBankCard(String cardNumber) {
    if (cardNumber.length >= 8) {
      return '${cardNumber.substring(0, 4)} **** **** ${cardNumber.substring(cardNumber.length - 4)}';
    }
    return cardNumber;
  }

  /// 格式化文件大小
  static String formatFileSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    } else if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    } else {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
    }
  }

  /// 数字千分位格式化
  static String formatNumber(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
  }

  /// 格式化百分比
  static String formatPercentage(double value, {int decimalDigits = 2}) {
    return '${(value * 100).toStringAsFixed(decimalDigits)}%';
  }
}
