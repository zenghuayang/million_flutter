// ignore_for_file: missing_function_parameters
import 'package:flutter/material.dart';

/// Extension methods collection
class Extensions {
  // Private constructor
  Extensions._();
}

/// DateTime extension
extension DateTimeExtension on DateTime {
  /// Format to string
  String format([String pattern = 'yyyy-MM-dd HH:mm:ss']) {
    // TODO: Implement date formatting
    return toIso8601String();
  }

  /// Check if is today
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Check if is yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  /// Get first day of month
  DateTime get firstDayOfMonth {
    return DateTime(year, month, 1);
  }

  /// Get last day of month
  DateTime get lastDayOfMonth {
    final nextMonth = month == 12 ? DateTime(year + 1, 1, 1) : DateTime(year, month + 1, 1);
    return nextMonth.subtract(const Duration(days: 1));
  }
}

/// String extension
extension StringExtension on String {
  /// Check if is empty
  bool get isNullOrEmpty => isEmpty;

  /// Check if is not empty
  bool get isNotNullOrNotEmpty => isNotEmpty;

  /// Capitalize first letter
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Remove all spaces
  String get removeAllSpaces => replaceAll(' ', '');

  /// Convert to int
  int? toIntOrNull {
    return int.tryParse(this);
  }

  /// Convert to double
  double? toDoubleOrNull {
    return double.tryParse(this);
  }

  /// Hide middle part
  String hideMiddle(int start, int end) {
    if (length <= start + end) return this;
    final starCount = length - start - end;
    final stars = List.filled(starCount, '*').join();
    return '${substring(0, start)}$stars${substring(length - end)}';
  }
}

/// int extension
extension IntExtension on int {
  /// Convert to time format
  String toTimeFormat() {
    final hours = this ~/ 60;
    final minutes = this % 60;
    if (hours > 0) {
      return '$hours hours $minutes minutes';
    }
    return '$minutes minutes';
  }

  /// Convert to file size format
  String toFileSize() {
    if (this < 1024) {
      return '$this B';
    } else if (this < 1024 * 1024) {
      return '${(this / 1024).toStringAsFixed(1)} KB';
    } else if (this < 1024 * 1024 * 1024) {
      return '${(this / (1024 * 1024)).toStringAsFixed(1)} MB';
    } else {
      return '${(this / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
    }
  }
}

/// double extension
extension DoubleExtension on double {
  /// Format to fixed decimal places
  String toFixedString(int digits) {
    return toStringAsFixed(digits);
  }

  /// Format to percentage
  String toPercentage({int digits = 2}) {
    return '${(this * 100).toStringAsFixed(digits)}%';
  }
}

/// BuildContext extension
extension BuildContextExtension on BuildContext {
  /// Get theme
  ThemeData get theme => Theme.of(this);

  /// Get text theme
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Get color scheme
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Get screen size
  Size get screenSize => MediaQuery.of(this).size;

  /// Get screen width
  double get screenWidth => MediaQuery.of(this).size.width;

  /// Get screen height
  double get screenHeight => MediaQuery.of(this).size.height;

  /// Check if is landscape
  bool get isLandscape => MediaQuery.of(this).orientation == Orientation.landscape;

  /// Check if is portrait
  bool get isPortrait => MediaQuery.of(this).orientation == Orientation.portrait;

  /// Get padding
  EdgeInsets get padding => MediaQuery.of(this).padding;

  /// Get bottom padding
  double get bottomPadding => MediaQuery.of(this).padding.bottom;

  /// Get top padding
  double get topPadding => MediaQuery.of(this).padding.top;

  /// Show snackbar
  void showSnackBar(String message) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  /// Hide keyboard
  void hideKeyboard() {
    FocusScope.of(this).unfocus();
  }
}
