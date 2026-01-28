/// 状态基类
/// 用于定义状态的通用结构
abstract class BaseState {
  /// 状态名称
  String get stateName;

  /// 是否为加载状态
  bool get isLoading => false;

  /// 是否为错误状态
  bool get hasError => false;

  /// 错误信息
  String? get errorMessage => null;
}

/// 通用数据状态
class DataState<T> extends BaseState {
  final T? data;
  final String? _error;
  final bool _isLoading;

  DataState.idle()
      : data = null,
        _error = null,
        _isLoading = false;

  DataState.loading()
      : data = null,
        _error = null,
        _isLoading = true;

  DataState.success(this.data) : _error = null, _isLoading = false;

  DataState.error(this._error) : data = null, _isLoading = false;

  @override
  String get stateName {
    if (_isLoading) return 'loading';
    if (_error != null) return 'error';
    if (data != null) return 'success';
    return 'idle';
  }

  @override
  bool get isLoading => _isLoading;

  @override
  bool get hasError => _error != null;

  @override
  String? get errorMessage => _error;
}
