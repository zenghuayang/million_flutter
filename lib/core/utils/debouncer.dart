import 'dart:async';
import 'package:flutter/foundation.dart';

/// 防抖工具类
/// 用于限制函数执行频率，在短时间内多次触发时只执行最后一次
class Debouncer {
  /// 延迟时长
  final Duration delay;

  Timer? _timer;

  Debouncer({required this.delay});

  /// 防抖执行
  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  /// 立即执行并取消待执行的
  void runImmediately(VoidCallback action) {
    _timer?.cancel();
    action();
  }

  /// 取消待执行的
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }

  /// 是否有待执行的
  bool get isPending => _timer != null && _timer!.isActive;

  /// 释放资源
  void dispose() {
    _timer?.cancel();
    _timer = null;
  }
}

/// 节流工具类
/// 用于限制函数执行频率，在指定时间内只执行一次
class Throttler {
  /// 延迟时长
  final Duration delay;

  Timer? _timer;
  bool _isReady = true;

  Throttler({required this.delay});

  /// 节流执行
  void run(VoidCallback action) {
    if (_isReady) {
      action();
      _isReady = false;
      _timer?.cancel();
      _timer = Timer(delay, () {
        _isReady = true;
      });
    }
  }

  /// 重置状态
  void reset() {
    _timer?.cancel();
    _isReady = true;
  }

  /// 释放资源
  void dispose() {
    _timer?.cancel();
    _timer = null;
  }
}
