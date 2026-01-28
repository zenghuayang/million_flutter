import '../../../../core/base/base_view_model.dart';

/// 导出ViewState以便使用
export '../../../../core/base/base_view_model.dart' show ViewState;

/// 首页ViewModel
class HomeViewModel extends BaseViewModel {
  /// 初始化
  Future<void> initialize() async {
    setLoading();
    try {
      // TODO: 加载首页数据
      await Future.delayed(const Duration(milliseconds: 500));
      setIdle();
    } catch (e) {
      setError(e.toString());
    }
  }

  /// 刷新数据
  Future<void> refresh() async {
    await initialize();
  }
}
