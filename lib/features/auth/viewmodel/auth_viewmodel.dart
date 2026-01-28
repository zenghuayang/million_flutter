import '../../../../core/base/base_view_model.dart';
import '../../../../data/models/user/user.dart';
import '../../../../data/repositories/auth_repository.dart';

/// 认证ViewModel
/// 管理全局的认证状态
class AuthViewModel extends BaseViewModel {
  final AuthRepository _authRepository;

  AuthViewModel(this._authRepository);

  /// 当前用户
  User? _currentUser;

  /// 是否已登录
  bool _isLoggedIn = false;

  /// 获取当前用户
  User? get currentUser => _currentUser;

  /// 是否已登录
  bool get isLoggedIn => _isLoggedIn;

  /// 初始化
  Future<void> initialize() async {
    setLoading();
    try {
      // TODO: 从本地存储加载登录状态
      // _isLoggedIn = await _authRepository.isLoggedIn();
      // if (_isLoggedIn) {
      //   _currentUser = await _authRepository.getCurrentUser();
      // }

      setIdle();
    } catch (e) {
      setError(e.toString());
    }
  }

  /// 登录
  Future<void> login(String account, String password) async {
    setLoading();
    try {
      // TODO: 实现登录逻辑
      // final request = LoginRequest.byUsername(account, password);
      // final response = await _authRepository.login(request);
      // _currentUser = response.user;
      // _isLoggedIn = true;

      await Future.delayed(const Duration(seconds: 1));
      _isLoggedIn = true;
      setSuccess();
    } catch (e) {
      setError(e.toString());
    }
  }

  /// 注册
  Future<void> register({
    required String username,
    required String email,
    required String password,
  }) async {
    setLoading();
    try {
      // TODO: 实现注册逻辑
      await Future.delayed(const Duration(seconds: 1));
      setSuccess();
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
      _isLoggedIn = false;
      setSuccess();
    } catch (e) {
      setError(e.toString());
    }
  }

  /// 更新用户信息
  void updateUser(User user) {
    _currentUser = user;
    notifyListeners();
  }
}
