import '../../../../core/base/base_view_model.dart';
import '../../../../data/models/user/user.dart';
import '../../../../data/repositories/auth_repository.dart';

/// 个人资料ViewModel
class ProfileViewModel extends BaseViewModel {
  final AuthRepository _authRepository;

  ProfileViewModel(this._authRepository);

  /// 当前用户
  User? _currentUser;

  /// 获取当前用户
  User? get currentUser => _currentUser;

  /// 初始化
  Future<void> initialize() async {
    setLoading();
    try {
      // TODO: 获取当前用户信息
      // _currentUser = await _authRepository.getCurrentUser();
      await Future.delayed(const Duration(milliseconds: 500));
      setIdle();
    } catch (e) {
      setError(e.toString());
    }
  }

  /// 登出
  Future<void> logout() async {
    setLoading();
    try {
      await _authRepository.logout();
      _currentUser = null;
      setSuccess();
    } catch (e) {
      setError(e.toString());
    }
  }
}
