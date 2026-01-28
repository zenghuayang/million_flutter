import 'package:flutter/foundation.dart';

/// ViewModel基类
/// 所有ViewModel应继承此类，提供状态管理基础功能
abstract class BaseViewModel extends ChangeNotifier {
  /// 视图状态
  ViewState _state = ViewState.idle;

  /// 获取当前状态
  ViewState get state => _state;

  /// 设置状态并通知监听器
  void setState(ViewState state) {
    _state = state;
    notifyListeners();
  }

  /// 设置为加载状态
  void setLoading() {
    _state = ViewState.loading;
    notifyListeners();
  }

  /// 设置为成功状态
  void setSuccess() {
    _state = ViewState.success;
    notifyListeners();
  }

  /// 设置为空闲状态
  void setIdle() {
    _state = ViewState.idle;
    notifyListeners();
  }

  /// 设置为错误状态
  void setError(String? error) {
    _state = ViewState.error;
    _error = error;
    notifyListeners();
  }

  /// 错误信息
  String? _error;

  /// 获取错误信息
  String? get error => _error;

  /// 是否正在加载
  bool get isLoading => _state == ViewState.loading;

  /// 是否空闲
  bool get isIdle => _state == ViewState.idle;

  @override
  void dispose() {
    super.dispose();
  }
}

/// 视图状态枚举
enum ViewState {
  /// 空闲状态
  idle,

  /// 加载中
  loading,

  /// 成功
  success,

  /// 错误
  error,
}
